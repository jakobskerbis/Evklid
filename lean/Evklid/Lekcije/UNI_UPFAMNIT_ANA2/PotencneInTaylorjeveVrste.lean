/-
vir: content/lessons/UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste.md
sha256: 1105ad80ddb03e380ee2d8874a51685f2092d2db4c4e1e5f44961fd90f17f90c
Model: `V0 a S` pomeni, da delne vsote a₀ + … + aₙ₋₁ konvergirajo k S, `K0 a`, da vrsta konvergira (`V1`, `K1` enako od n = 1 naprej).
`Pol c a R` pomeni: R ∈ [0, ∞] je konvergenčni polmer vrste ∑ cₙ(x − a)ⁿ, tj. absolutna konvergenca za |x − a| < R in divergenca za |x − a| > R
(realni x); `KC` je konvergenca kompleksne vrste. Vrste, ki se začnejo z n = 1, imajo pri n = 0 koeficient 0 (v Leanu 1/0 = 0).
`tc f a n` je f⁽ⁿ⁾(a)/n!, `T f a n` Taylorjev polinom, `R f a n` = f − T f a n, `bin α n` posplošeni binomski koeficient, `pl` funkcija e^{−1/x²}
s pl 0 = 0. »Med a in x« pri Lagrangeovem ostanku pomeni ξ na odprtem intervalu (za a ≠ x;
pri a = x je ξ = a); »(n + 1)-krat odvedljiva« je v Leanu (n + 1)-krat zvezno odvedljiva na zaprtem intervalu. `ci c` so koeficienti členoma integrirane vrste. Enote (mg/L, h, m) so izpuščene, približki so dokazani z mejami.
Ni v Leanu: da bi vrsta za ln(1 + x) pri x = 1 za enako natančnost potrebovala okoli 4 · 10⁴ členov (Naloga 1); splošna zveza polmera z najbližjo singularnostjo v ℂ (dokazan je zgled 1/(1 + x²)), trditev, da se
vsak naslednji polinom prilega na širšem pasu, zgodovina, analogija z mikroskopom, programi za odmerjanje, navodila in izpitni cilji brez formul.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ANA2.PotencneInTaylorjeveVrste

open Real Filter Topology Set
open scoped Nat ENNReal

/-- Vrsta ∑_{k≥0} a_k ima vsoto S. -/
def V0 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a k) atTop (𝓝 S)

/-- Vrsta konvergira. -/
def K0 (a : ℕ → ℝ) : Prop := ∃ S, V0 a S

/-- Taylorjev koeficient. -/
noncomputable def tc (f : ℝ → ℝ) (a : ℝ) (n : ℕ) : ℝ := iteratedDeriv n f a / n !

/-- Taylorjev polinom stopnje n. -/
noncomputable def T (f : ℝ → ℝ) (a : ℝ) (n : ℕ) (x : ℝ) : ℝ := ∑ k ∈ Finset.range (n + 1), tc f a k * (x - a) ^ k

/-- Ostanek. -/
noncomputable def R (f : ℝ → ℝ) (a : ℝ) (n : ℕ) (x : ℝ) : ℝ := f x - T f a n x

/-- Posplošeni binomski koeficient. -/
noncomputable def bin (α : ℝ) (n : ℕ) : ℝ := (∏ i ∈ Finset.range n, (α - i)) / n !

/-- Funkcija e^{−1/x²}, v 0 enaka 0. -/
noncomputable def pl (x : ℝ) : ℝ := if x = 0 then 0 else exp (-1 / x ^ 2)

/-- pomozno -/
theorem v0 {a : ℕ → ℝ} {S : ℝ} (h : HasSum a S) : V0 a S := h.tendsto_sum_nat

/-- pomozno -/
theorem ena {a : ℕ → ℝ} {S S' : ℝ} (h : V0 a S) (h' : V0 a S') : S = S' := tendsto_nhds_unique h h'

/-- pomozno -/
theorem pot {a : ℕ → ℝ} (h : K0 a) : Tendsto a atTop (𝓝 0) := by
  obtain ⟨S, h⟩ := h
  have := ((tendsto_add_atTop_iff_nat 1).mpr h).sub h
  rw [sub_self] at this
  refine this.congr fun n => ?_
  rw [Finset.sum_range_succ]; ring

/-- pomozno -/
theorem lagr {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ uIcc a x, f x = T f a n x + iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  rcases eq_or_ne a x with rfl | hx
  · refine ⟨a, left_mem_uIcc, ?_⟩
    unfold T
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by rw [sub_self, zero_pow (Nat.succ_ne_zero k), mul_zero]]
    simp [tc]
  · have hc : ContDiffOn ℝ (n + 1) f (uIcc a x) := fun t ht => (h t ht).contDiffWithinAt
    obtain ⟨ξ, h1, h2⟩ := taylor_mean_remainder_lagrange_iteratedDeriv hx hc
    refine ⟨ξ, uIoo_subset_uIcc_self h1, ?_⟩
    have hu : UniqueDiffOn ℝ (uIcc a x) := uniqueDiffOn_uIcc hx
    have e : taylorWithinEval f n (uIcc a x) a x = T f a n x := by
      rw [taylor_within_apply]
      refine Finset.sum_congr rfl fun k hk => ?_
      have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ (n : WithTop ℕ∞) + 1 := by exact_mod_cast (Finset.mem_range.mp hk).le
      rw [iteratedDerivWithin_eq_iteratedDeriv hu ((h a left_mem_uIcc).of_le hk') left_mem_uIcc]
      unfold tc; rw [smul_eq_mul]; ring
    rw [e] at h2
    linear_combination h2

/-- pomozno -/
theorem vr {f : ℝ → ℝ} {a x : ℝ} : V0 (fun k => tc f a k * (x - a) ^ k) (f x) ↔ Tendsto (fun n => R f a n x) atTop (𝓝 0) := by
  unfold V0 R T
  rw [← tendsto_add_atTop_iff_nat 1]
  constructor
  · intro h; simpa using tendsto_const_nhds (x := f x) |>.sub h
  · intro h; simpa using tendsto_const_nhds (x := f x) |>.sub h

/-- pomozno -/
theorem fakt (r : ℝ) : Tendsto (fun n : ℕ => r ^ n / n !) atTop (𝓝 0) := FloorSemiring.tendsto_pow_div_factorial_atTop r

/-- pomozno -/
theorem raz {r : ℝ} (hr : 0 ≤ r) {N n : ℕ} (hN : 2 * r < N) (hn : N ≤ n) : r ^ (n + 1) / (n + 1)! = r ^ n / n ! * (r / (n + 1)) ∧
    r ^ (n + 1) / (n + 1)! ≤ 1 / 2 * (r ^ n / n !) := by
  have e : r ^ (n + 1) / (n + 1)! = r ^ n / n ! * (r / (n + 1)) := by rw [Nat.factorial_succ, pow_succ]; push_cast; field_simp
  refine ⟨e, ?_⟩
  rw [e, mul_comm]
  have h1 : (N : ℝ) ≤ n := by exact_mod_cast hn
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  rw [div_le_div_iff₀ (by positivity) two_pos]; linarith

/-- pomozno -/
theorem ocen {f : ℝ → ℝ} {a x M : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) (hM : ∀ t ∈ uIcc a x, |iteratedDeriv (n + 1) f t| ≤ M) :
    |R f a n x| ≤ M * |x - a| ^ (n + 1) / (n + 1)! := by
  obtain ⟨ξ, h1, h2⟩ := lagr h
  have e : R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by unfold R; linarith
  rw [e, abs_mul, abs_div, abs_pow, Nat.abs_cast, div_mul_eq_mul_div]
  gcongr
  exact hM ξ h1

/-- pomozno -/
theorem enol {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) (n : ℕ) :
    iteratedDeriv n f a = n ! * c n := by
  have H : HasFPowerSeriesOnBall f (FormalMultilinearSeries.ofScalars ℝ c) a (ENNReal.ofReal r) := by
    have hrad : ENNReal.ofReal r ≤ (FormalMultilinearSeries.ofScalars ℝ c).radius := by
      refine ENNReal.le_of_forall_nnreal_lt fun s hs => ?_
      have hs' : (s : ℝ) < r := by
        rw [← ENNReal.ofReal_coe_nnreal] at hs
        exact (ENNReal.ofReal_lt_ofReal_iff hr).mp hs
      have h1 := (pot ⟨_, h (a + s) (by simpa using hs')⟩).abs
      refine FormalMultilinearSeries.le_radius_of_tendsto _ (l := 0) ?_
      rw [abs_zero] at h1
      refine h1.congr fun k => ?_
      rw [add_sub_cancel_left, FormalMultilinearSeries.ofScalars_norm, abs_mul, abs_pow, NNReal.abs_eq, Real.norm_eq_abs]
    refine ⟨hrad, ENNReal.ofReal_pos.mpr hr, fun {y} hy => ?_⟩
    have h1 := FormalMultilinearSeries.hasSum _ (Metric.eball_subset_eball hrad hy)
    have h2 : |a + y - a| < r := by
      rw [add_sub_cancel_left]
      rw [Metric.mem_eball, edist_zero_right, ← ofReal_norm] at hy
      exact (ENNReal.ofReal_lt_ofReal_iff hr).mp hy
    have h3 := h (a + y) h2
    simp only [FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul, add_sub_cancel_left] at h1 h3 ⊢
    rwa [ena (v0 h1) h3] at h1
  have h1 := H.factorial_smul 1 n
  rw [FormalMultilinearSeries.ofScalars_apply_eq, one_pow, nsmul_eq_mul, smul_eq_mul, mul_one] at h1
  rw [h1, iteratedDeriv_eq_iteratedFDeriv]

/-- pomozno -/
theorem enol0 {f : ℝ → ℝ} {c : ℕ → ℝ} {r : ℝ} (hr : 0 < r) (h : ∀ x, |x| < r → HasSum (fun n => c n * x ^ n) (f x)) (n : ℕ) :
    iteratedDeriv n f 0 = n ! * c n :=
  enol hr (fun x hx => by rw [sub_zero] at hx; simpa using v0 (h x hx)) n

/-- pomozno -/
theorem vexp (x : ℝ) : HasSum (fun n : ℕ => x ^ n / n !) (exp x) := by
  rw [Real.exp_eq_exp_ℝ]; exact NormedSpace.expSeries_div_hasSum_exp x

/-- pomozno -/
theorem dexp (n : ℕ) (x : ℝ) : iteratedDeriv n exp x = exp x := by rw [iteratedDeriv_eq_iterate, Real.iter_deriv_exp]

/-- pomozno -/
theorem binv {α x : ℝ} (hx : |x| < 1) : HasSum (fun n => bin α n * x ^ n) ((1 + x) ^ α) := by
  have h := (one_add_rpow_hasFPowerSeriesOnBall_zero (a := α)).hasSum (y := x) (by
    rw [Metric.mem_eball, edist_zero_right, ← ofReal_norm, ← ENNReal.ofReal_one]
    exact (ENNReal.ofReal_lt_ofReal_iff one_pos).mpr hx)
  rw [zero_add] at h
  refine h.congr_fun fun n => ?_
  rw [binomialSeries, FormalMultilinearSeries.ofScalars_apply_eq, Ring.choose_eq_smul, smul_eq_mul, smul_eq_mul]
  unfold bin
  have e : (descPochhammer ℤ n).smeval α = (descPochhammer ℝ n).eval α := by
    rw [← descPochhammer_map (Int.castRingHom ℝ) n, ← Polynomial.eval₂_eq_eval_map, ← Polynomial.aeval_eq_smeval, Polynomial.aeval_def]; rfl
  rw [← descPochhammer_eval_eq_prod_range, ← e]; ring

/-- pomozno -/
theorem leib {b : ℕ → ℝ} (hb : Antitone b) (h0 : Tendsto b atTop (𝓝 0)) {S : ℝ} (hS : V0 (fun n => (-1) ^ n * b n) S) (n : ℕ) :
    |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| ≤ b n := by
  have lo := fun m => hb.alternating_series_le_tendsto hS m
  have up := fun m => hb.tendsto_le_alternating_series hS m
  have hp : 0 ≤ b n := le_of_tendsto h0 (by filter_upwards [eventually_ge_atTop n] with k hk using hb hk)
  rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
  · have a := lo m
    have b' := up m
    rw [Finset.sum_range_succ, pow_mul] at b'
    norm_num at b'
    rw [abs_le]; constructor <;> linarith
  · have a := lo (m + 1)
    have b' := up m
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, pow_succ, pow_mul] at a
    norm_num at a
    rw [abs_le]; constructor <;> linarith

/-- pomozno -/
theorem log2o (N : ℕ) : |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (N + 1) := by
  have h1 : ∫ t in (0 : ℝ)..1, (1 + t)⁻¹ = log 2 := by
    have := intervalIntegral.integral_comp_add_left (a := 0) (b := 1) (fun x : ℝ => x⁻¹) 1
    rw [this, integral_inv_of_pos (by norm_num) (by norm_num)]; norm_num
  have h2 : ∫ t in (0 : ℝ)..1, ∑ k ∈ Finset.range N, (-t) ^ k = ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1) := by
    rw [intervalIntegral.integral_finsetSum fun i _ => (by fun_prop : Continuous fun t : ℝ => (-t) ^ i).intervalIntegrable _ _]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [intervalIntegral.integral_congr (g := fun t : ℝ => (-1) ^ k * t ^ k) fun t _ => neg_pow t k, intervalIntegral.integral_const_mul, integral_pow]; simp; ring
  have ci : ContinuousOn (fun t : ℝ => (1 + t)⁻¹) (Set.uIcc 0 1) := by
    refine ContinuousOn.inv₀ (by fun_prop) fun t ht => ?_
    rw [Set.uIcc_of_le zero_le_one] at ht
    linarith [ht.1]
  have cs : Continuous fun t : ℝ => ∑ k ∈ Finset.range N, (-t) ^ k := by fun_prop
  rw [← h1, ← h2, ← intervalIntegral.integral_sub ci.intervalIntegrable (cs.intervalIntegrable _ _), ← Real.norm_eq_abs]
  have h3 : ∫ t in (0 : ℝ)..1, t ^ N = 1 / (N + 1) := by rw [integral_pow]; simp
  rw [← h3]
  refine intervalIntegral.norm_integral_le_of_norm_le zero_le_one ?_ ((continuous_pow N).intervalIntegrable _ _)
  refine Eventually.of_forall fun t ht => ?_
  have ht0 : 0 < 1 + t := by linarith [ht.1]
  have g := geom_sum_mul (-t) N
  have e : (1 + t)⁻¹ - ∑ k ∈ Finset.range N, (-t) ^ k = (-t) ^ N * (1 + t)⁻¹ := by
    field_simp
    linear_combination g
  rw [e, norm_mul, norm_pow, norm_neg, Real.norm_of_nonneg ht.1.le, Real.norm_of_nonneg (inv_nonneg.mpr ht0.le)]
  exact mul_le_of_le_one_right (pow_nonneg ht.1.le _) (inv_le_one_of_one_le₀ (by linarith [ht.1]))

/-- pomozno -/
theorem vlogs {x : ℝ} (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n * (x ^ (n + 1) / (n + 1))) (log (1 + x)) := by
  have := (hasSum_pow_div_log_of_abs_lt_one (x := -x) (by rwa [abs_neg])).neg
  rw [neg_neg, sub_neg_eq_add] at this
  refine this.congr_fun fun n => ?_
  rw [neg_pow x (n + 1), pow_succ (-1 : ℝ) n]; ring

/-- pomozno -/
theorem vlog {x : ℝ} (h1 : -1 < x) (h2 : x ≤ 1) : V0 (fun n => (-1) ^ n * (x ^ (n + 1) / (n + 1))) (log (1 + x)) := by
  rcases h2.lt_or_eq with h | rfl
  · exact v0 (vlogs (abs_lt.mpr ⟨h1, h⟩))
  · unfold V0
    rw [show (1 : ℝ) + 1 = 2 by norm_num, tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun N => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    have := log2o N
    rw [abs_sub_comm] at this
    rw [Real.norm_eq_abs]
    refine le_trans (le_of_eq ?_) this
    congr 2
    refine Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [one_pow, mul_one_div]

/-- pomozno -/
theorem harm : ¬ K0 fun n => 1 / ((n : ℝ) + 1) := by
  rintro ⟨S, h⟩
  have h1 : Summable fun n : ℕ => 1 / ((n : ℝ) + 1) := by
    refine ((hasSum_iff_tendsto_nat_of_nonneg (fun n => by positivity) S).mpr h).summable
  have h2 := (summable_nat_add_iff (f := fun n : ℕ => 1 / (n : ℝ)) 1).mp (by simpa using h1)
  exact Real.not_summable_one_div_natCast h2

/-- pomozno -/
theorem neg0 {a : ℕ → ℝ} (h : K0 a) : K0 fun n => -a n := by
  obtain ⟨S, h⟩ := h
  refine ⟨-S, ?_⟩
  unfold V0; simp only [Finset.sum_neg_distrib]; exact Tendsto.neg h

/-- pomozno -/
theorem logd {x : ℝ} (h : 1 < |x|) : ¬ K0 fun n => (-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1)) := by
  intro hk
  have h1 := (pot hk).abs
  have h2 := (tendsto_add_atTop_iff_nat 1).mpr (tendsto_pow_const_div_const_pow_of_one_lt 1 h)
  have h3 := h1.mul h2
  rw [abs_zero, mul_zero] at h3
  have h4 : (fun n : ℕ => |(-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1))| * (((n + 1 : ℕ) : ℝ) ^ 1 / |x| ^ (n + 1))) = fun _ => 1 := by
    funext n
    have hx : |x| ^ (n + 1) ≠ 0 := (pow_pos (by linarith) _).ne'
    have hn : |(n : ℝ) + 1| = n + 1 := abs_of_pos (by positivity)
    rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_div, abs_pow, hn]; push_cast; field_simp
  rw [h4] at h3
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds h3)

/-- pomozno -/
theorem plg (x : ℝ) : pl x = expNegInvGlue (x ^ 2) := by
  unfold pl
  split_ifs with h
  · rw [h]; simp [expNegInvGlue.zero]
  · have : 0 < x ^ 2 := by positivity
    unfold expNegInvGlue; rw [ite_eq_right (not_le.mpr this)]; congr 1; ring

/-- pomozno -/
theorem plm (k : ℕ) : Tendsto (fun x : ℝ => x⁻¹ ^ k * pl x) (𝓝 0) (𝓝 0) := by
  have h1 := expNegInvGlue.tendsto_polynomial_inv_mul_zero (1 + Polynomial.X ^ k)
  have h2 : Tendsto (fun x : ℝ => x ^ 2) (𝓝 0) (𝓝 0) := by
    have : Continuous fun x : ℝ => x ^ 2 := by fun_prop
    simpa using this.tendsto 0
  refine squeeze_zero_norm (fun x => ?_) (h1.comp h2)
  have h3 := expNegInvGlue.nonneg (x ^ 2)
  rw [plg, norm_mul, Real.norm_of_nonneg h3]
  refine mul_le_mul_of_nonneg_right ?_ h3
  simp only [Polynomial.eval_add, Polynomial.eval_one, Polynomial.eval_pow, Polynomial.eval_X]
  rw [norm_pow, Real.norm_eq_abs]
  have h4 : ((x ^ 2)⁻¹) ^ k = (|x⁻¹| ^ k) ^ 2 := by rw [← inv_pow, ← sq_abs, ← pow_mul, ← pow_mul, mul_comm]
  rw [h4]
  nlinarith [sq_nonneg (|x⁻¹| ^ k - 1), pow_nonneg (abs_nonneg x⁻¹) k]

/-- pomozno -/
theorem plp (p : Polynomial ℝ) : Tendsto (fun x : ℝ => p.eval x⁻¹ * pl x) (𝓝 0) (𝓝 0) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simpa [add_mul] using hp.add hq
  | monomial n a => simpa [mul_assoc] using (plm n).const_mul a

/-- pomozno -/
theorem pld (p : Polynomial ℝ) (x : ℝ) : HasDerivAt (fun x : ℝ => p.eval x⁻¹ * pl x)
    ((2 * Polynomial.X ^ 3 * p - Polynomial.X ^ 2 * Polynomial.derivative p).eval x⁻¹ * pl x) x := by
  have p0 : pl 0 = 0 := by simp [pl]
  rcases eq_or_ne x 0 with rfl | hx
  · rw [p0, mul_zero, hasDerivAt_iff_tendsto_slope]
    refine ((plp (p * Polynomial.X)).mono_left inf_le_left).congr fun x => ?_
    simp [slope_def_field, p0, div_eq_mul_inv, mul_right_comm]
  · have e : ∀ y : ℝ, y ≠ 0 → pl y = exp (-1 / y ^ 2) := fun y hy => by unfold pl; exact ite_eq_right hy
    have h1 : HasDerivAt (fun x : ℝ => p.eval x⁻¹) ((Polynomial.derivative p).eval x⁻¹ * (-(x ^ 2)⁻¹)) x := (p.hasDerivAt x⁻¹).comp x (hasDerivAt_inv hx)
    have h2 : HasDerivAt (fun x : ℝ => -1 / x ^ 2) (2 * x⁻¹ ^ 3) x := by
      have := (hasDerivAt_const x (-1 : ℝ)).div (hasDerivAt_pow 2 x) (pow_ne_zero 2 hx)
      refine this.congr_deriv ?_
      push_cast; field_simp; ring
    have h3 := h1.mul h2.exp
    refine (h3.congr_of_eventuallyEq ?_).congr_deriv ?_
    · filter_upwards [isOpen_ne.mem_nhds hx] with y hy
      simp only [Pi.mul_apply]; rw [e y hy]
    · rw [e x hx]
      simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_ofNat]
      rw [← inv_pow]; ring

/-- pomozno -/
theorem plo (n : ℕ) : ∃ p : Polynomial ℝ, iteratedDeriv n pl = fun x => p.eval x⁻¹ * pl x := by
  induction n with
  | zero => exact ⟨1, by simp⟩
  | succ n ih =>
    obtain ⟨p, hp⟩ := ih
    exact ⟨_, by rw [iteratedDeriv_succ, hp]; funext x; exact (pld p x).deriv⟩

/-- pomozno -/
theorem plz (n : ℕ) : iteratedDeriv n pl 0 = 0 := by
  obtain ⟨p, hp⟩ := plo n
  rw [hp]; simp [pl]

/-- pomozno -/
theorem plpos {x : ℝ} (hx : x ≠ 0) : 0 < pl x := by unfold pl; rw [ite_eq_right hx]; exact exp_pos _

/-- pomozno -/
theorem plg' (n : ℕ) : ContDiff ℝ n pl := by
  rw [show pl = fun x => expNegInvGlue (x ^ 2) from funext plg]
  exact (expNegInvGlue.contDiff (n := n)).comp (contDiff_id.pow 2)

/-- pomozno -/
theorem eoc {x c e : ℝ} (n : ℕ) (hx : |x| ≤ 1) (hn : 0 < n)
    (h : |(∑ m ∈ Finset.range n, x ^ m / m !) - c| + |x| ^ n * (n.succ / (n ! * n)) < e) : |exp x - c| < e := by
  have h1 := Real.exp_bound hx hn
  have := abs_sub_le (exp x) (∑ m ∈ Finset.range n, x ^ m / m !) c
  linarith

/-- pomozno -/
theorem tcpl (n : ℕ) : tc pl 0 n = 0 := by unfold tc; rw [plz, zero_div]

/-- pomozno -/
theorem vpl (x : ℝ) : V0 (fun n => tc pl 0 n * x ^ n) 0 := by simp [V0, tcpl]

/-- pomozno -/
theorem osin (x : ℝ) (n : ℕ) : |R sin 0 n x| ≤ |x| ^ (n + 1) / (n + 1)! := by
  simpa using ocen (f := sin) (a := 0) (x := x) (M := 1) (n := n) (fun _ _ => Real.contDiff_sin.contDiffAt)
    fun t _ => Real.abs_iteratedDeriv_sin_le_one (n + 1) t

/-- pomozno -/
theorem binr (α : ℝ) (n : ℕ) : ((n : ℝ) + 1) * bin α (n + 1) = (α - n) * bin α n := by
  unfold bin; rw [Finset.prod_range_succ, Nat.factorial_succ]; push_cast; field_simp

/-- pomozno -/
theorem bin0 (α : ℝ) : bin α 0 = 1 := by simp [bin]

/-- pomozno -/
theorem vf {x : ℝ} (hx : |x| < 1) : HasSum (fun k : ℕ => 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) (log ((1 + x) / (1 - x))) := by
  have h := abs_lt.mp hx
  rw [Real.log_div (by linarith) (by linarith)]
  exact (hasSum_log_sub_log_of_abs_lt_one hx).congr_fun fun k => by ring

/-- pomozno -/
theorem vfd {x : ℝ} (hx : 1 ≤ |x|) : ¬ K0 fun k : ℕ => 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) := by
  have main : ∀ y : ℝ, 1 ≤ y → ¬ K0 fun k : ℕ => 2 * y ^ (2 * k + 1) / (2 * (k : ℝ) + 1) := by
    rintro y hy ⟨S, h⟩
    have h1 := ((hasSum_iff_tendsto_nat_of_nonneg (fun k => by positivity) S).mpr h).summable
    refine harm ⟨_, v0 (Summable.of_nonneg_of_le (fun k => by positivity) (fun k => ?_) h1).hasSum⟩
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have := one_le_pow₀ hy (n := 2 * k + 1)
    nlinarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  rcases le_abs.mp hx with h | h
  · exact main x h
  · intro hk
    refine main (-x) h ?_
    have := neg0 hk
    refine Eq.mp (congrArg K0 (funext fun k => ?_)) this
    rw [Odd.neg_pow ⟨k, rfl⟩]; ring

/-- pomozno -/
theorem ost {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (m : ℕ) :
    HasSum (fun j : ℕ => 2 * x ^ (2 * (j + m) + 1) / (2 * ((j + m : ℕ) : ℝ) + 1))
      (log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ∧
    HasSum (fun j : ℕ => 2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1) * x ^ (2 * j)) (2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2))) ∧
    (∀ j : ℕ, 2 * x ^ (2 * (j + m) + 1) / (2 * ((j + m : ℕ) : ℝ) + 1) ≤ 2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1) * x ^ (2 * j)) ∧
    0 < log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) ∧
    log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) ≤ 2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) := by
  have a := (hasSum_nat_add_iff' m).mpr (vf (x := x) (abs_lt.mpr ⟨by linarith, h1⟩))
  have g := (hasSum_geometric_of_lt_one (sq_nonneg x) (pow_lt_one₀ h0.le h1 two_ne_zero)).mul_left (2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1))
  have e : 2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1) * (1 - x ^ 2)⁻¹ = 2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) := by
    rw [← div_eq_mul_inv, div_div]
  rw [e] at g
  simp only [← pow_mul] at g
  have l : ∀ j : ℕ, 2 * x ^ (2 * (j + m) + 1) / (2 * ((j + m : ℕ) : ℝ) + 1) ≤ 2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1) * x ^ (2 * j) := fun j => by
    rw [show 2 * x ^ (2 * (j + m) + 1) = 2 * x ^ (2 * m + 1) * x ^ (2 * j) by ring, div_mul_eq_mul_div]
    refine div_le_div_of_nonneg_left (by positivity) (by positivity) ?_
    push_cast; linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  exact ⟨a, g, l, by rw [← a.tsum_eq]; exact a.summable.tsum_pos (fun j => by positivity) 0 (by positivity), hasSum_le l a g⟩

/-- pomozno -/
theorem ksi {x ξ : ℝ} (h : ξ ∈ uIcc 0 x) : |ξ| ≤ |x| := by simpa using abs_sub_left_of_mem_uIcc h

/-- pomozno -/
theorem naloga2_odvod (n : ℕ) (x ξ : ℝ) (h : ξ ∈ uIcc 0 x) : iteratedDeriv (n + 1) exp ξ = exp ξ ∧ exp ξ ≤ exp |x| ∧ |ξ| ≤ |x| :=
  ⟨dexp _ _, exp_le_exp.mpr ((le_abs_self ξ).trans (ksi h)), ksi h⟩

/-- pomozno -/
theorem oexp (x : ℝ) (n : ℕ) : |R exp 0 n x| ≤ exp |x| * (|x| ^ (n + 1) / (n + 1)!) := by
  have := ocen (f := exp) (a := 0) (x := x) (M := exp |x|) (n := n) (fun _ _ => Real.contDiff_exp.contDiffAt) fun t ht => by
    rw [dexp, abs_of_pos (exp_pos t)]; exact (naloga2_odvod n x t ht).2.1
  rwa [sub_zero, mul_div_assoc] at this

/-- ∑_{n≥1} aₙ = S. -/
def V1 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)

/-- Vrsta ∑_{n≥1} aₙ konvergira. -/
def K1 (a : ℕ → ℝ) : Prop := ∃ S, V1 a S

/-- pomozno -/
theorem v1_v0 {a : ℕ → ℝ} {S : ℝ} : V1 a S ↔ V0 a (a 0 + S) := by
  unfold V0 V1
  rw [← tendsto_add_atTop_iff_nat (f := fun n => ∑ k ∈ Finset.range n, a k) 1]
  simp only [Finset.sum_range_succ']
  constructor
  · intro h; rw [add_comm]; exact h.add_const _
  · intro h
    have := h.sub_const (a 0)
    simpa using this

/-- pomozno -/
theorem k1_k0 {a : ℕ → ℝ} : K1 a ↔ K0 a := by
  constructor
  · rintro ⟨S, h⟩; exact ⟨_, v1_v0.mp h⟩
  · rintro ⟨S, h⟩; exact ⟨S - a 0, v1_v0.mpr (by simpa using h)⟩

/-- pomozno -/
theorem k0_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K0 a ↔ Summable a :=
  ⟨fun ⟨S, h⟩ => ⟨S, (hasSum_iff_tendsto_nat_of_nonneg h0 S).mpr h⟩, fun h => ⟨_, v0 h.hasSum⟩⟩

/-- pomozno -/
theorem k1_sum {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n) : K1 a ↔ Summable a := k1_k0.trans (k0_sum h0)

/-- pomozno -/
theorem koncno {a b : ℕ → ℝ} (N : ℕ) (h : ∀ n ≥ N, a n = b n) (ha : K0 a) : K0 b := by
  obtain ⟨S, hS⟩ := ha
  refine ⟨S + (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k), ?_⟩
  refine (hS.add_const (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k)).congr' ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  simp only [Finset.sum_range_add]
  rw [Finset.sum_congr rfl fun k _ => h (N + k) (Nat.le_add_right _ _)]
  ring

/-- pomozno -/
theorem pser (p : ℝ) : (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p := by
  rw [k1_sum fun n => by positivity]; exact Real.summable_one_div_nat_rpow

/-- pomozno -/
theorem lim1n : Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) := tendsto_one_div_atTop_nhds_zero_nat

/-- pomozno -/
theorem geoK {a : ℝ} (ha : a ≠ 0) (q : ℝ) : (K0 fun n => a * q ^ n) ↔ |q| < 1 := by
  constructor
  · intro h
    by_contra hq
    have hq := not_lt.mp hq
    have h1 := (pot h).abs
    rw [abs_zero] at h1
    have := ge_of_tendsto' h1 (b := |a|) fun n => by
      rw [abs_mul, abs_pow]; exact le_mul_of_one_le_right (abs_nonneg a) (one_le_pow₀ hq)
    exact ha (abs_nonpos_iff.mp this)
  · intro h; exact ⟨_, v0 ((hasSum_geometric_of_abs_lt_one h).mul_left a)⟩

/-- pomozno -/
theorem geoV (a : ℝ) {q : ℝ} (h : |q| < 1) : V0 (fun n => a * q ^ n) (a / (1 - q)) := by
  rw [div_eq_mul_inv]; exact v0 ((hasSum_geometric_of_abs_lt_one h).mul_left a)

/-- pomozno -/
theorem prim {a b : ℕ → ℝ} (h : ∀ᶠ n in atTop, 0 ≤ a n ∧ a n ≤ b n) (hb : K0 b) : K0 a := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  have hb' : K0 fun n => if N ≤ n then b n else 0 := koncno N (fun n hn => by simp [show N ≤ n from hn]) hb
  have hs := (k0_sum (a := fun n => if N ≤ n then b n else 0) fun n => by
    split_ifs with hn
    · exact (hN n hn).1.trans (hN n hn).2
    · exact le_rfl).mp hb'
  have ha : K0 fun n => if N ≤ n then a n else 0 := by
    have nn : ∀ n, 0 ≤ if N ≤ n then a n else 0 := fun n => by
      split_ifs with hn
      · exact (hN n hn).1
      · exact le_rfl
    refine (k0_sum nn).mpr (Summable.of_nonneg_of_le nn (fun n => ?_) hs)
    split_ifs with hn
    · exact (hN n hn).2
    · exact le_rfl
  exact koncno N (fun n hn => by simp [show N ≤ n from hn]) ha

/-- pomozno -/
theorem kvoc {a : ℕ → ℝ} {L : ℝ} (ha : ∀ᶠ n in atTop, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L)) :
    (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a) := by
  have hn : Tendsto (fun n => ‖a (n + 1)‖ / ‖a n‖) atTop (𝓝 L) := by
    refine h.congr' ?_
    filter_upwards [ha, (tendsto_add_atTop_nat 1).eventually ha] with n h1 h2
    rw [Real.norm_of_nonneg h1.le, Real.norm_of_nonneg h2.le]
  refine ⟨fun hL => k1_k0.mpr ⟨_, v0 (summable_of_ratio_test_tendsto_lt_one hL (ha.mono fun n h => h.ne') hn).hasSum⟩,
    fun hL hk => ?_⟩
  have h0 := pot (k1_k0.mp hk)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha.and (h.eventually_const_lt hL))
  have hm : ∀ m, a N ≤ a (N + m) := fun m => by
    induction m with
    | zero => exact le_rfl
    | succ m ih =>
      have := hN (N + m) (Nat.le_add_right _ _)
      have h2 := (lt_div_iff₀ this.1).mp this.2
      rw [one_mul] at h2
      exact ih.trans h2.le
  have := ge_of_tendsto' ((tendsto_add_atTop_iff_nat N).mpr h0) fun m => by rw [add_comm]; exact hm m
  exact absurd (hN N le_rfl).1 (not_lt.mpr this)

/-- pomozno -/
theorem koren {a : ℕ → ℝ} {L : ℝ} (h0 : ∀ n, 0 ≤ a n) (h : Tendsto (fun n : ℕ => a n ^ (1 / (n : ℝ))) atTop (𝓝 L)) :
    (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a) := by
  have e : ∀ n ≥ 1, (a n ^ (1 / (n : ℝ))) ^ n = a n := fun n hn => by
    rw [one_div]; exact Real.rpow_inv_natCast_pow (h0 n) (by omega)
  have hL0 : 0 ≤ L := ge_of_tendsto' h fun n => Real.rpow_nonneg (h0 n) _
  constructor
  · intro hL
    obtain ⟨q, hq1, hq2⟩ := exists_between hL
    refine k1_k0.mpr (prim (b := fun n => 1 * q ^ n) ?_
      ((geoK one_ne_zero q).mpr (by rw [abs_of_pos (hL0.trans_lt hq1)]; exact hq2)))
    filter_upwards [h.eventually_lt_const hq1, eventually_ge_atTop 1] with n h1 h2
    refine ⟨h0 n, ?_⟩
    rw [one_mul, ← e n h2]
    exact pow_le_pow_left₀ (Real.rpow_nonneg (h0 n) _) h1.le n
  · intro hL hk
    have h1 := pot (k1_k0.mp hk)
    obtain ⟨n, hn1, hn2, hn3⟩ := ((h.eventually_const_lt hL).and ((eventually_ge_atTop 1).and
      (h1.eventually_lt_const one_pos))).exists
    have := one_le_pow₀ (n := n) hn1.le
    rw [e n hn2] at this
    linarith

/-- pomozno -/
theorem koren_div : ¬ K1 fun n => 1 / √(n : ℝ) := by
  have := pser (1 / 2)
  simp only [← Real.sqrt_eq_rpow] at this
  rw [this]; norm_num

/-- pomozno -/
theorem leibV {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * b n) S ∧
      (∀ m : ℕ, ∑ k ∈ Finset.range (2 * m), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) ≤ S ∧
        S ≤ ∑ k ∈ Finset.range (2 * m + 1), (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)) ∧
      ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ b (n + 1) := by
  have ha : Antitone fun n => b (n + 1) := antitone_nat_of_succ_le fun n => hb (n + 1) (by omega)
  have h1 : Tendsto (fun n => b (n + 1)) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).mpr h0
  obtain ⟨S, hS⟩ := ha.tendsto_alternating_series_of_tendsto_zero h1
  have e : ∀ n : ℕ, ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1) = ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b (k + 1) :=
    fun n => Finset.sum_congr rfl fun k _ => by rw [pow_succ, pow_succ]; ring
  have lo := fun m => ha.alternating_series_le_tendsto hS m
  have up := fun m => ha.tendsto_le_alternating_series hS m
  refine ⟨S, by unfold V1; simp only [e]; exact hS, fun m => by rw [e, e]; exact ⟨lo m, up m⟩, fun n => ?_⟩
  rw [e]
  rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
  · have a := lo m
    have b' := up m
    rw [Finset.sum_range_succ, pow_mul] at b'
    norm_num at b'
    rw [abs_le]
    have : 0 ≤ b (2 * m + 1) := le_of_tendsto h1 (by
      filter_upwards [eventually_ge_atTop (2 * m)] with k hk using ha hk)
    constructor <;> linarith
  · have a := lo (m + 1)
    have b' := up m
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, pow_succ, pow_mul] at a
    norm_num at a
    rw [abs_le]
    have : 0 ≤ b (2 * m + 1 + 1) := le_of_tendsto h1 (by
      filter_upwards [eventually_ge_atTop (2 * m + 1)] with k hk using ha hk)
    constructor <;> linarith

/-- pomozno -/
theorem absk {a : ℕ → ℝ} (h : K1 fun n => |a n|) : K1 a :=
  k1_k0.mpr ⟨_, v0 ((k1_sum fun n => abs_nonneg (a n)).mp h).of_abs.hasSum⟩

/-- pomozno -/
theorem jedro {c : ℕ → ℝ} {x₀ x₁ x : ℝ} (h : K0 fun n => c n * (x₁ - x₀) ^ n) (hx : |x - x₀| < |x₁ - x₀|) :
    (∃ M : ℝ, (∀ n, |c n * (x₁ - x₀) ^ n| ≤ M) ∧ ∀ n, |c n * (x - x₀) ^ n| ≤ M * (|x - x₀| / |x₁ - x₀|) ^ n) ∧
      |x - x₀| / |x₁ - x₀| < 1 ∧ K0 fun n => |c n * (x - x₀) ^ n| := by
  have hp : 0 < |x₁ - x₀| := (abs_nonneg _).trans_lt hx
  have hθ : |x - x₀| / |x₁ - x₀| < 1 := (div_lt_one hp).mpr hx
  obtain ⟨M, hM⟩ := (pot h).abs.bddAbove_range
  have h1 : ∀ n, |c n * (x₁ - x₀) ^ n| ≤ M := fun n => hM ⟨n, rfl⟩
  have h2 : ∀ n, |c n * (x - x₀) ^ n| ≤ M * (|x - x₀| / |x₁ - x₀|) ^ n := fun n => by
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right (h1 n) (by positivity))
    rw [abs_mul, abs_mul, abs_pow, abs_pow, div_pow]
    have : |x₁ - x₀| ^ n ≠ 0 := by positivity
    field_simp
  refine ⟨⟨M, h1, h2⟩, hθ, (k0_sum fun n => abs_nonneg _).mpr (Summable.of_nonneg_of_le (fun n => abs_nonneg _) h2
    ((summable_geometric_of_lt_one (by positivity) hθ).mul_left M))⟩

/-- pomozno -/
theorem kvk {c : ℕ → ℝ} {x₀ R x : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R)
    (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) (hx : x ≠ x₀) :
    Tendsto (fun n => |c (n + 1) * (x - x₀) ^ (n + 1)| / |c n * (x - x₀) ^ n|) atTop (𝓝 (|x - x₀| / R)) := by
  have hx' : |x - x₀| ≠ 0 := abs_ne_zero.mpr (sub_ne_zero.mpr hx)
  refine ((h.inv₀ hR.ne').const_mul |x - x₀|).congr' ?_
  filter_upwards [hc, (tendsto_add_atTop_nat 1).eventually hc] with n h1 h2
  have h1' := abs_ne_zero.mpr h1
  have h2' := abs_ne_zero.mpr h2
  rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_div]
  field_simp
  ring

/-- pomozno -/
theorem polmer {c : ℕ → ℝ} {x₀ R : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R)
    (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) (x : ℝ) :
    (x ≠ x₀ → Tendsto (fun n => |c (n + 1) * (x - x₀) ^ (n + 1)| / |c n * (x - x₀) ^ n|) atTop (𝓝 (|x - x₀| / R))) ∧
    (|x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (R < |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have k := fun hx : x ≠ x₀ => kvk hc hR h hx
  have pos : x ≠ x₀ → ∀ᶠ n in atTop, 0 < |c n * (x - x₀) ^ n| := fun hx => hc.mono fun n hn =>
    abs_pos.mpr (mul_ne_zero hn (pow_ne_zero _ (sub_ne_zero.mpr hx)))
  refine ⟨k, fun hx => ?_, fun hx => ?_⟩
  · by_cases hxx : x = x₀
    · refine (k0_sum fun n => abs_nonneg _).mpr (summable_of_ne_finset_zero (s := {0}) fun n hn => ?_)
      rw [hxx, sub_self, zero_pow (by simpa using hn), mul_zero, abs_zero]
    · exact k1_k0.mp ((kvoc (pos hxx) (k hxx)).1 ((div_lt_one hR).mpr hx))
  · have hxx : x ≠ x₀ := by rintro rfl; rw [sub_self, abs_zero] at hx; linarith
    intro hk
    obtain ⟨R', h1, h2⟩ := exists_between hx
    have hR' : 0 < R' := hR.trans h1
    have := (jedro (x₁ := x) (x := x₀ + R') hk (by rw [add_sub_cancel_left, abs_of_pos hR']; exact h2)).2.2
    have hne : x₀ + R' ≠ x₀ := by linarith
    have hp : ∀ᶠ n in atTop, 0 < |c n * (x₀ + R' - x₀) ^ n| := hc.mono fun n hn =>
      abs_pos.mpr (mul_ne_zero hn (pow_ne_zero _ (sub_ne_zero.mpr hne)))
    refine (kvoc (a := fun n => |c n * (x₀ + R' - x₀) ^ n|) hp (kvk hc hR h hne)).2 ?_ (k1_k0.mpr this)
    rw [add_sub_cancel_left, abs_of_pos hR', lt_div_iff₀ hR]; linarith

/-- pomozno -/
theorem polmer_koren {c : ℕ → ℝ} {x₀ l : ℝ} (h : Tendsto (fun n : ℕ => |c n| ^ (1 / (n : ℝ))) atTop (𝓝 l)) (x : ℝ) :
    (l * |x - x₀| < 1 → K0 fun n => |c n * (x - x₀) ^ n|) ∧ (1 < l * |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have t : Tendsto (fun n : ℕ => |c n * (x - x₀) ^ n| ^ (1 / (n : ℝ))) atTop (𝓝 (l * |x - x₀|)) := by
    refine (h.mul_const |x - x₀|).congr' ?_
    filter_upwards [eventually_ne_atTop 0] with n hn
    rw [abs_mul, abs_pow, Real.mul_rpow (abs_nonneg _) (by positivity), one_div, Real.pow_rpow_inv_natCast (abs_nonneg _) hn]
  refine ⟨fun h1 => k1_k0.1 ((koren (fun n => abs_nonneg _) t).1 h1), fun h1 k => ?_⟩
  have z := (pot k).abs
  rw [abs_zero] at z
  have g : ∀ᶠ n : ℕ in atTop, 1 < |c n * (x - x₀) ^ n| := by
    filter_upwards [t.eventually_const_lt h1, eventually_ne_atTop 0] with n hn h0
    by_contra hc
    exact absurd (Real.rpow_le_one (abs_nonneg _) (not_lt.1 hc) (by positivity)) (not_le.2 hn)
  obtain ⟨n, h2, h3⟩ := (g.and (z.eventually_lt_const one_pos)).exists
  linarith

/-- pomozno -/
theorem cauchy_hadamard (c : ℕ → ℝ) (x₀ : ℝ) : ∃ R : ℝ≥0∞,
    1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧
    ∀ x : ℝ, (ENNReal.ofReal |x - x₀| < R → K0 fun n => |c n * (x - x₀) ^ n|) ∧
      (R < ENNReal.ofReal |x - x₀| → ¬ K0 fun n => c n * (x - x₀) ^ n) := by
  have hn (n : ℕ) : ‖FormalMultilinearSeries.ofScalars ℝ c n‖ = |c n| := FormalMultilinearSeries.ofScalars_norm ℝ c n
  have ha (x : ℝ) : ENNReal.ofReal |x - x₀| = (Real.nnabs (x - x₀) : ℝ≥0∞) := by
    rw [← ENNReal.ofReal_coe_nnreal, Real.coe_nnabs]
  refine ⟨(FormalMultilinearSeries.ofScalars ℝ c).radius, ?_, fun x => ⟨fun h => ?_, fun h hk => ?_⟩⟩
  · rw [FormalMultilinearSeries.radius_eq_liminf, one_div, ENNReal.inv_liminf]
    congr 1
    funext n
    rw [one_div, inv_inv, ← ENNReal.ofReal_coe_nnreal, NNReal.coe_rpow, coe_nnNorm, hn]
  · rw [ha] at h
    refine (k0_sum fun n => abs_nonneg _).2 ?_
    refine ((FormalMultilinearSeries.ofScalars ℝ c).summable_norm_mul_pow h).congr fun n => ?_
    rw [hn, Real.coe_nnabs, abs_mul, abs_pow]
  · rw [ha] at h
    refine absurd h (not_lt.2 ((FormalMultilinearSeries.ofScalars ℝ c).le_radius_of_tendsto (l := 0) ?_))
    have := (pot hk).abs
    rw [abs_zero] at this
    refine this.congr fun n => ?_
    rw [hn, Real.coe_nnabs, abs_mul, abs_pow]

/-- R je konvergenčni polmer vrste ∑ cₙ(x − a)ⁿ. -/
def Pol (c : ℕ → ℝ) (a : ℝ) (R : ℝ≥0∞) : Prop := ∀ x : ℝ, (ENNReal.ofReal |x - a| < R → K0 fun n => |c n * (x - a) ^ n|) ∧
  (R < ENNReal.ofReal |x - a| → ¬ K0 fun n => c n * (x - a) ^ n)

/-- Kompleksna vrsta konvergira. -/
def KC (u : ℕ → ℂ) : Prop := ∃ S, Tendsto (fun n => ∑ k ∈ Finset.range n, u k) atTop (𝓝 S)

/-- pomozno -/
theorem polr {c : ℕ → ℝ} {a R : ℝ} (hR : 0 < R) (h : ∀ x : ℝ, (|x - a| < R → K0 fun n => |c n * (x - a) ^ n|) ∧ (R < |x - a| → ¬ K0 fun n => c n * (x - a) ^ n)) :
    Pol c a (ENNReal.ofReal R) := fun x =>
  ⟨fun h1 => (h x).1 ((ENNReal.ofReal_lt_ofReal_iff hR).mp h1), fun h1 => (h x).2 ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg hR.le).mp h1)⟩

/-- pomozno -/
theorem polk {c : ℕ → ℝ} {a R : ℝ} (hc : ∀ᶠ n in atTop, c n ≠ 0) (hR : 0 < R) (h : Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R)) : Pol c a (ENNReal.ofReal R) :=
  polr hR fun x => (polmer hc hR h x).2

/-- pomozno -/
theorem polinf {c : ℕ → ℝ} {a : ℝ} (h : ∀ x : ℝ, K0 fun n => |c n * (x - a) ^ n|) : Pol c a ⊤ := fun x => ⟨fun _ => h x, fun h => absurd h not_top_lt⟩

/-- pomozno -/
theorem absh {u : ℕ → ℝ} {S : ℝ} (h : HasSum u S) : K0 fun n => |u n| := ⟨_, v0 h.summable.abs.hasSum⟩

/-- Polmer kompleksne vrste; za realne koeficiente je isti.
pomozno -/
theorem polc (c : ℕ → ℂ) (a : ℂ) : ∃ R : ℝ≥0∞, ∀ z : ℂ, (ENNReal.ofReal ‖z - a‖ < R → Summable fun n => ‖c n * (z - a) ^ n‖) ∧
    (R < ENNReal.ofReal ‖z - a‖ → ¬ KC fun n => c n * (z - a) ^ n) := by
  have ha (z : ℂ) : ENNReal.ofReal ‖z - a‖ = (‖z - a‖₊ : ℝ≥0∞) := by rw [← ENNReal.ofReal_coe_nnreal, coe_nnNorm]
  refine ⟨(FormalMultilinearSeries.ofScalars ℂ c).radius, fun z => ⟨fun h => ?_, fun h hk => ?_⟩⟩
  · rw [ha] at h
    refine ((FormalMultilinearSeries.ofScalars ℂ c).summable_norm_mul_pow h).congr fun n => ?_
    rw [FormalMultilinearSeries.ofScalars_norm, coe_nnNorm, norm_mul, norm_pow]
  · rw [ha] at h
    refine absurd h (not_lt.2 ((FormalMultilinearSeries.ofScalars ℂ c).le_radius_of_tendsto (l := 0) ?_))
    obtain ⟨S, hS⟩ := hk
    have h1 := ((tendsto_add_atTop_iff_nat 1).mpr hS).sub hS
    rw [sub_self] at h1
    have h2 := (h1.congr fun n => by rw [Finset.sum_range_succ, add_sub_cancel_left]).norm
    rw [norm_zero] at h2
    refine h2.congr fun n => ?_
    rw [FormalMultilinearSeries.ofScalars_norm, coe_nnNorm, norm_mul, norm_pow]

/-- pomozno -/
theorem kck {u : ℕ → ℝ} : KC (fun n => (u n : ℂ)) ↔ K0 u := by
  constructor
  · rintro ⟨S, h⟩
    refine ⟨S.re, ((Complex.continuous_re.tendsto S).comp h).congr fun n => ?_⟩
    simp
  · rintro ⟨S, h⟩
    refine ⟨(S : ℂ), ((Complex.continuous_ofReal.tendsto S).comp h).congr fun n => ?_⟩
    simp

/-- pomozno -/
theorem fps {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) (n : ℕ) :
    ContDiffOn ℝ n f (Metric.ball a r) := by
  have H : HasFPowerSeriesOnBall f (FormalMultilinearSeries.ofScalars ℝ c) a (ENNReal.ofReal r) := by
    have hrad : ENNReal.ofReal r ≤ (FormalMultilinearSeries.ofScalars ℝ c).radius := by
      refine ENNReal.le_of_forall_nnreal_lt fun s hs => ?_
      have hs' : (s : ℝ) < r := by
        rw [← ENNReal.ofReal_coe_nnreal] at hs
        exact (ENNReal.ofReal_lt_ofReal_iff hr).mp hs
      have h1 := (pot ⟨_, h (a + s) (by simpa using hs')⟩).abs
      refine FormalMultilinearSeries.le_radius_of_tendsto _ (l := 0) ?_
      rw [abs_zero] at h1
      refine h1.congr fun k => ?_
      rw [add_sub_cancel_left, FormalMultilinearSeries.ofScalars_norm, abs_mul, abs_pow, NNReal.abs_eq, Real.norm_eq_abs]
    refine ⟨hrad, ENNReal.ofReal_pos.mpr hr, fun {y} hy => ?_⟩
    have h1 := FormalMultilinearSeries.hasSum _ (Metric.eball_subset_eball hrad hy)
    have h2 : |a + y - a| < r := by
      rw [add_sub_cancel_left]
      rw [Metric.mem_eball, edist_zero_right, ← ofReal_norm] at hy
      exact (ENNReal.ofReal_lt_ofReal_iff hr).mp hy
    have h3 := h (a + y) h2
    simp only [FormalMultilinearSeries.ofScalars_apply_eq, smul_eq_mul, add_sub_cancel_left] at h1 h3 ⊢
    rwa [ena (v0 h1) h3] at h1
  have := H.analyticOnNhd.contDiffOn (n := n) (Metric.isOpen_eball.uniqueDiffOn)
  rwa [Metric.eball_ofReal] at this

/-- pomozno -/
theorem geo (x : ℝ) : (|x| < 1 → HasSum (fun n : ℕ => x ^ n) (1 / (1 - x))) ∧ ((K0 fun n => x ^ n) ↔ |x| < 1) :=
  ⟨fun h => by rw [one_div]; exact hasSum_geometric_of_abs_lt_one h, by simpa using geoK one_ne_zero x⟩

/-- pomozno -/
theorem limq : Tendsto (fun n : ℕ => ((n : ℝ) + 1) / n) atTop (𝓝 1) := by
  have := tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ) |>.const_add 1
  rw [add_zero] at this
  refine this.congr' ?_
  filter_upwards [eventually_ne_atTop 0] with n hn
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  field_simp

/-- pomozno -/
theorem limqs : Tendsto (fun n : ℕ => √(((n : ℝ) + 1) / n)) atTop (𝓝 1) := by simpa using limq.sqrt

/-- pomozno -/
theorem qk {q : ℝ} (hq : 0 < q) (n : ℕ) (hn : 1 ≤ n) : 1 / ((n : ℝ) * q ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * q ^ (n + 1))) = q * (((n : ℝ) + 1) / n) := by
  have : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  push_cast; rw [pow_succ]; field_simp

/-- pomozno -/
theorem qp {q : ℝ} (hq : 0 < q) (a : ℝ) : Pol (fun n => 1 / ((n : ℝ) * q ^ n)) a (ENNReal.ofReal q) := by
  refine polk ?_ hq ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
    positivity
  · have := limq.const_mul q
    rw [mul_one] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with n hn
    rw [qk hq n hn, abs_of_pos]
    have : (0 : ℝ) < n := by exact_mod_cast hn
    positivity

/-- pomozno -/
theorem alt1 : K1 fun n => (-1) ^ (n + 1) * (1 / (n : ℝ)) := by
  obtain ⟨S, h, -⟩ := leibV (b := fun n : ℕ => 1 / (n : ℝ)) (fun n hn => one_div_le_one_div_of_le (by exact_mod_cast hn) (by push_cast; linarith)) lim1n
  exact ⟨S, h⟩

/-- pomozno -/
theorem qm {q : ℝ} (hq : 0 < q) : (∀ n : ℕ, 1 / ((n : ℝ) * q ^ n) * (-q) ^ n = (-1) ^ n / n) ∧ (∀ n : ℕ, 1 / ((n : ℝ) * q ^ n) * q ^ n = 1 / n) ∧
    (K0 fun n => (-1 : ℝ) ^ n / n) ∧ ¬ K0 fun n => 1 / (n : ℝ) := by
  refine ⟨fun n => ?_, fun n => ?_, ?_, ?_⟩
  · rw [neg_pow q]; have : q ^ n ≠ 0 := by positivity
    field_simp
  · have : q ^ n ≠ 0 := by positivity
    field_simp
  · have := neg0 (k1_k0.mp alt1)
    refine Eq.mp (congrArg K0 (funext fun n => ?_)) this
    rw [pow_succ]; ring
  · intro h
    have := (pser 1).mp (by simpa using k1_k0.mpr h)
    exact lt_irrefl _ this

/-- pomozno -/
theorem qi {q : ℝ} (hq : 0 < q) (x : ℝ) : (K0 fun n => 1 / ((n : ℝ) * q ^ n) * x ^ n) ↔ x ∈ Ico (-q) q := by
  have h := qp hq 0 x
  simp only [sub_zero] at h
  obtain ⟨a, b, c, d⟩ := qm hq
  constructor
  · intro hk
    have h1 : |x| ≤ q := not_lt.mp fun h1 => h.2 ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg hq.le).mpr h1) hk
    refine ⟨(abs_le.mp h1).1, lt_of_le_of_ne (abs_le.mp h1).2 ?_⟩
    rintro rfl
    simp only [b] at hk; exact d hk
  · rintro ⟨h1, h2⟩
    rcases h1.eq_or_lt with rfl | h1
    · simp only [a]; exact c
    · exact ⟨_, v0 ((k0_sum fun n => abs_nonneg _).mp (h.1 ((ENNReal.ofReal_lt_ofReal_iff hq).mpr (abs_lt.mpr ⟨h1, h2⟩)))).of_abs.hasSum⟩

/-- Vrsta za 1/(1 + x²).
pomozno -/
theorem at1 (x : ℝ) : (|x| < 1 → HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) (1 / (1 + x ^ 2))) ∧ ((K0 fun n => (-1) ^ n * x ^ (2 * n)) ↔ |x| < 1) := by
  have e : (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) = fun n => (-x ^ 2) ^ n := by funext n; rw [neg_pow (x ^ 2), pow_mul]
  have h1 : |-x ^ 2| < 1 ↔ |x| < 1 := by rw [abs_neg, abs_pow, pow_lt_one_iff_of_nonneg (abs_nonneg x) two_ne_zero]
  rw [e]
  refine ⟨fun h => ?_, by rw [(geo _).2, h1]⟩
  have := (geo (-x ^ 2)).1 (h1.mpr h)
  rwa [sub_neg_eq_add] at this

/-- pomozno -/
theorem at2 (x : ℝ) : (|x| < 1 → HasSum (fun n : ℕ => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (arctan x)) ∧
    (1 < |x| → ¬ K0 fun n => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) := by
  constructor
  · intro h
    refine (Real.hasSum_arctan (by rwa [Real.norm_eq_abs])).congr_fun fun n => ?_
    push_cast; ring
  · intro h hk
    have h1 := (pot hk).abs
    have h2 := (tendsto_pow_const_div_const_pow_of_one_lt 1 h).comp (tendsto_atTop_mono (fun n : ℕ => (by omega : n ≤ 2 * n + 1)) tendsto_id)
    have h3 := h1.mul h2
    rw [abs_zero, mul_zero] at h3
    refine one_ne_zero (tendsto_nhds_unique (tendsto_const_nhds (x := (1 : ℝ))) (h3.congr fun n => ?_))
    have hx : |x| ^ (2 * n + 1) ≠ 0 := (pow_pos (by linarith) _).ne'
    have hn : |2 * (n : ℝ) + 1| = 2 * n + 1 := abs_of_pos (by positivity)
    simp only [Function.comp]
    rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_div, abs_pow, hn]; push_cast; field_simp

/-- Alternirajoča vrsta s strogo padajočimi členi: napaka je manjša od prvega izpuščenega člena.
pomozno -/
theorem leibs {b : ℕ → ℝ} (hb : StrictAnti b) (h0 : Tendsto b atTop (𝓝 0)) {S : ℝ} (hS : V0 (fun n => (-1) ^ n * b n) S) (n : ℕ) :
    |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| < b n := by
  have h2 := leib hb.antitone h0 hS (n + 2)
  rw [Finset.sum_range_succ, Finset.sum_range_succ, pow_succ] at h2
  have h3 := hb (Nat.lt_succ_self n)
  have h4 := hb (Nat.lt_succ_self (n + 1))
  have h5 : 0 ≤ b (n + 2) := hb.antitone.le_of_tendsto h0 _
  rcases neg_one_pow_eq_or ℝ n with e | e <;> rw [e] at h2 <;> rw [abs_le] at h2 <;> rw [abs_lt] <;> constructor <;>
    simp only [Nat.succ_eq_add_one] at h3 h4 <;> linarith [h2.1, h2.2]

/-- pomozno -/
theorem fpad {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 1) (n : ℕ) : x ^ (n + 2) / (n + 2)! < x ^ (n + 1) / (n + 1)! := by
  rw [Nat.factorial_succ (n + 1), pow_succ, div_lt_div_iff₀ (by positivity) (by positivity)]
  push_cast
  have a : 0 < x ^ (n + 1) * ((n + 1)! : ℝ) := by positivity
  nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- pomozno -/
theorem emx (x : ℝ) : V0 (fun n => (-1) ^ n * (x ^ n / n !)) (exp (-x)) := by
  refine v0 ((vexp (-x)).congr_fun fun n => ?_)
  rw [neg_pow x]; ring

/-- pomozno -/
theorem emo {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (n : ℕ) : |exp (-x) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (x ^ k / k !)| < x ^ n / n ! := by
  refine leibs (strictAnti_nat_of_succ_lt fun n => ?_) (fakt x) (emx x) n
  rcases n with - | n
  · simpa using h1
  · exact fpad h0 h1.le n

/-- pomozno -/
theorem sio {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 1) (n : ℕ) : |sin x - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (x ^ (2 * k + 1) / (2 * k + 1)!)| < x ^ (2 * n + 1) / (2 * n + 1)! := by
  refine leibs (b := fun k => x ^ (2 * k + 1) / (2 * k + 1)!) (strictAnti_nat_of_succ_lt fun n => ?_) ?_ ?_ n
  · exact (fpad h0 h1 (2 * n + 1)).trans (fpad h0 h1 (2 * n))
  · exact (fakt x).comp (tendsto_atTop_mono (fun n : ℕ => (by omega : n ≤ 2 * n + 1)) tendsto_id)
  · exact v0 ((Real.hasSum_sin x).congr_fun fun n => by ring)

/-- pomozno -/
theorem e01 : |exp (-0.1) - 0.904837| < 0.000001 :=
  eoc 6 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])

/-- pomozno -/
theorem bpol {α : ℝ} (hα : ∀ n : ℕ, α ≠ n) : Pol (bin α) 0 (ENNReal.ofReal 1) := by
  have hb : ∀ n, bin α n ≠ 0 := fun n => by
    unfold bin
    exact div_ne_zero (Finset.prod_ne_zero_iff.mpr fun i _ => sub_ne_zero.mpr (hα i)) (by positivity)
  refine polk (Eventually.of_forall hb) one_pos ?_
  have h1 : Tendsto (fun n : ℕ => (α - n) / ((n : ℝ) + 1)) atTop (𝓝 (-1)) := by
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (α + 1) |>.sub_const 1
    rw [mul_zero, zero_sub] at this
    refine this.congr fun n => ?_
    field_simp; ring
  have h2 := (h1.inv₀ (by norm_num)).abs
  norm_num at h2
  refine h2.congr fun n => ?_
  have h3 := binr α n
  have h4 : α - n ≠ 0 := sub_ne_zero.mpr (hα n)
  have h5 := hb (n + 1)
  have h6 : (n : ℝ) + 1 ≠ 0 := by positivity
  congr 1
  rw [div_eq_div_iff h4 h5]; linear_combination h3

/-- pomozno -/
theorem lpol : Pol (fun n => (-1) ^ (n + 1) / (n : ℝ)) 0 (ENNReal.ofReal 1) := by
  have h := qp one_pos 0
  intro x
  have h1 := h (-x)
  simp only [sub_zero, abs_neg, one_pow, mul_one] at h1 ⊢
  have e : ∀ n : ℕ, (-1 : ℝ) ^ (n + 1) / n * x ^ n = -(1 / n * (-x) ^ n) := fun n => by rw [neg_pow x, pow_succ]; ring
  simp only [e, abs_neg]
  refine ⟨h1.1, fun hx hk => h1.2 hx ?_⟩
  simpa using neg0 hk

/-- pomozno -/
theorem lnv {x : ℝ} (h1 : -1 < x) (h2 : x ≤ 1) : V1 (fun n => (-1) ^ (n + 1) * (x ^ n / n)) (log (1 + x)) := by
  have := vlog h1 h2
  unfold V0 at this; unfold V1
  refine this.congr fun n => Finset.sum_congr rfl fun k _ => ?_
  beta_reduce
  rw [pow_succ, pow_succ]; push_cast; ring

/-- pomozno -/
theorem spol : (∀ x : ℝ, HasSum (fun n : ℕ => x ^ n / n !) (exp x) ∧ HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!) (sin x) ∧
    HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n) / (2 * n)!) (cos x)) := fun x => ⟨vexp x, Real.hasSum_sin x, Real.hasSum_cos x⟩

/-! ## Razlaga -/

/-- Delna vsota T₇(1) in polinomi T₀, T₁, T₂.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#stopnice
besedilo: »Pri $n = 7$ smo že na štirih decimalkah števila $e \approx 2{,}71828$. Na grafu si predstavljaj krivuljo $y = e^{x}$ in ob njej polinome $T_0 = 1$, $T_1 = 1 + x$, $T_2 = 1 + x + \frac{x^{2}}{2}$, … Vsi se dotikajo krivulje v točki $x = 0$« -/
theorem stopnice : |(∑ k ∈ Finset.range 8, (1 : ℝ) ^ k / (k ! : ℝ)) - exp 1| < 0.00005 ∧ |exp 1 - 2.71828| < 0.000005 ∧
    (∀ x, T exp 0 0 x = 1 ∧ T exp 0 1 x = 1 + x ∧ T exp 0 2 x = 1 + x + x ^ 2 / 2) ∧ ∀ n, T exp 0 n 0 = exp 0 := by
  have h1 := Real.exp_one_gt_d9
  have h2 := Real.exp_one_lt_d9
  have tc1 : ∀ n, tc exp 0 n = 1 / n ! := fun n => by unfold tc; rw [dexp, exp_zero]
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, fun x => ?_, fun n => ?_⟩
  · have : ∑ k ∈ Finset.range 8, (1 : ℝ) ^ k / k ! = 685 / 252 := by norm_num [Finset.sum_range_succ, Nat.factorial]
    rw [this, abs_lt]; constructor <;> linarith
  · unfold T; simp only [tc1, Finset.sum_range_succ, Finset.sum_range_zero]
    norm_num [Nat.factorial]; ring
  · unfold T
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by rw [sub_self, zero_pow (Nat.succ_ne_zero k), mul_zero]]
    simp [tc1]

/-- pomozno -/
theorem c10 (n : ℕ) : (10 : ℝ) ^ (n + 1) / (n + 1)! = 10 ^ n / n ! * (10 / (n + 1)) := by
  rw [Nat.factorial_succ, pow_succ]; push_cast; field_simp

/-- pomozno -/
theorem c10m (n : ℕ) : (10 : ℝ) ^ n / n ! ≤ 10 ^ 10 / 10 ! := by
  have hp : ∀ n : ℕ, (0 : ℝ) < 10 ^ n / n ! := fun n => by positivity
  rcases le_total n 10 with h | h
  · interval_cases n <;> norm_num [Nat.factorial]
  · induction n, h using Nat.le_induction with
    | base => exact le_rfl
    | succ k hk ih =>
      rw [c10]
      have : (10 : ℝ) ≤ k + 1 := by exact_mod_cast hk.trans (Nat.le_succ k)
      exact (mul_le_of_le_one_right (hp k).le ((div_le_one (by positivity)).mpr this)).trans ih

/-- Vrsta za e¹⁰ in največja člena.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#premisli-deset
besedilo: »Da, a počasneje. Člen $\frac{10^{n}}{n!}$ raste, dokler je $\frac{10}{n} \ge 1$, nato pada. Največja sta člena pri $n = 9$ in $n = 10$, oba približno $2756$. Potem $n!$ prevlada in vsota konvergira, ker ima vrsta za $e^{x}$ konvergenčni polmer $\infty$.« -/
theorem premisli_deset : HasSum (fun n : ℕ => (10 : ℝ) ^ n / n !) (exp 10) ∧ (∀ n : ℕ, (10 : ℝ) ^ (n + 1) / (n + 1)! = 10 ^ n / n ! * (10 / ((n + 1 : ℕ) : ℝ))) ∧
    (∀ n : ℕ, (1 : ℝ) ≤ 10 / ((n + 1 : ℕ) : ℝ) → (10 : ℝ) ^ n / n ! ≤ 10 ^ (n + 1) / (n + 1)!) ∧
    (∀ n : ℕ, 10 / ((n + 1 : ℕ) : ℝ) < 1 → (10 : ℝ) ^ (n + 1) / (n + 1)! < 10 ^ n / n !) ∧ (∀ n : ℕ, (10 : ℝ) ^ n / n ! ≤ 10 ^ 10 / 10 !) ∧
    (10 : ℝ) ^ 9 / 9 ! = 10 ^ 10 / 10 ! ∧ |(10 : ℝ) ^ 9 / (9 ! : ℝ) - 2756| < 0.5 ∧ Pol (fun n => 1 / (n ! : ℝ)) 0 ⊤ := by
  have hp : ∀ n : ℕ, (0 : ℝ) < 10 ^ n / n ! := fun n => by positivity
  refine ⟨vexp 10, fun n => by rw [c10]; push_cast; rfl, fun n h => ?_, fun n h => ?_, c10m, by norm_num [Nat.factorial], by norm_num [Nat.factorial, abs_lt], ?_⟩
  · rw [c10]; push_cast at h; exact le_mul_of_one_le_right (hp n).le h
  · rw [c10]; push_cast at h; exact mul_lt_of_lt_one_right (hp n) h
  · refine polinf fun x => absh (S := exp x) ((vexp x).congr_fun fun n => ?_)
    rw [sub_zero]; ring

example := premisli_deset.2.2.1 0 (by norm_num)
example := premisli_deset.2.2.2.1 10 (by norm_num)

/-- Geometrijska vrsta in obstoj polmera za vsako potenčno vrsto.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#premica
besedilo: »Geometrijska vrsta $1 + x + x^{2} + \dots$ ima vsoto $\frac{1}{1-x}$, a samo za $|x| < 1$. Za vsako vrsto potenc okoli središča $a$ obstaja število $R$ med $0$ in $\infty$« -/
theorem premica : (∀ x : ℝ, |x| < 1 → HasSum (fun n : ℕ => x ^ n) (1 / (1 - x))) ∧ (∀ x : ℝ, (K0 fun n => x ^ n) ↔ |x| < 1) ∧
    ∀ (c : ℕ → ℝ) (a : ℝ), ∃ R : ℝ≥0∞, Pol c a R := by
  refine ⟨fun x => (geo x).1, fun x => (geo x).2, fun c a => ?_⟩
  obtain ⟨R, -, h⟩ := cauchy_hadamard c a
  exact ⟨R, h⟩

example := premica.1 0 (by norm_num)

/-- Krog konvergence v kompleksni ravnini; realni interval je njegov presek z realno osjo.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#polmer-kompleksno
besedilo: »če namesto $x$ vstavimo kompleksni $z$, vrsta konvergira na krogu $|z - a| < R$ v kompleksni ravnini in divergira zunaj njega. Realni interval je le presek tega kroga z realno osjo.« -/
theorem polmer_kompleksno (c : ℕ → ℂ) (a : ℂ) : (∃ R : ℝ≥0∞, ∀ z : ℂ, (ENNReal.ofReal ‖z - a‖ < R → Summable fun n => ‖c n * (z - a) ^ n‖) ∧
      (R < ENNReal.ofReal ‖z - a‖ → ¬ KC fun n => c n * (z - a) ^ n)) ∧
    ∀ (r : ℕ → ℝ) (b : ℝ) (R : ℝ≥0∞), (∀ z : ℂ, (ENNReal.ofReal ‖z - b‖ < R → Summable fun n => ‖(r n : ℂ) * (z - b) ^ n‖) ∧
      (R < ENNReal.ofReal ‖z - b‖ → ¬ KC fun n => (r n : ℂ) * (z - b) ^ n)) → Pol r b R := by
  refine ⟨polc c a, fun r b R h x => ?_⟩
  have h1 := h x
  rw [← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at h1
  simp only [← Complex.ofReal_pow, ← Complex.ofReal_mul, Complex.norm_real, Real.norm_eq_abs] at h1
  exact ⟨fun h2 => ⟨_, v0 (h1.1 h2).hasSum⟩, fun h2 h3 => h1.2 h2 (kck.mpr h3)⟩

example : ∃ R, Pol (fun _ => 1) 0 R := by
  obtain ⟨R, h⟩ := (polmer_kompleksno (fun n => (((fun _ => 1 : ℕ → ℝ) n : ℝ) : ℂ)) ((0 : ℝ) : ℂ)).1
  exact ⟨R, (polmer_kompleksno (fun _ => 0) 0).2 (fun _ => 1) 0 R h⟩

/-- Sklepanje iz konvergence pri −4.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#premisli-stiri
besedilo: »Ker konvergira pri $-4$, je $R \ge 4$. Pri $x = 3$ zato konvergira absolutno, saj je $|3| < 4$. Pri $x = 5$ ne vemo: lahko je $R = 4$ (divergenca) ali $R$ večji (konvergenca).« -/
theorem premisli_stiri : (∀ (c : ℕ → ℝ) (R : ℝ≥0∞), Pol c 0 R → (K0 fun n => c n * (-4) ^ n) → 4 ≤ R ∧ |(3 : ℝ)| < 4 ∧ K0 fun n => |c n * 3 ^ n|) ∧
    (∃ c : ℕ → ℝ, Pol c 0 4 ∧ (K0 fun n => c n * (-4) ^ n) ∧ ¬ K0 fun n => c n * 5 ^ n) ∧
    ∃ c : ℕ → ℝ, Pol c 0 (ENNReal.ofReal 5.5) ∧ (K0 fun n => c n * (-4) ^ n) ∧ K0 fun n => c n * 5 ^ n := by
  have o4 : ENNReal.ofReal 4 = 4 := by simp
  refine ⟨fun c R h hk => ?_, ⟨fun n => 1 / ((n : ℝ) * 4 ^ n), ?_, (qi (by norm_num) _).mpr (by norm_num), fun h => ?_⟩,
    ⟨fun n => 1 / ((n : ℝ) * 5.5 ^ n), ?_, (qi (by norm_num) _).mpr (by norm_num), (qi (by norm_num) _).mpr (by norm_num)⟩⟩
  · have h4 : 4 ≤ R := by
      refine not_lt.mp fun h1 => (h (-4)).2 ?_ (by simpa using hk)
      rw [show |(-4 : ℝ) - 0| = 4 by norm_num, o4]; exact h1
    refine ⟨h4, by norm_num, ?_⟩
    have := (h 3).1 (lt_of_lt_of_le ?_ h4)
    · simpa using this
    · rw [← o4]; exact (ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mpr (by norm_num)
  · have := qp (q := 4) (by norm_num) 0
    rwa [o4] at this
  · have := (qi (by norm_num) _).mp h
    norm_num at this
  · exact qp (by norm_num) 0

example := premisli_stiri.1 (fun _ => 0) ⊤ (polinf fun x => by simpa using ⟨0, by simp [V0]⟩) ⟨0, by simp [V0]⟩

/-- pomozno -/
theorem ch (c : ℕ → ℝ) (a : ℝ) : ∃ R : ℝ≥0∞, 1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧ Pol c a R := cauchy_hadamard c a

/-- Cauchy–Hadamardova formula (v [0, ∞], 1/0 = ∞, 1/∞ = 0).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#cauchy-hadamard
besedilo: »$$\frac{1}{R} = \limsup_{n\to\infty} \sqrt[n]{|a_n|},$$« -/
theorem cauchy_hadamard_formula (c : ℕ → ℝ) (a : ℝ) : ∃ R : ℝ≥0∞, 1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧ Pol c a R := ch c a

/-- Pomožno: kvocient z robno limito: limita 0 da R = 0, limita ∞ da R = ∞.
pomozno -/
theorem kvocient_rob (c : ℕ → ℝ) (a : ℝ) (hc : ∀ᶠ n in atTop, c n ≠ 0) :
    (Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 0) → Pol c a 0) ∧ (Tendsto (fun n => |c n / c (n + 1)|) atTop atTop → Pol c a ⊤) := by
  refine ⟨fun h x => ⟨fun h0 => absurd h0 not_lt_zero, fun h0 hk => ?_⟩, fun h => polinf fun x => ?_⟩
  · have hx : 0 < |x - a| := ENNReal.ofReal_pos.mp h0
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hc.and (h.eventually (gt_mem_nhds hx)))
    have m : ∀ n ≥ N, |c N * (x - a) ^ N| ≤ |c n * (x - a) ^ n| := fun n hn => by
      induction n, hn using Nat.le_induction with
      | base => exact le_rfl
      | succ n hn ih =>
        refine ih.trans ?_
        have p := (hN n hn).2
        have q := abs_pos.mpr (hN (n + 1) (Nat.le_succ_of_le hn)).1
        rw [abs_div, div_lt_iff₀ q] at p
        rw [abs_mul, abs_mul, abs_pow, abs_pow, pow_succ]
        have := mul_le_mul_of_nonneg_right p.le (pow_nonneg hx.le n)
        linarith
    have t := (pot hk).abs
    rw [abs_zero] at t
    have := ge_of_tendsto t ((eventually_ge_atTop N).mono m)
    exact absurd this (not_le.mpr (abs_pos.mpr (mul_ne_zero (hN N le_rfl).1 (pow_ne_zero _ (abs_pos.mp hx)))))
  · rcases eq_or_ne x a with rfl | hx
    · refine (k0_sum fun n => abs_nonneg _).mpr (summable_of_ne_finset_zero (s := {0}) fun n hn => ?_)
      rw [sub_self, zero_pow (by simpa using hn), mul_zero, abs_zero]
    have hx' : |x - a| ≠ 0 := abs_ne_zero.mpr (sub_ne_zero.mpr hx)
    refine (k0_sum fun n => abs_nonneg _).mpr (summable_of_ratio_test_tendsto_lt_one zero_lt_one ?_ (?_ :
      Tendsto (fun n => ‖|c (n + 1) * (x - a) ^ (n + 1)|‖ / ‖|c n * (x - a) ^ n|‖) atTop (𝓝 0)))
    · filter_upwards [hc] with n hn
      exact abs_ne_zero.mpr (mul_ne_zero hn (pow_ne_zero _ (sub_ne_zero.mpr hx)))
    · have := h.inv_tendsto_atTop.const_mul |x - a|
      rw [mul_zero] at this
      refine this.congr' ?_
      filter_upwards [hc, (tendsto_add_atTop_nat 1).eventually hc] with n h1 h2
      have h1' := abs_ne_zero.mpr h1
      have h2' := abs_ne_zero.mpr h2
      simp only [Pi.inv_apply, Real.norm_eq_abs, abs_mul, abs_pow, abs_div, abs_abs]
      field_simp
      ring

/-- Pomožno: zgled z limito 0 (koeficienti n!).
pomozno -/
theorem kv0 : Tendsto (fun n : ℕ => |(n ! : ℝ) / ((n + 1)! : ℝ)|) atTop (𝓝 0) := by
  refine tendsto_one_div_add_atTop_nhds_zero_nat.congr fun n => ?_
  rw [abs_of_pos (by positivity), Nat.factorial_succ]; push_cast; field_simp

/-- Pomožno: zgled z limito ∞ (koeficienti 1/n!).
pomozno -/
theorem kvi : Tendsto (fun n : ℕ => |1 / (n ! : ℝ) / (1 / ((n + 1)! : ℝ))|) atTop atTop := by
  refine (tendsto_atTop_add_const_right _ (1 : ℝ) tendsto_natCast_atTop_atTop).congr fun n => ?_
  rw [abs_of_pos (by positivity), Nat.factorial_succ]; push_cast; field_simp

/-- Polmer s kvocientom; limita sme biti pozitivno število, 0 ali ∞.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kvocient
besedilo: »kadar limita obstaja, s kvocientom $R = \lim\limits_{n\to\infty} \left|\dfrac{a_n}{a_{n+1}}\right|$.« -/
theorem kvocient (c : ℕ → ℝ) (a : ℝ) (hc : ∀ᶠ n in atTop, c n ≠ 0) :
    (∀ R : ℝ, 0 < R → Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R) → Pol c a (ENNReal.ofReal R)) ∧
    (Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 0) → Pol c a 0) ∧ (Tendsto (fun n => |c n / c (n + 1)|) atTop atTop → Pol c a ⊤) :=
  ⟨fun _ hR h => polk hc hR h, kvocient_rob c a hc⟩

example := (kvocient (fun _ => 1) 0 (Eventually.of_forall fun _ => one_ne_zero)).1 1 one_pos (by simp)
example := (kvocient (fun n => (n ! : ℝ)) 0 (Eventually.of_forall fun n => by positivity)).2.1 kv0
example := (kvocient (fun n => 1 / (n ! : ℝ)) 0 (Eventually.of_forall fun n => by positivity)).2.2 kvi

/-- pomozno -/
theorem vmes {t : ℝ} {R : ℝ≥0∞} (ht : 0 ≤ t) (h : ENNReal.ofReal t < R) : ∃ r, t < r ∧ ENNReal.ofReal r < R := by
  obtain ⟨q, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp h
  refine ⟨q, ?_, by rwa [ENNReal.ofReal_coe_nnreal]⟩
  rw [ENNReal.ofReal_lt_coe_iff ht] at h1; exact h1

/-- Pomožno: enoličnost polmera.
pomozno -/
theorem pol_en {c : ℕ → ℝ} {a : ℝ} {R R' : ℝ≥0∞} (h : Pol c a R) (h' : Pol c a R') : R = R' := by
  have key : ∀ {R R' : ℝ≥0∞}, Pol c a R → Pol c a R' → ¬ R < R' := by
    intro R R' h h' hl
    obtain ⟨q, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hl
    have e : ENNReal.ofReal |a + q - a| = q := by rw [add_sub_cancel_left, NNReal.abs_eq, ENNReal.ofReal_coe_nnreal]
    refine (h (a + q)).2 (by rw [e]; exact h1) ?_
    exact ⟨_, v0 ((k0_sum fun n => abs_nonneg _).mp ((h' (a + q)).1 (by rw [e]; exact h2))).of_abs.hasSum⟩
  exact le_antisymm (not_lt.mp (key h' h)) (not_lt.mp (key h h'))

/-- Pomožno: vsote za r < R.
pomozno -/
theorem ods {c : ℕ → ℝ} {a r : ℝ} {R : ℝ≥0∞} (h : Pol c a R) (hr : 0 ≤ r) (hR : ENNReal.ofReal r < R) :
    Summable (fun n => |c n| * r ^ n) ∧ Summable (fun n : ℕ => |((n : ℝ) + 1) * c (n + 1)| * r ^ n) := by
  have s : ∀ q, 0 ≤ q → ENNReal.ofReal q < R → Summable (fun n => |c n| * q ^ n) := fun q h0 h1 => by
    have := (k0_sum fun n => abs_nonneg _).mp ((h (a + q)).1 (by rwa [add_sub_cancel_left, abs_of_nonneg h0]))
    refine this.congr fun n => ?_
    rw [add_sub_cancel_left, abs_mul, abs_pow, abs_of_nonneg h0]
  refine ⟨s r hr hR, ?_⟩
  obtain ⟨q, h1, h2⟩ := vmes hr hR
  have q0 : 0 < q := hr.trans_lt h1
  obtain ⟨M, hM⟩ := (s q q0.le h2).tendsto_atTop_zero.bddAbove_range
  have hM' : ∀ n, |c n| * q ^ n ≤ M := fun n => hM ⟨n, rfl⟩
  have hq : ‖r / q‖ < 1 := by rw [Real.norm_of_nonneg (by positivity)]; exact (div_lt_one q0).mpr h1
  have s1 := ((summable_pow_mul_geometric_of_norm_lt_one 1 hq).add (summable_geometric_of_norm_lt_one hq)).mul_left (M / q)
  refine Summable.of_nonneg_of_le (fun n => by positivity) (fun n => ?_) s1
  have := mul_le_mul_of_nonneg_right (hM' (n + 1)) (show 0 ≤ ((n : ℝ) + 1) * (r / q) ^ n / q by positivity)
  rw [abs_mul, abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1)]
  calc _ = |c (n + 1)| * q ^ (n + 1) * (((n : ℝ) + 1) * (r / q) ^ n / q) := by rw [div_pow, pow_succ]; field_simp
    _ ≤ _ := this
    _ = _ := by rw [pow_one]; ring

/-- Pomožno: polmer odvajane vrste.
pomozno -/
theorem pol_odv {c : ℕ → ℝ} {a : ℝ} {R : ℝ≥0∞} (h : Pol c a R) : Pol (fun n => ((n : ℝ) + 1) * c (n + 1)) a R := by
  refine fun x => ⟨fun hx => ?_, fun hx hk => ?_⟩
  · refine (k0_sum fun n => abs_nonneg _).mpr ((ods h (abs_nonneg _) hx).2.congr fun n => ?_)
    rw [abs_mul _ ((x - a) ^ n), abs_pow]
  · obtain ⟨q, h1, h2⟩ := ENNReal.lt_iff_exists_nnreal_btwn.mp hx
    have e : |a + q - a| = q := by rw [add_sub_cancel_left, NNReal.abs_eq]
    have h2' : (q : ℝ) < |x - a| := by
      rw [← ENNReal.ofReal_coe_nnreal] at h2; exact (ENNReal.ofReal_lt_ofReal_iff_of_nonneg q.2).mp h2
    have hj := (jedro (x := a + q) hk (by rw [e]; exact h2')).2.2
    refine (h (a + q)).2 (by rw [e, ENNReal.ofReal_coe_nnreal]; exact h1) ?_
    have s := ((k0_sum fun n => abs_nonneg _).mp hj).mul_left (q : ℝ)
    refine ⟨_, v0 (Summable.hasSum ((summable_nat_add_iff 1).mp (Summable.of_norm_bounded s fun n => ?_)))⟩
    simp only [add_sub_cancel_left, Real.norm_eq_abs, abs_mul, abs_pow, NNReal.abs_eq]
    rw [abs_of_nonneg (by positivity : (0 : ℝ) ≤ n + 1), pow_succ]
    have : 0 ≤ |c (n + 1)| * ((q : ℝ) ^ n * q) := mul_nonneg (abs_nonneg _) (mul_nonneg (pow_nonneg q.2 n) q.2)
    have := mul_le_mul_of_nonneg_right (show (1 : ℝ) ≤ n + 1 by linarith [n.cast_nonneg (α := ℝ)]) this
    linarith

/-- Koeficienti členoma integrirane vrste. -/
noncomputable def ci (c : ℕ → ℝ) (n : ℕ) : ℝ := if n = 0 then 0 else c (n - 1) / n

/-- pomozno -/
theorem ci_s (c : ℕ → ℝ) : (fun n : ℕ => ((n : ℝ) + 1) * ci c (n + 1)) = c := by
  funext n; unfold ci; rw [ite_eq_right (Nat.succ_ne_zero n), Nat.add_sub_cancel]; push_cast; field_simp

/-- Pomožno: polmer integrirane vrste.
pomozno -/
theorem pol_int {c : ℕ → ℝ} {a : ℝ} {R : ℝ≥0∞} (h : Pol c a R) : Pol (ci c) a R := by
  obtain ⟨R', _, h'⟩ := ch (ci c) a
  have := pol_odv h'
  rw [ci_s] at this
  rwa [pol_en h this]

/-- Pomožno: odvod po členih.
pomozno -/
theorem odv {c : ℕ → ℝ} {a x : ℝ} {R : ℝ≥0∞} (h : Pol c a R) (hx : ENNReal.ofReal |x - a| < R) :
    HasDerivAt (fun y => ∑' n, c n * (y - a) ^ n) (∑' n : ℕ, ((n : ℝ) + 1) * c (n + 1) * (x - a) ^ n) x := by
  obtain ⟨r, h1, h2⟩ := vmes (abs_nonneg _) hx
  have r0 : 0 < r := (abs_nonneg _).trans_lt h1
  have s := ods h r0.le h2
  have hu : Summable (fun n : ℕ => |(n : ℝ) * c n| * r ^ (n - 1)) := by
    refine (summable_nat_add_iff 1).mp (s.2.congr fun n => ?_)
    push_cast; rfl
  have hd := hasDerivAt_tsum_of_isPreconnected (𝕜 := ℝ) (g := fun (n : ℕ) y => c n * (y - a) ^ n)
    (g' := fun (n : ℕ) y => (n : ℝ) * c n * (y - a) ^ (n - 1)) hu (Metric.isOpen_ball (x := a) (ε := r))
    (convex_ball a r).isPreconnected (fun n y _ => ?_) (fun n y hy => ?_) (Metric.mem_ball_self r0) ?_ (show x ∈ Metric.ball a r by
      rwa [Metric.mem_ball, Real.dist_eq])
  · have s2 : Summable fun n : ℕ => (n : ℝ) * c n * (x - a) ^ (n - 1) := Summable.of_norm_bounded hu fun n => by
      rw [norm_mul, norm_pow, Real.norm_eq_abs, Real.norm_eq_abs]
      gcongr
    refine hd.congr_deriv ?_
    rw [s2.tsum_eq_zero_add]
    simp
  · have := (((hasDerivAt_id y).sub_const a).fun_pow n).const_mul (c n)
    refine this.congr_deriv ?_
    simp only [id]; ring
  · rw [Metric.mem_ball, Real.dist_eq] at hy
    rw [norm_mul, norm_pow, Real.norm_eq_abs, Real.norm_eq_abs]
    gcongr
  · refine summable_of_ne_finset_zero (s := {0}) fun n hn => ?_
    rw [sub_self, zero_pow (by simpa using hn), mul_zero]

/-- Znotraj polmera: enakomerna konvergenca na [a − r, a + r] za r < R (R sme biti ∞), odvajanje in integriranje po členih, isti polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#clenoma
besedilo: »Na vsakem zaprtem intervalu $[a - r, a + r]$ z $r < R$ vrsta konvergira enakomerno. Zato jo smemo po členih odvajati in integrirati, nova vrsta pa ima isti polmer.« -/
theorem clenoma (c : ℕ → ℝ) (a : ℝ) (R : ℝ≥0∞) (h : Pol c a R) :
    (∀ r : ℝ, 0 ≤ r → ENNReal.ofReal r < R → TendstoUniformlyOn (fun n x => ∑ k ∈ Finset.range n, c k * (x - a) ^ k)
      (fun x => ∑' k, c k * (x - a) ^ k) atTop (Icc (a - r) (a + r))) ∧
    (∀ x : ℝ, ENNReal.ofReal |x - a| < R →
      HasDerivAt (fun y => ∑' n, c n * (y - a) ^ n) (∑' n : ℕ, ((n : ℝ) + 1) * c (n + 1) * (x - a) ^ n) x ∧
      ∫ t in a..x, ∑' n, c n * (t - a) ^ n = ∑' n : ℕ, c n / (n + 1) * (x - a) ^ (n + 1)) ∧
    Pol (fun n => ((n : ℝ) + 1) * c (n + 1)) a R ∧ Pol (ci c) a R := by
  refine ⟨fun r hr hR => ?_, fun x hx => ⟨odv h hx, ?_⟩, pol_odv h, pol_int h⟩
  · refine tendstoUniformlyOn_tsum_nat (ods h hr hR).1 fun n x hx => ?_
    rw [norm_mul, norm_pow, Real.norm_eq_abs, Real.norm_eq_abs]
    have : |x - a| ≤ r := abs_le.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩
    gcongr
  · have m : ∀ t ∈ uIcc a x, ENNReal.ofReal |t - a| < R := fun t ht =>
      (ENNReal.ofReal_le_ofReal (abs_sub_left_of_mem_uIcc ht)).trans_lt hx
    have hd : ∀ t ∈ uIcc a x, HasDerivAt (fun y => ∑' n, ci c n * (y - a) ^ n) (∑' n, c n * (t - a) ^ n) t := fun t ht => by
      have := odv (pol_int h) (m t ht)
      refine this.congr_deriv (tsum_congr fun n => ?_)
      rw [congrFun (ci_s c) n]
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      (ContinuousOn.intervalIntegrable fun t ht => (odv h (m t ht)).continuousAt.continuousWithinAt)]
    have s : Summable fun n => ci c n * (x - a) ^ n :=
      ((k0_sum fun n => abs_nonneg _).mp ((pol_int h x).1 hx)).of_abs
    have z : ∑' n, ci c n * (a - a) ^ n = 0 := by
      rw [tsum_eq_single 0 fun n hn => by rw [sub_self, zero_pow hn, mul_zero]]; simp [ci]
    rw [z, sub_zero, s.tsum_eq_zero_add]
    simp [ci]

/-- Pomožno: geometrijska vrsta ima polmer 1.
pomozno -/
theorem polg : Pol (fun _ => 1) 0 (ENNReal.ofReal 1) :=
  (kvocient (fun _ => 1) 0 (Eventually.of_forall fun _ => one_ne_zero)).1 1 one_pos (by simp)

/-- Pomožno: 1/2 < 1 v [0, ∞].
pomozno -/
theorem pol12 : ENNReal.ofReal (1 / 2) < ENNReal.ofReal 1 := (ENNReal.ofReal_lt_ofReal_iff one_pos).mpr (by norm_num)

example := (clenoma (fun _ => 1) 0 _ polg).1 (1 / 2) (by norm_num) pol12
example := (clenoma (fun _ => 1) 0 _ polg).2.1 (1 / 2) (by rw [sub_zero, abs_of_pos (by norm_num)]; exact pol12)

/-- Vsota je neskončnokrat odvedljiva, koeficienti so f⁽ⁿ⁾(a)/n!.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#odvodi-vsote
besedilo: »vsota $f(x) = \sum a_n (x-a)^{n}$ neskončnokrat odvedljiva in da je $f^{(n)}(a) = n!\,a_n$« -/
theorem odvodi_vsote (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ) (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) :
    (∀ n : ℕ, ContDiffOn ℝ n f (Metric.ball a r)) ∧ ∀ n, iteratedDeriv n f a = n ! * c n := ⟨fps hr h, enol hr h⟩

example := odvodi_vsote (fun x => 1 / (1 - x)) (fun _ => 1) 0 1 one_pos fun x hx => by
  simp only [sub_zero, one_mul] at hx ⊢; exact v0 ((geo x).1 hx)

/-- Maclaurinova vrsta in njene delne vsote.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#maclaurin
besedilo: »Pri $a = 0$ ji pravimo tudi Maclaurinova vrsta. Njena delna vsota $T_n$ je Taylorjev polinom.« -/
theorem maclaurin (f : ℝ → ℝ) (x : ℝ) (n : ℕ) : T f 0 n x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f 0 / k ! * x ^ k := by
  unfold T tc; simp only [sub_zero]


/-- Pomožno: Lagrangeov ostanek z ξ strogo med a in x.
pomozno -/
theorem lagrange_strogo (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) (hx : a ≠ x) (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ Set.uIoo a x, f x - T f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  have hc : ContDiffOn ℝ (n + 1) f (uIcc a x) := fun t ht => (h t ht).contDiffWithinAt
  obtain ⟨ξ, h1, h2⟩ := taylor_mean_remainder_lagrange_iteratedDeriv hx hc
  refine ⟨ξ, h1, ?_⟩
  have hu : UniqueDiffOn ℝ (uIcc a x) := uniqueDiffOn_uIcc hx
  have e : taylorWithinEval f n (uIcc a x) a x = T f a n x := by
    rw [taylor_within_apply]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ (n : WithTop ℕ∞) + 1 := by exact_mod_cast (Finset.mem_range.mp hk).le
    rw [iteratedDerivWithin_eq_iteratedDeriv hu ((h a left_mem_uIcc).of_le hk') left_mem_uIcc]
    unfold tc; rw [smul_eq_mul]; ring
  rw [e] at h2
  linear_combination h2

/-- Pomožno: Lagrangeov ostanek za vse x; pri a ≠ x je ξ strogo vmes.
pomozno -/
theorem lagS {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ Set.uIoo a x) ∧ f x - T f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  rcases eq_or_ne a x with rfl | hx
  · obtain ⟨ξ, h1, h2⟩ := lagr h
    exact ⟨ξ, h1, fun k => absurd rfl k, by rw [h2]; ring⟩
  · obtain ⟨ξ, h1, h2⟩ := lagrange_strogo f a x n hx h
    exact ⟨ξ, uIoo_subset_uIcc_self h1, fun _ => h1, h2⟩

/-- pomozno -/
theorem lagR {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ uIcc a x, f x - T f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  obtain ⟨ξ, h1, h2⟩ := lagr h
  exact ⟨ξ, h1, by rw [h2]; ring⟩

/-- Lagrangeov ostanek; ξ je strogo med a in x (pri a = x je ξ = a).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#lagrange
besedilo: »$$f(x) - T_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x-a)^{n+1}$$« -/
theorem lagrange (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ Set.uIoo a x) ∧ f x - T f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := lagS h

example := lagrange exp 0 1 0 fun _ _ => Real.contDiff_exp.contDiffAt

/-- Enakost natanko tam, kjer gre ostanek proti 0.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#enakost-ostanek
besedilo: »Funkcija je enaka vsoti svoje Taylorjeve vrste natanko tam, kjer gre ostanek proti $0$.« -/
theorem enakost_ostanek (f : ℝ → ℝ) (a x : ℝ) : V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) (f x) ↔ Tendsto (fun n => f x - T f a n x) atTop (𝓝 0) := vr

/-- Vrsta za ln(1 + x), R = 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#vrsta-ln
besedilo: »| $\ln(1+x)$ | $\sum_{n\ge1} (-1)^{n+1}\frac{x^{n}}{n}$ | $1$ |« -/
theorem vrsta_ln : (∀ x : ℝ, -1 < x → x ≤ 1 → V1 (fun n => (-1) ^ (n + 1) * (x ^ n / n)) (log (1 + x))) ∧ Pol (fun n => (-1) ^ (n + 1) / (n : ℝ)) 0 (ENNReal.ofReal 1) :=
  ⟨fun _ => lnv, lpol⟩

example := vrsta_ln.1 0 (by norm_num) (by norm_num)

/-- Binomska vrsta, R = 1 za α ∉ ℕ₀.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#vrsta-binomska
besedilo: »| $(1+x)^{\alpha}$ | $\sum \binom{\alpha}{n} x^{n}$ | $1$ (če $\alpha \notin \mathbb{N}_0$) |« -/
theorem vrsta_binomska (α : ℝ) : (∀ x : ℝ, |x| < 1 → HasSum (fun n => bin α n * x ^ n) ((1 + x) ^ α)) ∧ ((∀ n : ℕ, α ≠ n) → Pol (bin α) 0 (ENNReal.ofReal 1)) :=
  ⟨fun _ => binv, bpol⟩

example := (vrsta_binomska 0).1 0 (by norm_num)
example := (vrsta_binomska (-1)).2 fun n h => by have := (Nat.cast_nonneg n : (0 : ℝ) ≤ n); linarith

/-- pomozno -/
theorem kv (z : ℂ) : HasSum (fun n : ℕ => z ^ n / (n ! : ℂ)) (Complex.exp z) ∧ HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n + 1) / ((2 * n + 1)! : ℂ)) (Complex.sin z) ∧
    HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n) / ((2 * n)! : ℂ)) (Complex.cos z) :=
  ⟨by rw [Complex.exp_eq_exp_ℂ]; exact NormedSpace.expSeries_div_hasSum_exp z, Complex.hasSum_sin z, Complex.hasSum_cos z⟩

/-- Kompleksne funkcije z istimi vrstami; Eulerjeva formula za kompleksni z.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kompleksne
besedilo: »Ker vrste za $e^{x}$, $\sin x$ in $\cos x$ konvergirajo v vsem $\mathbb{C}$, z njimi definiramo $e^{z}$, $\sin z$ in $\cos z$ za vsak kompleksni $z$. Ko v vrsto za $e^{z}$ vstavimo $iz$ in ločimo sode in lihe člene, dobimo Eulerjevo formulo $e^{iz} = \cos z + i\sin z$« -/
theorem kompleksne (z : ℂ) : HasSum (fun n : ℕ => z ^ n / (n ! : ℂ)) (Complex.exp z) ∧ HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n + 1) / ((2 * n + 1)! : ℂ)) (Complex.sin z) ∧
    HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n) / ((2 * n)! : ℂ)) (Complex.cos z) ∧ Complex.exp (Complex.I * z) = Complex.cos z + Complex.I * Complex.sin z :=
  ⟨(kv z).1, (kv z).2.1, (kv z).2.2, by rw [mul_comm, Complex.exp_mul_I]; ring⟩

/-! ## Primeri -/

/-- Formula primera 1 (limita sme biti pozitivno število, 0 ali ∞).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#formula-1
besedilo: »$R = \lim\limits_{n\to\infty}\left|\dfrac{a_n}{a_{n+1}}\right|$« -/
theorem formula_1 (c : ℕ → ℝ) (a : ℝ) (hc : ∀ᶠ n in atTop, c n ≠ 0) :
    (∀ R : ℝ, 0 < R → Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R) → Pol c a (ENNReal.ofReal R)) ∧
    (Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 0) → Pol c a 0) ∧ (Tendsto (fun n => |c n / c (n + 1)|) atTop atTop → Pol c a ⊤) := kvocient c a hc

example := (formula_1 (fun _ => 1) 0 (Eventually.of_forall fun _ => one_ne_zero)).1 1 one_pos (by simp)
example := (formula_1 (fun n => (n ! : ℝ)) 0 (Eventually.of_forall fun n => by positivity)).2.1 kv0
example := (formula_1 (fun n => 1 / (n ! : ℝ)) 0 (Eventually.of_forall fun n => by positivity)).2.2 kvi

/-- Primer 1, polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-1-1
besedilo: »Kvocient: $\dfrac{a_n}{a_{n+1}} = \dfrac{(n+1)\,3^{n+1}}{n\,3^{n}} = 3\cdot\dfrac{n+1}{n} \to 3$, torej $R = 3$.« -/
theorem primer_1_1 : (∀ n : ℕ, 1 ≤ n → 1 / ((n : ℝ) * 3 ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1))) = ((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1) / (n * 3 ^ n) ∧
      ((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1) / (n * 3 ^ n) = 3 * (((n : ℝ) + 1) / n)) ∧ Tendsto (fun n : ℕ => 3 * (((n : ℝ) + 1) / n)) atTop (𝓝 3) ∧
    Pol (fun n => 1 / ((n : ℝ) * 3 ^ n)) 0 (ENNReal.ofReal 3) := by
  refine ⟨fun n hn => ?_, by simpa using limq.const_mul 3, qp (by norm_num) 0⟩
  have e := qk (q := 3) (by norm_num) n hn
  have e2 : 1 / ((n : ℝ) * 3 ^ n) / (1 / (((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1))) = ((n + 1 : ℕ) : ℝ) * 3 ^ (n + 1) / (n * 3 ^ n) := by
    rw [div_div_eq_mul_div, div_one, one_div_mul_eq_div]
  exact ⟨e2, e2.symm.trans e⟩

example := primer_1_1.1 1 le_rfl

/-- Primer 1, notranjost in zunanjost.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-1-2
besedilo: »Za $|x| < 3$ vrsta konvergira absolutno, za $|x| > 3$ divergira.« -/
theorem primer_1_2 (x : ℝ) : (|x| < 3 → K0 fun n => |1 / ((n : ℝ) * 3 ^ n) * x ^ n|) ∧ (3 < |x| → ¬ K0 fun n => 1 / ((n : ℝ) * 3 ^ n) * x ^ n) := by
  have h := qp (q := 3) (by norm_num) 0 x
  simp only [sub_zero] at h
  exact ⟨fun h1 => h.1 ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mpr h1), fun h1 => h.2 ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num)).mpr h1)⟩

example := (primer_1_2 0).1 (by norm_num)
example := (primer_1_2 4).2 (by norm_num)

/-- Primer 1, desno krajišče.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-1-3
besedilo: »Pri $x = 3$ dobimo $\sum \frac{1}{n}$, harmonično vrsto, ki divergira.« -/
theorem primer_1_3 : (∀ n : ℕ, 1 / ((n : ℝ) * 3 ^ n) * 3 ^ n = 1 / n) ∧ ¬ K0 fun n => 1 / (n : ℝ) := (qm (q := 3) (by norm_num)).2.imp id And.right

/-- Primer 1, levo krajišče: pogojna konvergenca.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-1-4
besedilo: »Pri $x = -3$ dobimo $\sum \frac{(-1)^{n}}{n}$, ki po Leibnizovem kriteriju konvergira (pogojno).« -/
theorem primer_1_4 : (∀ n : ℕ, 1 / ((n : ℝ) * 3 ^ n) * (-3) ^ n = (-1) ^ n / n) ∧ (K0 fun n => (-1 : ℝ) ^ n / n) ∧ ¬ K0 fun n : ℕ => |(-1 : ℝ) ^ n / n| := by
  obtain ⟨a, -, c, d⟩ := qm (q := 3) (by norm_num)
  refine ⟨a, c, ?_⟩
  simpa [abs_div, abs_pow] using d

/-- Primer 1, odgovor.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-1-5
besedilo: »Odgovor: $R = 3$, vrsta konvergira natanko na $[-3, 3)$.« -/
theorem primer_1_5 : Pol (fun n => 1 / ((n : ℝ) * 3 ^ n)) 0 (ENNReal.ofReal 3) ∧ ∀ x : ℝ, (K0 fun n => 1 / ((n : ℝ) * 3 ^ n) * x ^ n) ↔ x ∈ Ico (-3 : ℝ) 3 :=
  ⟨qp (by norm_num) 0, qi (by norm_num)⟩

/-- Formula primera 2.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#formula-2
besedilo: »$\dfrac{1}{1-q} = \sum\limits_{n=0}^{\infty} q^{n}$ za $|q|<1$« -/
theorem formula_2 (q : ℝ) (h : |q| < 1) : HasSum (fun n : ℕ => q ^ n) (1 / (1 - q)) := (geo q).1 h

example := formula_2 0 (by norm_num)

/-- Primer 2, vrsta za 1/(1 + x²).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-2-1
besedilo: »Vstavimo $q = -x^{2}$: $f(x) = \sum_{n=0}^{\infty} (-1)^{n} x^{2n} = 1 - x^{2} + x^{4} - \dots$« -/
theorem primer_2_1 (x : ℝ) (h : |x| < 1) : 1 / (1 + x ^ 2) = 1 / (1 - -x ^ 2) ∧ HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) (1 / (1 + x ^ 2)) ∧
    ∑ n ∈ Finset.range 3, (-1) ^ n * x ^ (2 * n) = 1 - x ^ 2 + x ^ 4 := by
  refine ⟨by rw [sub_neg_eq_add], (at1 x).1 h, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring

example := primer_2_1 0 (by norm_num)

/-- Primer 2, polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-2-2
besedilo: »Pogoj $|q| < 1$ pomeni $x^{2} < 1$, torej $R = 1$.« -/
theorem primer_2_2 (x : ℝ) : (|-x ^ 2| < 1 ↔ x ^ 2 < 1) ∧ (x ^ 2 < 1 ↔ |x| < 1) ∧ ((K0 fun n => (-1) ^ n * x ^ (2 * n)) ↔ |x| < 1) :=
  ⟨by rw [abs_neg, abs_of_nonneg (sq_nonneg x)], sq_lt_one_iff_abs_lt_one x, (at1 x).2⟩

/-- Primer 2, vrsta za arctan (členi so integrali členov vrste za 1/(1 + t²)).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-2-3
besedilo: »Integriramo po členih od $0$ do $x$: $\arctan x = \sum_{n=0}^{\infty} (-1)^{n}\dfrac{x^{2n+1}}{2n+1}$, prav tako z $R = 1$.« -/
theorem primer_2_3 (x : ℝ) : (∀ n : ℕ, ∫ t in (0 : ℝ)..x, (-1) ^ n * t ^ (2 * n) = (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) ∧
    (∫ t in (0 : ℝ)..x, 1 / (1 + t ^ 2)) = arctan x ∧
    (|x| < 1 → HasSum (fun n : ℕ => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (arctan x)) ∧
    (1 < |x| → ¬ K0 fun n => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) := by
  refine ⟨fun n => ?_, ?_, (at2 x).1, (at2 x).2⟩
  · rw [intervalIntegral.integral_const_mul, integral_pow]; simp
  · simp

example := (primer_2_3 0).2.2.1 (by norm_num)
example := (primer_2_3 2).2.2.2 (by norm_num)

/-- Primer 2, ničli imenovalca v ℂ.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-2-4
besedilo: »$1 + z^{2} = 0$ pri $z = \pm i$. Tam ima $f$ pol, ki je od središča oddaljen za $1$« -/
theorem primer_2_4 : (∀ z : ℂ, 1 + z ^ 2 = 0 ↔ z = Complex.I ∨ z = -Complex.I) ∧ ‖Complex.I - 0‖ = 1 ∧ ‖-Complex.I - 0‖ = 1 ∧
    Tendsto (fun z : ℂ => ‖1 / (1 + z ^ 2)‖) (𝓝[≠] Complex.I) atTop ∧ Tendsto (fun z : ℂ => ‖1 / (1 + z ^ 2)‖) (𝓝[≠] (-Complex.I)) atTop := by
  have k : ∀ z : ℂ, 1 + z ^ 2 = 0 ↔ z = Complex.I ∨ z = -Complex.I := fun z => by
    rw [show 1 + z ^ 2 = (z - Complex.I) * (z + Complex.I) by linear_combination Complex.I_sq, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  have ne : Complex.I ≠ -Complex.I := fun h => by
    have := congrArg Complex.im h
    norm_num at this
  have p : ∀ w v : ℂ, w ≠ v → (∀ z : ℂ, 1 + z ^ 2 = 0 ↔ z = w ∨ z = v) → Tendsto (fun z : ℂ => ‖1 / (1 + z ^ 2)‖) (𝓝[≠] w) atTop := fun w v hw h => by
    simp only [one_div, norm_inv]
    refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩)
    · have : Continuous fun z : ℂ => ‖1 + z ^ 2‖ := by fun_prop
      have := this.tendsto w
      rw [(h w).mpr (Or.inl rfl), norm_zero] at this
      exact this.mono_left inf_le_left
    · have : ∀ᶠ z in 𝓝[≠] w, z ≠ v := mem_nhdsWithin_of_mem_nhds (isOpen_ne.mem_nhds hw)
      filter_upwards [this, self_mem_nhdsWithin] with z h1 h2
      exact norm_pos_iff.mpr fun h3 => ((h z).mp h3).elim h2 h1
  exact ⟨k, by simp, by simp, p _ _ ne k, p _ _ ne.symm fun z => by rw [k, or_comm]⟩

/-- Primer 2, odgovor.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-2-5
besedilo: »Odgovor: $f(x) = \sum (-1)^{n} x^{2n}$ in $\arctan x = \sum (-1)^{n}\frac{x^{2n+1}}{2n+1}$, obe z $R = 1$« -/
theorem primer_2_5 (x : ℝ) : (|x| < 1 → HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) (1 / (1 + x ^ 2)) ∧
      HasSum (fun n : ℕ => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (arctan x)) ∧
    (1 < |x| → (¬ K0 fun n => (-1) ^ n * x ^ (2 * n)) ∧ ¬ K0 fun n => (-1) ^ n * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) :=
  ⟨fun h => ⟨(at1 x).1 h, (at2 x).1 h⟩, fun h => ⟨fun k => absurd ((at1 x).2.mp k) (not_lt.mpr h.le), (at2 x).2 h⟩⟩

example := (primer_2_5 0).1 (by norm_num)
example := (primer_2_5 2).2 (by norm_num)

/-- Formula primera 3 in ocena napake alternirajoče vrste.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#formula-3
besedilo: »$e^{-x} = 1 - x + \dfrac{x^{2}}{2} - \dfrac{x^{3}}{6} + \dots$; pri alternirajoči vrsti s padajočimi členi je napaka manjša od prvega izpuščenega člena.« -/
theorem formula_3 : (∀ x : ℝ, V0 (fun n => (-1) ^ n * (x ^ n / n !)) (exp (-x)) ∧ ∑ k ∈ Finset.range 4, (-1) ^ k * (x ^ k / k !) = 1 - x + x ^ 2 / 2 - x ^ 3 / 6) ∧
    ∀ (b : ℕ → ℝ) (S : ℝ), StrictAnti b → Tendsto b atTop (𝓝 0) → V0 (fun n => (-1) ^ n * b n) S → ∀ n, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| < b n := by
  refine ⟨fun x => ⟨emx x, ?_⟩, fun b S hb h0 h n => leibs hb h0 h n⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num [Nat.factorial]; ring

example := formula_3.2 (fun n => (1 / 2 : ℝ) ^ n) (1 / (1 - -(1 / 2))) (strictAnti_nat_of_succ_lt fun n => by rw [pow_succ]; linarith [pow_pos (one_half_pos (α := ℝ)) n])
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  (v0 (((geo (-(1 / 2))).1 (by norm_num [abs_of_pos])).congr_fun (fun n => by rw [neg_pow (1 / 2 : ℝ)])))

/-- Primer 3, eksponent.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-1
besedilo: »Eksponent: $x = kt = 0{,}2 \cdot 0{,}5 = 0{,}1$« -/
theorem primer_3_1 : (0.2 : ℝ) * 0.5 = 0.1 := by norm_num

/-- Primer 3, stopnja 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-2
besedilo: »Stopnja $1$: $c_1 = 80 \cdot (1 - 0{,}1) = 72$ mg/L.« -/
theorem primer_3_2 : 80 * ∑ k ∈ Finset.range 2, (-1 : ℝ) ^ k * (0.1 ^ k / k !) = 80 * (1 - 0.1) ∧ (80 * (1 - 0.1) : ℝ) = 72 := by
  norm_num [Finset.sum_range_succ]

/-- Primer 3, stopnja 2.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-3
besedilo: »Stopnja $2$: $c_2 = 80 \cdot (1 - 0{,}1 + 0{,}005) = 72{,}4$ mg/L.« -/
theorem primer_3_3 : 80 * ∑ k ∈ Finset.range 3, (-1 : ℝ) ^ k * (0.1 ^ k / k !) = 80 * (1 - 0.1 + 0.005) ∧ (80 * (1 - 0.1 + 0.005) : ℝ) = 72.4 := by
  norm_num [Finset.sum_range_succ]

/-- Primer 3, napaka stopnje 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-4
besedilo: »Napaka pri stopnji $1$ je manjša od $80 \cdot 0{,}005 = 0{,}4$ mg/L. Ta meja je nad $0{,}1$, zato stopnja $1$ ne zadošča zagotovo.« -/
theorem primer_3_4 : |80 * exp (-0.1) - 72| < 80 * 0.005 ∧ (80 * 0.005 : ℝ) = 0.4 ∧ (0.1 : ℝ) < 0.4 := by
  have h := e01
  rw [abs_lt] at h ⊢
  refine ⟨⟨by linarith, by linarith⟩, by norm_num, by norm_num⟩

/-- Primer 3, napaka stopnje 2.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-5
besedilo: »Napaka pri stopnji $2$ je manjša od $80 \cdot \frac{0{,}001}{6} \approx 0{,}0133$ mg/L, kar je pod $0{,}1$.« -/
theorem primer_3_5 : |80 * exp (-0.1) - 72.4| < 80 * (0.001 / 6) ∧ |80 * (0.001 / 6) - (0.0133 : ℝ)| < 0.00005 ∧ (80 * (0.001 / 6) : ℝ) < 0.1 := by
  have h := e01
  rw [abs_lt] at h ⊢
  refine ⟨⟨by linarith, by linarith⟩, by norm_num [abs_lt], by norm_num⟩

/-- Primer 3, odgovor (stopnja 1 meje 0,1 dejansko ne doseže).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-3-6
besedilo: »Odgovor: ocena je $72$ oziroma $72{,}4\,\mathrm{mg/L}$; zadostuje polinom stopnje $2$ (točna vrednost je $72{,}387\,\mathrm{mg/L}$).« -/
theorem primer_3_6 : (80 * (1 - 0.1) : ℝ) = 72 ∧ (80 * (1 - 0.1 + 0.005) : ℝ) = 72.4 ∧ |80 * exp (-0.1) - 72.4| < 0.1 ∧ 0.1 < |80 * exp (-0.1) - 72| ∧
    |80 * exp (-0.1) - 72.387| < 0.0005 := by
  have h := e01
  rw [abs_lt] at h
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith, lt_of_lt_of_le ?_ (le_abs_self _), by rw [abs_lt]; constructor <;> linarith⟩
  linarith

/-- pomozno -/
theorem s4 {x : ℝ} (h0 : 0 < x) (h1 : x ≤ 1) : |sin x - (x - x ^ 3 / 6)| < x ^ 5 / 120 := by
  have := sio h0 h1 2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at this
  norm_num [Nat.factorial] at this
  rwa [← sub_eq_add_neg] at this

/-- Formula primera 4 (0 < u ≤ 1).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#formula-4
besedilo: »$\sin\varphi \approx \varphi - \dfrac{\varphi^{3}}{6}$, napaka manjša od $\dfrac{\varphi^{5}}{120}$« -/
theorem formula_4 (u : ℝ) (h0 : 0 < u) (h1 : u ≤ 1) : |sin u - (u - u ^ 3 / 6)| < u ^ 5 / 120 := s4 h0 h1

example := formula_4 1 one_pos le_rfl

/-- Primer 4, kub.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-4-1
besedilo: »$\varphi^{3} = 0{,}027$, zato $\frac{\varphi^{3}}{6} = 0{,}0045$.« -/
theorem primer_4_1 : (0.3 : ℝ) ^ 3 = 0.027 ∧ (0.3 : ℝ) ^ 3 / 6 = 0.0045 := by norm_num

/-- Primer 4, sinus.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-4-2
besedilo: »$\sin 0{,}3 \approx 0{,}3 - 0{,}0045 = 0{,}2955$.« -/
theorem primer_4_2 : |sin 0.3 - (0.3 - 0.0045)| < 0.3 ^ 5 / 120 ∧ (0.3 - 0.0045 : ℝ) = 0.2955 := by
  have := s4 (x := 0.3) (by norm_num) (by norm_num)
  rw [show (0.3 : ℝ) - 0.3 ^ 3 / 6 = 0.3 - 0.0045 by norm_num] at this
  exact ⟨this, by norm_num⟩

/-- Primer 4, višina in napaka.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#primer-4-3
besedilo: »$h \approx 0{,}6 \cdot 0{,}2955 \approx 0{,}1773\,\mathrm{m}$, torej približno $17{,}7\,\mathrm{cm}$. Napaka je manjša od $0{,}6 \cdot \frac{0{,}3^{5}}{120} \approx 0{,}000012\,\mathrm{m}$, kar je manj kot dve stotinki milimetra.« -/
theorem primer_4_3 : (0.6 * 0.2955 : ℝ) = 0.1773 ∧ |0.1773 * 100 - (17.7 : ℝ)| < 0.05 ∧ |0.6 * sin 0.3 - 0.6 * 0.2955| < 0.6 * (0.3 ^ 5 / 120) ∧
    |0.6 * (0.3 ^ 5 / 120) - (0.000012 : ℝ)| < 0.0000005 ∧ (0.6 * (0.3 ^ 5 / 120) * 1000 : ℝ) < 0.02 := by
  have := primer_4_2.1
  rw [primer_4_2.2] at this
  refine ⟨by norm_num, by norm_num [abs_lt], ?_, by norm_num [abs_lt], by norm_num⟩
  rw [← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 0.6)]
  exact mul_lt_mul_of_pos_left this (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- pomozno -/
theorem g2 (x : ℝ) : (K0 fun n => (2 : ℝ) ^ n * x ^ n) ↔ |x| < 1 / 2 := by
  simp only [← mul_pow]
  rw [(geo _).2, abs_mul, abs_two]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem e2x (x : ℝ) : HasSum (fun n : ℕ => (2 : ℝ) ^ n / n ! * x ^ n) (exp (2 * x)) := (vexp (2 * x)).congr_fun fun n => by rw [mul_pow]; ring

/-- pomozno -/
theorem d2x (n : ℕ) : iteratedDeriv n (fun x => exp (2 * x)) 0 = 2 ^ n := by
  rw [enol0 one_pos (fun x _ => e2x x) n]; field_simp

/-- Pozabljen n!.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#napaka-fakulteta
besedilo: »Koeficient Taylorjeve vrste je $\frac{f^{(n)}(a)}{n!}$, ne $f^{(n)}(a)$. Kdor za $e^{2x}$ zapiše $\sum 2^{n}x^{n}$, dobi vrsto s polmerom $\frac12$ namesto $\infty$.« -/
theorem napaka_fakulteta : (∀ (f : ℝ → ℝ) (a : ℝ) (n : ℕ), tc f a n = iteratedDeriv n f a / n !) ∧ (∀ n : ℕ, iteratedDeriv n (fun x => exp (2 * x)) 0 = 2 ^ n) ∧
    (∀ x : ℝ, (K0 fun n => (2 : ℝ) ^ n * x ^ n) ↔ |x| < 1 / 2) ∧ ∀ x : ℝ, HasSum (fun n : ℕ => (2 : ℝ) ^ n / n ! * x ^ n) (exp (2 * x)) :=
  ⟨fun _ _ _ => rfl, d2x, g2, e2x⟩

/-- Krajišči v Primeru 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#napaka-krajisci
besedilo: »V Primeru 1 je eno krajišče v intervalu, drugo ne.« -/
theorem napaka_krajisci : (K0 fun n => 1 / ((n : ℝ) * 3 ^ n) * (-3) ^ n) ∧ ¬ K0 fun n => 1 / ((n : ℝ) * 3 ^ n) * 3 ^ n :=
  ⟨(qi (by norm_num) _).mpr (by norm_num), fun h => by have := (qi (by norm_num) _).mp h; norm_num at this⟩

/-- pomozno -/
theorem ple : (∀ x : ℝ, x ≠ 0 → pl x = exp (-1 / x ^ 2)) ∧ pl 0 = 0 ∧ (∀ n : ℕ, ContDiff ℝ n pl) ∧ (∀ n : ℕ, iteratedDeriv n pl 0 = 0) ∧
    (∀ x : ℝ, V0 (fun n => iteratedDeriv n pl 0 / n ! * x ^ n) 0) ∧ ∀ x : ℝ, x ≠ 0 → 0 < pl x :=
  ⟨fun x hx => by unfold pl; rw [ite_eq_right hx], by simp [pl], plg', plz, vpl, fun _ => plpos⟩

/-- Gladka funkcija ni nujno enaka svoji vrsti.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#napaka-gladka
besedilo: »**Vsaka gladka funkcija je enaka svoji Taylorjevi vrsti.** Ni res. Za $f(x) = e^{-1/x^{2}}$, $f(0) = 0$, so vsi odvodi v $0$ enaki $0$, zato je Taylorjeva vrsta ničelna, funkcija pa ni. Enakost dokažeš šele, ko pokažeš, da gre ostanek proti $0$.« -/
theorem napaka_gladka : ((∀ x : ℝ, x ≠ 0 → pl x = exp (-1 / x ^ 2)) ∧ pl 0 = 0 ∧ (∀ n : ℕ, ContDiff ℝ n pl) ∧ (∀ n : ℕ, iteratedDeriv n pl 0 = 0) ∧
      (∀ x : ℝ, V0 (fun n => iteratedDeriv n pl 0 / n ! * x ^ n) 0) ∧ ∀ x : ℝ, x ≠ 0 → 0 < pl x) ∧
    ∀ (f : ℝ → ℝ) (a x : ℝ), V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) (f x) ↔ Tendsto (fun n => f x - T f a n x) atTop (𝓝 0) := ⟨ple, fun _ _ _ => vr⟩

example := napaka_gladka.1.1 1 one_ne_zero
example := napaka_gladka.1.2.2.2.2.2 1 one_ne_zero

/-- 1/(1 + x²) je gladka na ℝ, a R = 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#napaka-realni-graf
besedilo: »Funkcija $\frac{1}{1+x^{2}}$ je na $\mathbb{R}$ brez težav, a $R = 1$« -/
theorem napaka_realni_graf : (∀ n : ℕ, ContDiff ℝ n fun x : ℝ => 1 / (1 + x ^ 2)) ∧ ∀ x : ℝ, (K0 fun n => (-1) ^ n * x ^ (2 * n)) ↔ |x| < 1 := by
  refine ⟨fun n => ?_, fun x => (at1 x).2⟩
  exact contDiff_const.div (by fun_prop) fun x => by positivity

/-- Linearni približek daleč od središča.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#napaka-dalec
besedilo: »Pri $kt = 2$ bi dal negativno koncentracijo $-c_0$« -/
theorem napaka_dalec (c₀ k t : ℝ) (hc : 0 < c₀) (h : k * t = 2) : c₀ * (1 - k * t) = -c₀ ∧ -c₀ < 0 ∧ 0 < c₀ * exp (-(k * t)) :=
  ⟨by rw [h]; ring, by linarith, by positivity⟩

example := napaka_dalec 1 2 1 one_pos (by norm_num)

/-- Povzetek: polmer.
izpolnljivo: ročno – pogoja sta primerjavi |x − a| z R, ki obstaja za vsako vrsto (npr. cₙ = 1, R = 1)
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-1
besedilo: »Potenčna vrsta $\sum a_n (x-a)^{n}$ konvergira absolutno za $|x - a| < R$ in divergira za $|x - a| > R$; krajišča preverimo posebej. V $\mathbb{C}$ je območje konvergence krog.« -/
theorem povzetek_1 : (∀ (c : ℕ → ℝ) (a : ℝ), ∃ R : ℝ≥0∞, ∀ x : ℝ, (ENNReal.ofReal |x - a| < R → K0 fun n => |c n * (x - a) ^ n|) ∧
      (R < ENNReal.ofReal |x - a| → ¬ K0 fun n => c n * (x - a) ^ n)) ∧
    ∀ (c : ℕ → ℂ) (a : ℂ), ∃ R : ℝ≥0∞, ∀ z : ℂ, (ENNReal.ofReal ‖z - a‖ < R → Summable fun n => ‖c n * (z - a) ^ n‖) ∧
      (R < ENNReal.ofReal ‖z - a‖ → ¬ KC fun n => c n * (z - a) ^ n) := ⟨premica.2.2, polc⟩

/-- Povzetek: formuli za polmer (limita kvocientov sme biti pozitivno število, 0 ali ∞).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-2
besedilo: »$\frac{1}{R} = \limsup \sqrt[n]{|a_n|}$ ali $R = \lim |a_n / a_{n+1}|$, če limita obstaja.« -/
theorem povzetek_2 (c : ℕ → ℝ) (a : ℝ) : (∃ R : ℝ≥0∞, 1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧ Pol c a R) ∧
    ((∀ᶠ n in atTop, c n ≠ 0) → (∀ R : ℝ, 0 < R → Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 R) → Pol c a (ENNReal.ofReal R)) ∧
    (Tendsto (fun n => |c n / c (n + 1)|) atTop (𝓝 0) → Pol c a 0) ∧ (Tendsto (fun n => |c n / c (n + 1)|) atTop atTop → Pol c a ⊤)) :=
  ⟨ch c a, kvocient c a⟩

example := ((povzetek_2 (fun _ => 1) 0).2 (Eventually.of_forall fun _ => one_ne_zero)).1 1 one_pos (by simp)
example := ((povzetek_2 (fun n => (n ! : ℝ)) 0).2 (Eventually.of_forall fun n => by positivity)).2.1 kv0
example := ((povzetek_2 (fun n => 1 / (n ! : ℝ)) 0).2 (Eventually.of_forall fun n => by positivity)).2.2 kvi

/-- Povzetek: odvajanje in integriranje po členih ohrani polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-clenoma
besedilo: »Znotraj polmera smemo vrsto odvajati in integrirati po členih; polmer se ne spremeni.« -/
theorem povzetek_clenoma (c : ℕ → ℝ) (a : ℝ) (R : ℝ≥0∞) (h : Pol c a R) : (∀ x : ℝ, ENNReal.ofReal |x - a| < R →
      HasDerivAt (fun y => ∑' n, c n * (y - a) ^ n) (∑' n : ℕ, ((n : ℝ) + 1) * c (n + 1) * (x - a) ^ n) x ∧
      ∫ t in a..x, ∑' n, c n * (t - a) ^ n = ∑' n : ℕ, c n / (n + 1) * (x - a) ^ (n + 1)) ∧
    Pol (fun n => ((n : ℝ) + 1) * c (n + 1)) a R ∧ Pol (ci c) a R := (clenoma c a R h).2

example := (povzetek_clenoma (fun _ => 1) 0 _ polg).1 (1 / 2) (by rw [sub_zero, abs_of_pos (by norm_num)]; exact pol12)

/-- Povzetek: Taylorjeva vrsta; ξ je strogo med a in x (pri a = x je ξ = a).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-3
besedilo: »Taylorjeva vrsta: $a_n = \frac{f^{(n)}(a)}{n!}$; napaka $T_n$ je Lagrangeov ostanek.« -/
theorem povzetek_3 : (∀ (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ), 0 < r → (∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) → ∀ n, c n = iteratedDeriv n f a / n !) ∧
    ∀ (f : ℝ → ℝ) (a x : ℝ) (n : ℕ), (∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) →
      ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ Set.uIoo a x) ∧ f x - T f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  refine ⟨fun f c a r hr h n => ?_, fun _ _ _ _ => lagS⟩
  rw [enol hr h n]; field_simp

example := povzetek_3.1 (fun x => 1 / (1 - x)) (fun _ => 1) 0 1 one_pos fun x hx => by
  simp only [sub_zero, one_mul] at hx ⊢; exact v0 ((geo x).1 hx)
example := povzetek_3.2 exp 0 1 0 fun _ _ => Real.contDiff_exp.contDiffAt

/-- Povzetek: polmeri (pri (1 + x)^α s pogojem α ∉ ℕ₀ iz tabele).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-4
besedilo: »$e^{x}$, $\sin x$, $\cos x$: $R = \infty$; $\frac{1}{1-x}$, $\ln(1+x)$ in $(1+x)^{\alpha}$ za $\alpha \notin \mathbb{N}_0$: $R = 1$.« -/
theorem povzetek_4 : (∀ x : ℝ, HasSum (fun n : ℕ => x ^ n / n !) (exp x) ∧ HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!) (sin x) ∧
      HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n) / (2 * n)!) (cos x)) ∧ Pol (fun _ => 1) 0 (ENNReal.ofReal 1) ∧
    Pol (fun n => (-1) ^ (n + 1) / (n : ℝ)) 0 (ENNReal.ofReal 1) ∧ ∀ α : ℝ, (∀ n : ℕ, α ≠ n) → Pol (bin α) 0 (ENNReal.ofReal 1) :=
  ⟨spol, polk (Eventually.of_forall fun _ => one_ne_zero) one_pos (by simp), lpol, fun _ => bpol⟩

example := povzetek_4.2.2.2 (-1) fun n h => by have := (Nat.cast_nonneg n : (0 : ℝ) ≤ n); linarith

/-- Povzetek: iste vrste v ℂ.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#povzetek-5
besedilo: »Z istimi vrstami definiramo $e^{z}$, $\sin z$, $\cos z$ za vse $z \in \mathbb{C}$.« -/
theorem povzetek_5 (z : ℂ) : HasSum (fun n : ℕ => z ^ n / (n ! : ℂ)) (Complex.exp z) ∧ HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n + 1) / ((2 * n + 1)! : ℂ)) (Complex.sin z) ∧
    HasSum (fun n : ℕ => (-1) ^ n * z ^ (2 * n) / ((2 * n)! : ℂ)) (Complex.cos z) := kv z

/-- Izpit: polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#izpit-1
besedilo: »absolutna konvergenca za $|x-a| < R$, divergenca za $|x-a| > R$« -/
theorem izpit_1 (c : ℕ → ℝ) (a : ℝ) : ∃ R : ℝ≥0∞, ∀ x : ℝ, (ENNReal.ofReal |x - a| < R → K0 fun n => |c n * (x - a) ^ n|) ∧
    (R < ENNReal.ofReal |x - a| → ¬ K0 fun n => c n * (x - a) ^ n) := premica.2.2 c a

/-- Izpit: Cauchy–Hadamard.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#izpit-2
besedilo: »Cauchy–Hadamardovo formulo $\frac{1}{R} = \limsup \sqrt[n]{|a_n|}$« -/
theorem izpit_2 (c : ℕ → ℝ) (a : ℝ) : ∃ R : ℝ≥0∞, 1 / R = limsup (fun n : ℕ => ENNReal.ofReal (|c n| ^ (1 / (n : ℝ)))) atTop ∧ Pol c a R := ch c a

/-- Izpit: odvajanje in integriranje po členih.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#izpit-clenoma
besedilo: »izrek o odvajanju in integriranju po členih: polmer ostane isti« -/
theorem izpit_clenoma (c : ℕ → ℝ) (a : ℝ) (R : ℝ≥0∞) (h : Pol c a R) : (∀ x : ℝ, ENNReal.ofReal |x - a| < R →
      HasDerivAt (fun y => ∑' n, c n * (y - a) ^ n) (∑' n : ℕ, ((n : ℝ) + 1) * c (n + 1) * (x - a) ^ n) x ∧
      ∫ t in a..x, ∑' n, c n * (t - a) ^ n = ∑' n : ℕ, c n / (n + 1) * (x - a) ^ (n + 1)) ∧
    Pol (fun n => ((n : ℝ) + 1) * c (n + 1)) a R ∧ Pol (ci c) a R := (clenoma c a R h).2

example := (izpit_clenoma (fun _ => 1) 0 _ polg).1 (1 / 2) (by rw [sub_zero, abs_of_pos (by norm_num)]; exact pol12)

/-- Izpit: odvodi vsote in enoličnost razvoja.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#izpit-3
besedilo: »vsota je neskončnokrat odvedljiva in $f^{(n)}(a) = n!\,a_n$ (enoličnost razvoja)« -/
theorem izpit_3 (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ) (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) :
    (∀ n : ℕ, ContDiffOn ℝ n f (Metric.ball a r)) ∧ (∀ n, iteratedDeriv n f a = n ! * c n) ∧
    ∀ d : ℕ → ℝ, (∀ x, |x - a| < r → V0 (fun n => d n * (x - a) ^ n) (f x)) → d = c := by
  refine ⟨fps hr h, enol hr h, fun d hd => funext fun n => ?_⟩
  have := (enol hr hd n).symm.trans (enol hr h n)
  exact mul_left_cancel₀ (by positivity) this

example := izpit_3 (fun x => 1 / (1 - x)) (fun _ => 1) 0 1 one_pos fun x hx => by
  simp only [sub_zero, one_mul] at hx ⊢; exact v0 ((geo x).1 hx)

/-! ## Naloga 1 -/

/-- Naloga 1, vrsti za logaritma.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-1
besedilo: »Za $|x| < 1$ je $\ln(1+x) = \sum_{n\ge1} (-1)^{n+1}\dfrac{x^{n}}{n}$. Vstavimo $-x$: $\ln(1-x) = -\sum_{n\ge1} \dfrac{x^{n}}{n}$.« -/
theorem naloga_1_1 (x : ℝ) (h : |x| < 1) : V1 (fun n => (-1) ^ (n + 1) * (x ^ n / n)) (log (1 + x)) ∧ V1 (fun n => -(x ^ n / n)) (log (1 - x)) := by
  have h' := abs_lt.mp h
  refine ⟨lnv h'.1 h'.2.le, ?_⟩
  have := lnv (x := -x) (by linarith) (by linarith)
  rw [← sub_eq_add_neg] at this
  refine this.congr fun n => Finset.sum_congr rfl fun k _ => ?_
  beta_reduce
  rw [neg_pow x, ← neg_one_mul (x ^ (k + 1) / _), show (-1 : ℝ) ^ (k + 1 + 1) = (-1) ^ (k + 1) * (-1) from pow_succ _ _]
  have : (-1 : ℝ) ^ (k + 1) * (-1) ^ (k + 1) = 1 := by rw [← mul_pow]; norm_num
  linear_combination -(x ^ (k + 1) / ((k + 1 : ℕ) : ℝ)) * this

example := naloga_1_1 0 (by norm_num)

/-- pomozno -/
theorem vf' {x : ℝ} (h : |x| < 1) : HasSum (fun n : ℕ => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (log ((1 + x) / (1 - x))) := (vf h).congr_fun fun n => by ring

/-- Naloga 1, razlika vrst.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-2
besedilo: »Odštejemo: $f(x) = \ln(1+x) - \ln(1-x) = \sum_{n\ge1} \big((-1)^{n+1} + 1\big)\dfrac{x^{n}}{n}$. Sodi členi odpadejo, lihi se podvojijo: $f(x) = 2\sum_{n=0}^{\infty} \dfrac{x^{2n+1}}{2n+1}$.« -/
theorem naloga_1_2 (x : ℝ) (h : |x| < 1) : log ((1 + x) / (1 - x)) = log (1 + x) - log (1 - x) ∧
    V1 (fun n => ((-1) ^ (n + 1) + 1) * (x ^ n / n)) (log ((1 + x) / (1 - x))) ∧ (∀ n : ℕ, (-1 : ℝ) ^ (2 * n + 1) + 1 = 0 ∧ (-1 : ℝ) ^ (2 * n + 1 + 1) + 1 = 2) ∧
    HasSum (fun n : ℕ => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (log ((1 + x) / (1 - x))) := by
  have h' := abs_lt.mp h
  have e : log ((1 + x) / (1 - x)) = log (1 + x) - log (1 - x) := Real.log_div (by linarith) (by linarith)
  refine ⟨e, ?_, fun n => ⟨?_, ?_⟩, vf' h⟩
  · rw [e]
    have := (naloga_1_1 x h).1.sub (naloga_1_1 x h).2
    refine this.congr fun n => ?_
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun k _ => by ring
  · rw [pow_succ, pow_mul]; norm_num
  · rw [pow_succ, pow_succ, pow_mul]; norm_num

example := naloga_1_2 0 (by norm_num)

/-- pomozno -/
theorem vfd' {x : ℝ} (h : 1 ≤ |x|) : ¬ K0 fun n => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1)) := by
  have := vfd h
  simpa only [mul_div_assoc] using this

/-- Naloga 1, polmer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-3
besedilo: »Polmer: obe vrsti konvergirata za $|x| < 1$, torej $R \ge 1$. Pri $x = 1$ dobimo $2\sum \frac{1}{2n+1}$, ki divergira, zato je $R = 1$.« -/
theorem naloga_1_3 : (∀ x : ℝ, |x| < 1 → K0 fun n => |2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))|) ∧ (¬ K0 fun n => 2 * (1 / (2 * (n : ℝ) + 1))) ∧
    ∀ x : ℝ, 1 < |x| → ¬ K0 fun n => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1)) := by
  refine ⟨fun x h => absh (vf' h), ?_, fun x h => vfd' h.le⟩
  simpa using vfd' (x := 1) (by norm_num)

example := naloga_1_3.1 0 (by norm_num)
example := naloga_1_3.2.2 2 (by norm_num)

/-- Naloga 1, izbira x = 1/3 in členi.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-4
besedilo: »Iz $\dfrac{1+x}{1-x} = 2$ sledi $1 + x = 2 - 2x$, $x = \frac13$. Ta točka je znotraj polmera. Členi vrste so $\dfrac{2}{(2n+1)\,3^{2n+1}}$: $\dfrac{2}{3} \approx 0{,}666667$, $\dfrac{2}{81} \approx 0{,}024691$, $\dfrac{2}{1215} \approx 0{,}001646$, $\dfrac{2}{15309} \approx 0{,}000131$.« -/
theorem naloga_1_4 : (∀ x : ℝ, x ≠ 1 → ((1 + x) / (1 - x) = 2 ↔ 1 + x = 2 - 2 * x) ∧ (1 + x = 2 - 2 * x ↔ x = 1 / 3)) ∧ |(1 / 3 : ℝ)| < 1 ∧
    (∀ n : ℕ, 2 * ((1 / 3 : ℝ) ^ (2 * n + 1) / (2 * (n : ℝ) + 1)) = 2 / ((2 * (n : ℝ) + 1) * 3 ^ (2 * n + 1))) ∧
    |2 / 3 - (0.666667 : ℝ)| < 0.0000005 ∧ |2 / 81 - (0.024691 : ℝ)| < 0.0000005 ∧ |2 / 1215 - (0.001646 : ℝ)| < 0.0000005 ∧ |2 / 15309 - (0.000131 : ℝ)| < 0.0000005 ∧
    (3 * 3 ^ 3 = 81 ∧ 5 * 3 ^ 5 = 1215 ∧ 7 * 3 ^ 7 = 15309) := by
  refine ⟨fun x hx => ⟨?_, by constructor <;> intro h <;> linarith⟩, by norm_num [abs_lt], fun n => ?_, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt],
    by norm_num [abs_lt], by norm_num⟩
  · rw [div_eq_iff (sub_ne_zero.mpr hx.symm)]; constructor <;> intro h <;> linarith
  · rw [one_div, inv_pow]; field_simp

example := naloga_1_4.1 0 zero_ne_one

/-- pomozno -/
theorem osts {x : ℝ} (h0 : 0 < x) (h1 : x < 1) (N : ℕ) : 0 < log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range N, 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ∧
    log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range N, 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) < 2 / (2 * (N : ℝ) + 1) * (x ^ (2 * N + 1) / (1 - x ^ 2)) := by
  obtain ⟨a, b, c, d, -⟩ := ost h0 h1 N
  have hx : 0 < 1 - x ^ 2 := by nlinarith
  have e : ∑ k ∈ Finset.range N, 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) = ∑ k ∈ Finset.range N, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) :=
    Finset.sum_congr rfl fun k _ => by ring
  rw [e, show 2 / (2 * (N : ℝ) + 1) * (x ^ (2 * N + 1) / (1 - x ^ 2)) = 2 * x ^ (2 * N + 1) / ((2 * (N : ℝ) + 1) * (1 - x ^ 2)) by field_simp]
  refine ⟨d, hasSum_lt c (i := 1) ?_ a b⟩
  rw [show 2 * x ^ (2 * (1 + N) + 1) = 2 * x ^ (2 * N + 1) * x ^ (2 * 1) by ring, div_mul_eq_mul_div]
  refine div_lt_div_of_pos_left (by positivity) (by positivity) ?_
  push_cast; linarith

/-- Naloga 1, ocena ostanka.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-5
besedilo: »Ocena ostanka po $N$ členih ($n = 0, \dots, N-1$): vsi členi so pozitivni, zato Leibnizova ocena ne velja. V ostanku je $\frac{1}{2n+1} \le \frac{1}{2N+1}$, preostane geometrijska vrsta s količnikom $x^{2} = \frac19$:« -/
theorem naloga_1_5 : (∀ x : ℝ, 0 < x → ∀ n : ℕ, 0 < 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) ∧ (∀ N n : ℕ, N ≤ n → 1 / (2 * (n : ℝ) + 1) ≤ 1 / (2 * (N : ℝ) + 1)) ∧
    (1 / 3 : ℝ) ^ 2 = 1 / 9 := by
  refine ⟨fun x hx n => by positivity, fun N n h => one_div_le_one_div_of_le (by positivity) ?_, by norm_num⟩
  have : (N : ℝ) ≤ n := by exact_mod_cast h
  linarith

example := naloga_1_5.1 1 one_pos
example := naloga_1_5.2.1 0 0 le_rfl

/-- Naloga 1, meji ostanka.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-5-b
besedilo: »$0 < r_N < \dfrac{2}{2N+1}\cdot\dfrac{x^{2N+1}}{1 - x^{2}}$.« -/
theorem naloga_1_5_b (x : ℝ) (h0 : 0 < x) (h1 : x < 1) (N : ℕ) : 0 < log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range N, 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ∧
    log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range N, 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) < 2 / (2 * (N : ℝ) + 1) * (x ^ (2 * N + 1) / (1 - x ^ 2)) := osts h0 h1 N

example := naloga_1_5_b (1 / 2) (by norm_num) (by norm_num) 0

/-- pomozno -/
theorem o4 : log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309) < 2 / 9 * (3⁻¹ ^ 9 / (8 / 9)) ∧ 0 < log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309) := by
  have h := osts (x := 1 / 3) (by norm_num) (by norm_num) 4
  norm_num [Finset.sum_range_succ] at h ⊢
  constructor <;> linarith [h.1, h.2]

/-- Naloga 1, število členov.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-6
besedilo: »Za $N = 3$: $\dfrac{2}{7}\cdot\dfrac{3^{-7}}{8/9} \approx 0{,}000147$, kar še ni pod $10^{-4}$. Za $N = 4$: $\dfrac{2}{9}\cdot\dfrac{3^{-9}}{8/9} \approx 0{,}000013 < 10^{-4}$. Potrebni so štirje členi.« -/
theorem naloga_1_6 : |2 / 7 * (3⁻¹ ^ 7 / (8 / 9)) - (0.000147 : ℝ)| < 0.0000005 ∧ (10⁻¹ : ℝ) ^ 4 < 2 / 7 * (3⁻¹ ^ 7 / (8 / 9)) ∧
    |2 / 9 * (3⁻¹ ^ 9 / (8 / 9)) - (0.000013 : ℝ)| < 0.0000005 ∧ (2 / 9 * (3⁻¹ ^ 9 / (8 / 9)) : ℝ) < 10⁻¹ ^ 4 ∧
    10⁻¹ ^ 4 < log 2 - (2 / 3 + 2 / 81 + 2 / 1215) ∧ |log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309)| < 10⁻¹ ^ 4 := by
  have h := o4
  refine ⟨by norm_num [abs_lt], by norm_num, by norm_num [abs_lt], by norm_num, ?_, ?_⟩
  · norm_num at h ⊢; linarith [h.2]
  · rw [abs_of_pos h.2]; exact h.1.trans (by norm_num)

/-- Naloga 1, vsota štirih členov.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-7
besedilo: »Vsota štirih členov: $0{,}666667 + 0{,}024691 + 0{,}001646 + 0{,}000131 = 0{,}693135$.« -/
theorem naloga_1_7 : (0.666667 + 0.024691 + 0.001646 + 0.000131 : ℝ) = 0.693135 := by norm_num

/-- Naloga 1, odgovor.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-1-8
besedilo: »Odgovor: $f(x) = 2\sum_{n=0}^{\infty} \dfrac{x^{2n+1}}{2n+1}$, $R = 1$; $\ln 2 \approx 0{,}693135$ z napako pod $1{,}3 \cdot 10^{-5}$ (točna vrednost je $0{,}693147$)« -/
theorem naloga_1_8 : (∀ x : ℝ, |x| < 1 → HasSum (fun n : ℕ => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) (log ((1 + x) / (1 - x)))) ∧
    (∀ x : ℝ, 1 < |x| → ¬ K0 fun n => 2 * (x ^ (2 * n + 1) / (2 * (n : ℝ) + 1))) ∧ |log 2 - 0.693135| < 1.3 * 10⁻¹ ^ 5 ∧ |log 2 - 0.693147| < 0.0000005 := by
  have h1 := Real.log_two_gt_d9
  have h2 := Real.log_two_lt_d9
  exact ⟨fun x h => vf' h, naloga_1_3.2.2, by norm_num [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩

example := naloga_1_8.1 0 (by norm_num)
example := naloga_1_8.2.1 2 (by norm_num)

/-! ## Naloga 2 -/

/-- Koeficienti naloge 2. -/
noncomputable def an (n : ℕ) : ℝ := (-1) ^ n / (√(n : ℝ) * 4 ^ n)

/-- Koeficienti odvajane vrste: pri (x − 1)ⁿ stoji (n + 1)aₙ₊₁. -/
noncomputable def dn (n : ℕ) : ℝ := ((n + 1 : ℕ) : ℝ) * an (n + 1)

/-- pomozno -/
theorem ana (n : ℕ) : |an n| = 1 / (√(n : ℝ) * 4 ^ n) := by
  unfold an
  rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ √(n : ℝ) * 4 ^ n)]

/-- pomozno -/
theorem ank (n : ℕ) (hn : 1 ≤ n) : |an n / an (n + 1)| = 4 * √(((n : ℝ) + 1) / n) := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 := Real.sqrt_pos.mpr h
  rw [abs_div, ana, ana, Real.sqrt_div (by positivity)]; push_cast; rw [pow_succ]; field_simp

/-- pomozno -/
theorem ankl : Tendsto (fun n : ℕ => 4 * √(((n : ℝ) + 1) / n)) atTop (𝓝 4) := by simpa using limqs.const_mul 4

/-- pomozno -/
theorem anp : Pol an 1 (ENNReal.ofReal 4) := by
  refine polk ?_ (by norm_num) (ankl.congr' ?_)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have h : (0 : ℝ) < n := by exact_mod_cast hn
    have := Real.sqrt_pos.mpr h
    unfold an; exact div_ne_zero (by simp) (by positivity)
  · filter_upwards [eventually_ge_atTop 1] with n hn using (ank n hn).symm

/-- pomozno -/
theorem dnv (n : ℕ) : dn n = (-1) ^ (n + 1) * √((n : ℝ) + 1) / 4 ^ (n + 1) := by
  have h : √((n : ℝ) + 1) ≠ 0 := by positivity
  have h2 : √((n : ℝ) + 1) ^ 2 = n + 1 := Real.sq_sqrt (by positivity)
  unfold dn an; push_cast; field_simp; rw [h2]

/-- pomozno -/
theorem dna (n : ℕ) : |dn n| = √((n : ℝ) + 1) / 4 ^ (n + 1) := by
  rw [dnv, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_pos (by positivity : (0 : ℝ) < 4 ^ (n + 1))]

/-- pomozno -/
theorem dnp : Pol dn 1 (ENNReal.ofReal 4) := by
  have l : Tendsto (fun n : ℕ => 4 * (√((((n + 1 : ℕ) : ℝ) + 1) / ((n + 1 : ℕ) : ℝ)))⁻¹) atTop (𝓝 4) := by
    simpa using (((tendsto_add_atTop_iff_nat 1).mpr limqs).inv₀ one_ne_zero).const_mul 4
  refine polk (Eventually.of_forall fun n => ?_) (by norm_num) (l.congr fun n => ?_)
  · rw [dnv]; exact div_ne_zero (mul_ne_zero (by simp) (by positivity)) (by positivity)
  · have p1 : 0 < √((n : ℝ) + 1) := by positivity
    have p2 : 0 < √((n : ℝ) + 1 + 1) := by positivity
    rw [abs_div, dna, dna, Real.sqrt_div (by positivity)]
    push_cast; rw [pow_succ (4 : ℝ) (n + 1)]; field_simp

/-- pomozno -/
theorem rob5 : (∀ n : ℕ, an n * (5 - 1) ^ n = (-1) ^ n / √(n : ℝ)) ∧ (∀ n : ℕ, an n * (-3 - 1) ^ n = 1 / √(n : ℝ)) ∧ (K0 fun n => (-1 : ℝ) ^ n / √(n : ℝ)) ∧
    ¬ K0 fun n => 1 / √(n : ℝ) := by
  refine ⟨fun n => ?_, fun n => ?_, ?_, fun h => koren_div (k1_k0.mpr h)⟩
  · unfold an; rw [show (5 - 1 : ℝ) = 4 by norm_num, div_mul_eq_mul_div, mul_div_mul_right _ _ (by positivity)]
  · unfold an
    rw [show (-3 - 1 : ℝ) = -1 * 4 by norm_num, mul_pow, div_mul_eq_mul_div, ← mul_assoc, mul_div_mul_right _ _ (by positivity), ← mul_pow]; norm_num
  · obtain ⟨S, h, -⟩ := leibV (b := fun n : ℕ => 1 / √(n : ℝ)) (fun n hn => one_div_le_one_div_of_le (Real.sqrt_pos.mpr (by exact_mod_cast hn))
      (Real.sqrt_le_sqrt (by push_cast; linarith))) (by simpa using lim1n.sqrt)
    refine Eq.mp (congrArg K0 (funext fun n => ?_)) (neg0 (k1_k0.mp ⟨S, h⟩))
    rw [pow_succ]; ring

/-- pomozno -/
theorem anab (x : ℝ) : (|x - 1| < 4 → K0 fun n => |an n * (x - 1) ^ n|) ∧ (4 < |x - 1| → ¬ K0 fun n => an n * (x - 1) ^ n) :=
  ⟨fun h1 => (anp x).1 ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).mpr h1), fun h1 => (anp x).2 ((ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num)).mpr h1)⟩

/-- Naloga 2, središče in koeficienti.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-1
besedilo: »Središče je $a = 1$, koeficienti so $a_n = \dfrac{(-1)^{n}}{\sqrt{n}\,4^{n}}$.« -/
theorem naloga_2_1 (x : ℝ) (n : ℕ) : (-1) ^ n * (x - 1) ^ n / (√(n : ℝ) * 4 ^ n) = (-1) ^ n / (√(n : ℝ) * 4 ^ n) * (x - 1) ^ n := by ring

/-- Naloga 2, Cauchy–Hadamard in kvocient.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-2
besedilo: »Cauchy–Hadamard: $\sqrt[n]{|a_n|} = \dfrac{1}{4\,n^{1/(2n)}} \to \dfrac14$, ker gre $n^{1/(2n)} = \sqrt{\sqrt[n]{n}}$ proti $1$. Torej $R = 4$. Kvocient da isto: $\left|\dfrac{a_n}{a_{n+1}}\right| = 4\sqrt{\dfrac{n+1}{n}} \to 4$.« -/
theorem naloga_2_2 : (∀ n : ℕ, 1 ≤ n → |an n| ^ (1 / (n : ℝ)) = 1 / (4 * (n : ℝ) ^ (1 / (2 * (n : ℝ)))) ∧ (n : ℝ) ^ (1 / (2 * (n : ℝ))) = √((n : ℝ) ^ (1 / (n : ℝ)))) ∧
    Tendsto (fun n : ℕ => (n : ℝ) ^ (1 / (2 * (n : ℝ)))) atTop (𝓝 1) ∧ Tendsto (fun n : ℕ => |an n| ^ (1 / (n : ℝ))) atTop (𝓝 (1 / 4)) ∧ Pol an 1 (ENNReal.ofReal 4) ∧
    (∀ n : ℕ, 1 ≤ n → |an n / an (n + 1)| = 4 * √(((n : ℝ) + 1) / n)) ∧ Tendsto (fun n : ℕ => 4 * √(((n : ℝ) + 1) / n)) atTop (𝓝 4) := by
  have e : ∀ n : ℕ, (n : ℝ) ^ (1 / (2 * (n : ℝ))) = √((n : ℝ) ^ (1 / (n : ℝ))) := fun n => by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul (Nat.cast_nonneg n)]; congr 1; ring
  have a : ∀ n : ℕ, 1 ≤ n → |an n| ^ (1 / (n : ℝ)) = 1 / (4 * (n : ℝ) ^ (1 / (2 * (n : ℝ)))) := fun n hn => by
    have h : (n : ℕ) ≠ 0 := by omega
    rw [ana, Real.div_rpow zero_le_one (by positivity), Real.one_rpow, Real.mul_rpow (Real.sqrt_nonneg _) (by positivity), one_div (n : ℝ),
      Real.pow_rpow_inv_natCast (by norm_num) h, Real.sqrt_eq_rpow, ← Real.rpow_mul (Nat.cast_nonneg n), mul_comm]
    congr 3; field_simp
  have l : Tendsto (fun n : ℕ => (n : ℝ) ^ (1 / (2 * (n : ℝ)))) atTop (𝓝 1) := by
    simp only [e]; simpa using (tendsto_rpow_div.comp tendsto_natCast_atTop_atTop).sqrt
  refine ⟨fun n hn => ⟨a n hn, e n⟩, l, ?_, anp, ank, ankl⟩
  have := ((l.const_mul 4).inv₀ (by norm_num))
  rw [mul_one] at this
  rw [one_div]
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [a n hn, one_div (4 * (n : ℝ) ^ (1 / (2 * (n : ℝ))))]

example := naloga_2_2.1 1 le_rfl
example := naloga_2_2.2.2.2.2.1 1 le_rfl

/-- Naloga 2, notranjost.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-3
besedilo: »Vrsta konvergira absolutno za $|x - 1| < 4$, torej na $(-3, 5)$, in divergira za $|x - 1| > 4$.« -/
theorem naloga_2_3 (x : ℝ) : (|x - 1| < 4 ↔ x ∈ Ioo (-3 : ℝ) 5) ∧ (|x - 1| < 4 → K0 fun n => |an n * (x - 1) ^ n|) ∧ (4 < |x - 1| → ¬ K0 fun n => an n * (x - 1) ^ n) := by
  refine ⟨?_, anab x⟩
  rw [abs_lt]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := (naloga_2_3 1).2.1 (by norm_num)
example := (naloga_2_3 6).2.2 (by norm_num)

/-- Naloga 2, krajišče x = 5.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-4
besedilo: »Krajišče $x = 5$: $(x-1)^{n} = 4^{n}$, dobimo $\sum \dfrac{(-1)^{n}}{\sqrt{n}}$. Členi $\frac{1}{\sqrt n}$ padajo proti $0$, zato vrsta po Leibnizovem kriteriju konvergira. Vrsta absolutnih vrednosti $\sum \frac{1}{\sqrt n}$ divergira (členi so večji ali enaki členom harmonične vrste), zato je konvergenca pogojna.« -/
theorem naloga_2_4 : (∀ n : ℕ, ((5 : ℝ) - 1) ^ n = 4 ^ n) ∧ (∀ n : ℕ, an n * (5 - 1) ^ n = (-1) ^ n / √(n : ℝ)) ∧
    (∀ n : ℕ, 1 ≤ n → 1 / √((n + 1 : ℕ) : ℝ) < 1 / √(n : ℝ)) ∧ Tendsto (fun n : ℕ => 1 / √(n : ℝ)) atTop (𝓝 0) ∧ (K0 fun n => (-1 : ℝ) ^ n / √(n : ℝ)) ∧
    (∀ n : ℕ, |(-1 : ℝ) ^ n / √(n : ℝ)| = 1 / √(n : ℝ)) ∧ (¬ K0 fun n => 1 / √(n : ℝ)) ∧ ∀ n : ℕ, 1 ≤ n → 1 / (n : ℝ) ≤ 1 / √(n : ℝ) := by
  refine ⟨fun n => by norm_num, rob5.1, fun n hn => ?_, by simpa using lim1n.sqrt, rob5.2.2.1, fun n => ?_, rob5.2.2.2, fun n hn => ?_⟩
  · exact one_div_lt_one_div_of_lt (Real.sqrt_pos.mpr (by exact_mod_cast hn)) (Real.sqrt_lt_sqrt (Nat.cast_nonneg n) (by push_cast; linarith))
  · rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (Real.sqrt_nonneg _)]
  · have h : (1 : ℝ) ≤ n := by exact_mod_cast hn
    refine one_div_le_one_div_of_le (Real.sqrt_pos.mpr (by linarith)) ?_
    rw [Real.sqrt_le_left (by linarith)]; nlinarith

example := naloga_2_4.2.2.1 1 le_rfl
example := naloga_2_4.2.2.2.2.2.2.2 1 le_rfl

/-- Naloga 2, krajišče x = −3.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-5
besedilo: »Krajišče $x = -3$: $(x-1)^{n} = (-4)^{n}$, dobimo $\sum \dfrac{(-1)^{n}(-1)^{n}}{\sqrt{n}} = \sum \dfrac{1}{\sqrt{n}}$, ki divergira.« -/
theorem naloga_2_5 : (∀ n : ℕ, ((-3 : ℝ) - 1) ^ n = (-4) ^ n) ∧ (∀ n : ℕ, an n * (-3 - 1) ^ n = (-1) ^ n * (-1) ^ n / √(n : ℝ)) ∧
    (∀ n : ℕ, (-1 : ℝ) ^ n * (-1) ^ n / √(n : ℝ) = 1 / √(n : ℝ)) ∧ ¬ K0 fun n => 1 / √(n : ℝ) := by
  have h : ∀ n : ℕ, (-1 : ℝ) ^ n * (-1) ^ n / √(n : ℝ) = 1 / √(n : ℝ) := fun n => by rw [← mul_pow]; norm_num
  exact ⟨fun n => by norm_num, fun n => (rob5.2.1 n).trans (h n).symm, h, rob5.2.2.2⟩

/-- pomozno -/
theorem dn5 : ¬ K0 fun n => dn n * (5 - 1) ^ n := by
  intro h
  have h1 := (pot h).abs
  rw [abs_zero] at h1
  have h2 : ∀ n : ℕ, (1 / 4 : ℝ) ≤ |dn n * (5 - 1) ^ n| := fun n => by
    have h4 : (0 : ℝ) < 4 ^ n := by positivity
    have : |dn n * (5 - 1) ^ n| = √((n : ℝ) + 1) / 4 := by
      rw [dnv, show (5 - 1 : ℝ) = 4 by norm_num, abs_mul, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (Real.sqrt_nonneg _),
        abs_of_pos (by positivity : (0 : ℝ) < 4 ^ (n + 1)), abs_of_pos h4, pow_succ]; field_simp
    rw [this]
    have : 1 ≤ √((n : ℝ) + 1) := Real.one_le_sqrt.mpr (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
    linarith
  linarith [ge_of_tendsto' h1 h2]

/-- Naloga 2, odvod po členih (člen z indeksom n ≥ 1).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-6
besedilo: »Odvod po členih je $\sum_{n\ge1} \dfrac{(-1)^{n}\,n\,(x-1)^{n-1}}{\sqrt{n}\,4^{n}}$; po izreku ima isti polmer $R = 4$. Krajišča se smejo spremeniti: pri $x = 5$ so členi odvoda $\dfrac{(-1)^{n}\sqrt{n}}{4}$, ti ne gredo proti $0$, zato odvajana vrsta tam divergira.« -/
theorem naloga_2_6 : (∀ (x : ℝ) (n : ℕ), HasDerivAt (fun x => an (n + 1) * (x - 1) ^ (n + 1)) (dn n * (x - 1) ^ n) x) ∧
    (∀ (x : ℝ) (n : ℕ), dn n * (x - 1) ^ n = (-1) ^ (n + 1) * ((n + 1 : ℕ) : ℝ) * (x - 1) ^ n / (√((n + 1 : ℕ) : ℝ) * 4 ^ (n + 1))) ∧ Pol dn 1 (ENNReal.ofReal 4) ∧
    (∀ n : ℕ, dn n * (5 - 1) ^ n = (-1) ^ (n + 1) * √((n + 1 : ℕ) : ℝ) / 4) ∧ (¬ Tendsto (fun n => dn n * (5 - 1) ^ n) atTop (𝓝 0)) ∧ ¬ K0 fun n => dn n * (5 - 1) ^ n := by
  have e : ∀ n : ℕ, dn n * (5 - 1) ^ n = (-1) ^ (n + 1) * √((n + 1 : ℕ) : ℝ) / 4 := fun n => by
    rw [dnv, show (5 - 1 : ℝ) = 4 by norm_num, pow_succ (4 : ℝ)]; push_cast; field_simp
  refine ⟨fun x n => ?_, fun x n => by unfold dn an; ring, dnp, e, fun h => ?_, dn5⟩
  · have := (((hasDerivAt_id x).sub_const 1).pow (n + 1)).const_mul (an (n + 1))
    refine this.congr_deriv ?_
    unfold dn; simp only [id, Nat.add_sub_cancel]; ring
  · have h1 := h.abs
    rw [abs_zero] at h1
    have h2 : ∀ n : ℕ, (1 / 4 : ℝ) ≤ |dn n * (5 - 1) ^ n| := fun n => by
      have : 1 ≤ √((n + 1 : ℕ) : ℝ) := Real.one_le_sqrt.mpr (by push_cast; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
      rw [e, abs_div, abs_mul, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (Real.sqrt_nonneg _), abs_of_pos (by norm_num : (0 : ℝ) < 4)]; linarith
    linarith [ge_of_tendsto' h1 h2]

/-- Naloga 2, odgovor.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-2-7
besedilo: »Odgovor: vrsta konvergira natanko za $x \in (-3, 5]$; na $(-3, 5)$ absolutno, pri $x = 5$ pogojno. Odvajana vrsta ima polmer $4$.« -/
theorem naloga_2_7 : (∀ x : ℝ, (K0 fun n => an n * (x - 1) ^ n) ↔ x ∈ Ioc (-3 : ℝ) 5) ∧ (∀ x ∈ Ioo (-3 : ℝ) 5, K0 fun n => |an n * (x - 1) ^ n|) ∧
    (¬ K0 fun n => |an n * (5 - 1) ^ n|) ∧ Pol dn 1 (ENNReal.ofReal 4) := by
  have h5 : ¬ K0 fun n => |an n * (5 - 1) ^ n| := by
    simp only [rob5.1, naloga_2_4.2.2.2.2.2.1]; exact rob5.2.2.2
  refine ⟨fun x => ⟨fun h => ?_, fun h => ?_⟩, fun x h => (anab x).1 ((naloga_2_3 x).1.mpr h), h5, dnp⟩
  · have h1 := abs_le.mp (not_lt.mp fun h1 => (anab x).2 h1 h)
    refine ⟨lt_of_le_of_ne (by linarith) ?_, by linarith⟩
    rintro rfl
    simp only [rob5.2.1] at h; exact rob5.2.2.2 h
  · rcases h.2.eq_or_lt with rfl | h2
    · simp only [rob5.1]; exact rob5.2.2.1
    · exact ⟨_, v0 ((k0_sum fun n => abs_nonneg _).mp ((anab x).1 ((naloga_2_3 x).1.mpr ⟨h.1, h2⟩))).of_abs.hasSum⟩

example := naloga_2_7.2.1 1 (by norm_num)

/-! ## Naloga 3 -/

/-- Naloga 3, izrek; ξ je strogo med a in x (pri a = x je ξ = a).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-1
besedilo: »Izrek: če je $f$ med $a$ in $x$ $(n+1)$-krat odvedljiva, obstaja $\xi$ med $a$ in $x$, da je $f(x) = T_n(x) + \dfrac{f^{(n+1)}(\xi)}{(n+1)!}(x-a)^{n+1}$, kjer je $T_n(x) = \sum_{k=0}^{n} \dfrac{f^{(k)}(a)}{k!}(x-a)^{k}$.« -/
theorem naloga_3_1 (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) :
    (∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ Set.uIoo a x) ∧ f x = T f a n x + iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1)) ∧
      T f a n x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f a / k ! * (x - a) ^ k := by
  obtain ⟨ξ, h1, h2, h3⟩ := lagS h
  exact ⟨⟨ξ, h1, h2, by rw [← h3]; ring⟩, rfl⟩

example := naloga_3_1 exp 0 1 0 fun _ _ => Real.contDiff_exp.contDiffAt

/-- pomozno -/
theorem Te (n : ℕ) (x : ℝ) : T exp 0 n x = ∑ k ∈ Finset.range (n + 1), x ^ k / k ! := by
  unfold T tc
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [dexp, exp_zero, sub_zero]; ring

/-- Naloga 3, polinomi za eˣ.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-2
besedilo: »Za $f(x) = e^{x}$ in $a = 0$ je $f^{(k)}(x) = e^{x}$ za vsak $k$, torej $f^{(k)}(0) = 1$ in $T_n(x) = \sum_{k=0}^{n} \dfrac{x^{k}}{k!}$.« -/
theorem naloga_3_2 : (∀ (k : ℕ) (x : ℝ), iteratedDeriv k exp x = exp x) ∧ (∀ k : ℕ, iteratedDeriv k exp 0 = 1) ∧ ∀ (n : ℕ) (x : ℝ), T exp 0 n x = ∑ k ∈ Finset.range (n + 1), x ^ k / k ! :=
  ⟨dexp, fun k => by rw [dexp, exp_zero], Te⟩

/-- Naloga 3, ocena ostanka.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-3
besedilo: »Ostanek: $e^{x} - T_n(x) = \dfrac{e^{\xi}}{(n+1)!}x^{n+1}$ za neki $\xi$ med $0$ in $x$. Ker je $\xi \le |x|$ in eksponentna funkcija narašča, je $e^{\xi} \le e^{|x|}$, zato $|e^{x} - T_n(x)| \le e^{|x|}\dfrac{|x|^{n+1}}{(n+1)!}$.« -/
theorem naloga_3_3 (n : ℕ) (x : ℝ) : (∃ ξ ∈ uIcc 0 x, (0 ≠ x → ξ ∈ Set.uIoo 0 x) ∧ exp x - T exp 0 n x = exp ξ / (n + 1)! * x ^ (n + 1) ∧ ξ ≤ |x| ∧ exp ξ ≤ exp |x|) ∧
    |exp x - T exp 0 n x| ≤ exp |x| * (|x| ^ (n + 1) / (n + 1)!) := by
  refine ⟨?_, oexp x n⟩
  obtain ⟨ξ, h1, h0, h2⟩ := lagS (f := exp) (a := 0) (x := x) (n := n) fun _ _ => Real.contDiff_exp.contDiffAt
  rw [dexp, sub_zero] at h2
  have := (le_abs_self ξ).trans (ksi h1)
  exact ⟨ξ, h1, h0, h2, this, Real.exp_le_exp.mpr this⟩

/-- Naloga 3, zaporedje bₙ.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-4
besedilo: »Zaporedje $b_n = \dfrac{|x|^{n}}{n!}$ gre proti $0$: velja $\dfrac{b_{n+1}}{b_n} = \dfrac{|x|}{n+1} \le \dfrac12$ za $n + 1 \ge 2|x|$, od tam naprej se členi vsaj razpolavljajo.« -/
theorem naloga_3_4 (x : ℝ) : Tendsto (fun n : ℕ => |x| ^ n / n !) atTop (𝓝 0) ∧
    (x ≠ 0 → ∀ n : ℕ, |x| ^ (n + 1) / (n + 1)! / (|x| ^ n / n !) = |x| / (n + 1)) ∧ (∀ n : ℕ, 2 * |x| ≤ n + 1 → |x| / (n + 1) ≤ 1 / 2) ∧
    ∀ n : ℕ, 2 * |x| ≤ n + 1 → |x| ^ (n + 1) / (n + 1)! ≤ 1 / 2 * (|x| ^ n / n !) := by
  have e : ∀ n : ℕ, |x| ^ (n + 1) / (n + 1)! = |x| ^ n / n ! * (|x| / (n + 1)) := fun n => by rw [Nat.factorial_succ, pow_succ]; push_cast; field_simp
  have h : ∀ n : ℕ, 2 * |x| ≤ n + 1 → |x| / (n + 1) ≤ 1 / 2 := fun n hn => by rw [div_le_div_iff₀ (by positivity) two_pos]; linarith
  refine ⟨fakt |x|, fun hx n => ?_, h, fun n hn => ?_⟩
  · have : 0 < |x| := abs_pos.mpr hx
    rw [e, mul_div_cancel_left₀ _ (by positivity)]
  · rw [e, mul_comm]; exact mul_le_mul_of_nonneg_right (h n hn) (by positivity)

example := (naloga_3_4 1).2.1 one_ne_zero
example := (naloga_3_4 0).2.2.1 0 (by norm_num)
example := (naloga_3_4 0).2.2.2 0 (by norm_num)

/-- pomozno -/
theorem rex (x : ℝ) : Tendsto (fun n => exp x - T exp 0 n x) atTop (𝓝 0) := by
  refine squeeze_zero_norm (fun n => oexp x n) ?_
  simpa using ((tendsto_add_atTop_iff_nat 1).mpr (fakt |x|)).const_mul (exp |x|)

/-- Naloga 3, sklep za eˣ.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-5
besedilo: »Ostanek gre torej proti $0$ za vsak $x \in \mathbb{R}$, zato je $e^{x} = \lim T_n(x) = \sum_{n=0}^{\infty} \dfrac{x^{n}}{n!}$.« -/
theorem naloga_3_5 (x : ℝ) : Tendsto (fun n => exp x - T exp 0 n x) atTop (𝓝 0) ∧ Tendsto (fun n => T exp 0 n x) atTop (𝓝 (exp x)) ∧
    HasSum (fun n : ℕ => x ^ n / n !) (exp x) := by
  refine ⟨rex x, ?_, vexp x⟩
  simpa using (rex x).const_sub (exp x)

/-- pomozno -/
theorem Tpl (n : ℕ) (x : ℝ) : T pl 0 n x = 0 := by unfold T; exact Finset.sum_eq_zero fun k _ => by rw [tcpl, zero_mul]

/-- Naloga 3, protiprimer.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-6
besedilo: »Splošna trditev ne velja. Protiprimer: $f(x) = e^{-1/x^{2}}$ za $x \neq 0$ in $f(0) = 0$. Funkcija je neskončnokrat odvedljiva in $f^{(n)}(0) = 0$ za vsak $n$, zato je njena Maclaurinova vrsta ničelna in konvergira povsod. Toda $f(x) > 0$ za $x \neq 0$, torej je $f$ enaka vsoti vrste le v točki $0$.« -/
theorem naloga_3_6 : ((∀ x : ℝ, x ≠ 0 → pl x = exp (-1 / x ^ 2)) ∧ pl 0 = 0 ∧ (∀ n : ℕ, ContDiff ℝ n pl) ∧ (∀ n : ℕ, iteratedDeriv n pl 0 = 0) ∧
      (∀ x : ℝ, V0 (fun n => iteratedDeriv n pl 0 / n ! * x ^ n) 0) ∧ ∀ x : ℝ, x ≠ 0 → 0 < pl x) ∧
    ∀ x : ℝ, V0 (fun n => iteratedDeriv n pl 0 / n ! * x ^ n) (pl x) ↔ x = 0 := by
  refine ⟨ple, fun x => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra hx
    exact (plpos hx).ne (ena (vpl x) h)
  · rw [h, ple.2.1]; exact vpl 0

example := naloga_3_6.1.1 1 one_ne_zero
example := naloga_3_6.1.2.2.2.2.2 1 one_ne_zero

/-- Naloga 3, sklep.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#naloga-3-7
besedilo: »Funkcija je enaka vsoti svoje Taylorjeve vrste natanko v tistih točkah, kjer gre ostanek $f(x) - T_n(x)$ proti $0$; pri $e^{x}$ smo to dokazali, pri $e^{-1/x^{2}}$ je ostanek kar $f(x)$ in ne gre proti $0$« -/
theorem naloga_3_7 : (∀ (f : ℝ → ℝ) (a x : ℝ), V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) (f x) ↔ Tendsto (fun n => f x - T f a n x) atTop (𝓝 0)) ∧
    (∀ x : ℝ, Tendsto (fun n => exp x - T exp 0 n x) atTop (𝓝 0)) ∧ (∀ (n : ℕ) (x : ℝ), pl x - T pl 0 n x = pl x) ∧
    ∀ x : ℝ, x ≠ 0 → ¬ Tendsto (fun n => pl x - T pl 0 n x) atTop (𝓝 0) := by
  refine ⟨fun _ _ _ => vr, rex, fun n x => by rw [Tpl, sub_zero], fun x hx h => ?_⟩
  simp only [Tpl, sub_zero] at h
  exact (plpos hx).ne' (tendsto_nhds_unique tendsto_const_nhds h)

example := naloga_3_7.2.2.2 1 one_ne_zero

/-! ## Preverjanje -/

/-- Linearni približek c₀(1 − kt) je Taylorjev polinom stopnje 1.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#stroka-linearni
besedilo: »$c \approx c_0(1 - kt)$. To je Taylorjev polinom stopnje $1$, linearni približek $f(a) + f'(a)(x - a)$« -/
theorem stroka_linearni (c₀ k t : ℝ) (f : ℝ → ℝ) (a x : ℝ) : T (fun t => c₀ * exp (-k * t)) 0 1 t = c₀ * (1 - k * t) ∧ T f a 1 x = f a + deriv f a * (x - a) := by
  have g : ∀ (f : ℝ → ℝ) (a x : ℝ), T f a 1 x = f a + deriv f a * (x - a) := fun f a x => by
    unfold T tc; simp [Finset.sum_range_succ, iteratedDeriv_one]
  refine ⟨?_, g f a x⟩
  have : HasDerivAt (fun t => c₀ * exp (-k * t)) (c₀ * (exp (-k * 0) * (-k * 1))) 0 := (((hasDerivAt_id (0 : ℝ)).const_mul (-k)).exp).const_mul c₀
  rw [g, this.deriv, mul_zero, exp_zero]; ring

/-- pomozno -/
theorem spin : (∀ x : ℝ, K0 fun n => |(-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!|) ∧ ∀ x : ℝ, K0 fun n => |(-1) ^ n * x ^ (2 * n) / (2 * n)!| :=
  ⟨fun x => absh (Real.hasSum_sin x), fun x => absh (Real.hasSum_cos x)⟩

/-- Kviz 1, eksponentna vrsta.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-1-a
besedilo: »Vrsta $\sum \frac{x^{n}}{n!}$ konvergira za vsak $x$, ker $n!$ raste hitreje kot $|x|^{n}$.« -/
theorem kviz_1_a (x : ℝ) : (K0 fun n => x ^ n / n !) ∧ Tendsto (fun n : ℕ => |x| ^ n / n !) atTop (𝓝 0) := ⟨⟨_, v0 (vexp x)⟩, fakt |x|⟩

/-- Kviz 1, sinus.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-1-b
besedilo: »Tudi pri sinusu so v imenovalcih fakultete, zato je $R = \infty$.« -/
theorem kviz_1_b (x : ℝ) : K0 fun n => |(-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!| := spin.1 x

/-- Kviz 1, kosinus.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-1-c
besedilo: »Kosinus ima enako kot sinus $R = \infty$.« -/
theorem kviz_1_c (x : ℝ) : (K0 fun n => |(-1) ^ n * x ^ (2 * n) / (2 * n)!|) ∧ K0 fun n => |(-1) ^ n * x ^ (2 * n + 1) / (2 * n + 1)!| := ⟨spin.2 x, spin.1 x⟩

/-- Kviz 1, razlaga (pri x = −1 je argument logaritma 0).
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-1
besedilo: »Vrsta $\sum (-1)^{n+1}\frac{x^{n}}{n}$ ima $R = 1$: pri $x = -1$ funkcija $\ln(1+x)$ ni definirana.« -/
theorem kviz_1 : Pol (fun n => (-1) ^ (n + 1) / (n : ℝ)) 0 (ENNReal.ofReal 1) ∧ (1 + (-1) : ℝ) = 0 ∧ Tendsto (fun x : ℝ => log (1 + x)) (𝓝[>] (-1)) atBot := by
  refine ⟨lpol, by norm_num, Real.tendsto_log_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩)⟩
  · have : Continuous fun x : ℝ => 1 + x := by fun_prop
    have := this.tendsto (-1)
    rw [add_neg_cancel] at this
    exact this.mono_left inf_le_left
  · filter_upwards [self_mem_nhdsWithin] with x hx
    have : -1 < x := hx
    simp only [mem_Ioi]; linarith

/-- pomozno -/
theorem p2 : Pol (fun n => (2 : ℝ) ^ n) 0 (ENNReal.ofReal (1 / 2)) :=
  polk (Eventually.of_forall fun n => by positivity) (by norm_num) (tendsto_const_nhds.congr fun n => by rw [pow_succ, abs_of_pos (by positivity)]; field_simp)

/-- Kviz 2, koren koeficientov.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-2-a
besedilo: »To je obratna vrednost pravega rezultata: $\sqrt[n]{2^{n}} = 2$ je $\frac{1}{R}$, ne $R$.« -/
theorem kviz_2_a : (∀ n : ℕ, n ≠ 0 → ((2 : ℝ) ^ n) ^ (1 / (n : ℝ)) = 2) ∧ Pol (fun n => (2 : ℝ) ^ n) 0 (ENNReal.ofReal (1 / 2)) :=
  ⟨fun n hn => by rw [one_div]; exact Real.pow_rpow_inv_natCast (by norm_num) hn, p2⟩

example := kviz_2_a.1 1 one_ne_zero

/-- Kviz 2, geometrijska vrsta.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-2-b
besedilo: »Polmer $1$ ima geometrijska vrsta $\sum x^{n}$; tu je količnik $2x$.« -/
theorem kviz_2_b : (∀ x : ℝ, (K0 fun n => x ^ n) ↔ |x| < 1) ∧ ∀ (x : ℝ) (n : ℕ), (2 : ℝ) ^ (n + 1) * x ^ (n + 1) = 2 * x * (2 ^ n * x ^ n) :=
  ⟨fun x => (geo x).2, fun x n => by ring⟩

/-- Kviz 2, razlaga.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-2
besedilo: »Vrsta je geometrijska s količnikom $2x$ in konvergira za $|2x| < 1$, torej $R = \frac12$.« -/
theorem kviz_2 (x : ℝ) : (2 : ℝ) ^ 0 * x ^ 0 = 1 ∧ (∀ n : ℕ, (2 : ℝ) ^ n * x ^ n = (2 * x) ^ n) ∧ ((K0 fun n => (2 : ℝ) ^ n * x ^ n) ↔ |2 * x| < 1) ∧ (|2 * x| < 1 ↔ |x| < 1 / 2) := by
  have : |2 * x| < 1 ↔ |x| < 1 / 2 := by rw [abs_mul, abs_two]; constructor <;> intro h <;> linarith
  exact ⟨by norm_num, fun n => (mul_pow _ _ _).symm, by rw [this]; exact g2 x, this⟩

/-- Kviz 3, odvedljivost povsod.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-3-a
besedilo: »$f$ je odvedljiva povsod na $\mathbb{R}$« -/
theorem kviz_3_a : Differentiable ℝ fun x : ℝ => 1 / (1 + x ^ 2) :=
  (differentiable_const _).div (by fun_prop) fun x => by positivity

/-- Kviz 3, različni polmeri.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-3-b
besedilo: »Vrsta za $e^{x}$ ima $R = \infty$, vrsta $\sum 2^{n}x^{n}$ pa $R = \frac12$.« -/
theorem kviz_3_b : (∀ x : ℝ, K0 fun n => |x ^ n / (n ! : ℝ)|) ∧ Pol (fun n => (2 : ℝ) ^ n) 0 (ENNReal.ofReal (1 / 2)) := ⟨fun x => absh (vexp x), p2⟩

/-- Kviz 3, najbližji ničli imenovalca.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-3
besedilo: »za $\frac{1}{1+z^{2}}$ sta to $\pm i$« -/
theorem kviz_3 (z : ℂ) : 1 + z ^ 2 = 0 ↔ z = Complex.I ∨ z = -Complex.I := primer_2_4.1 z

/-- Kviz 4, tretji odvod.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-4-a
besedilo: »To je $f'''(0) = 2^{3}$ brez deljenja s $3!$« -/
theorem kviz_4_a : iteratedDeriv 3 (fun x => exp (2 * x)) 0 = 2 ^ 3 ∧ (2 : ℝ) ^ 3 ≠ 2 ^ 3 / 3 ! := ⟨d2x 3, by norm_num [Nat.factorial]⟩

/-- Kviz 4, deljenje s 3 namesto s 3!.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-4-b
besedilo: »Deljeno s $3$ namesto s $3! = 6$.« -/
theorem kviz_4_b : (2 : ℝ) ^ 3 / 3 = 8 / 3 ∧ 3 ! = 6 ∧ (2 : ℝ) ^ 3 / 3 ! ≠ 8 / 3 := by norm_num [Nat.factorial]

/-- Kviz 4, razlaga.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-4
besedilo: »$a_3 = \frac{f'''(0)}{3!} = \frac{2^{3}}{6} = \frac43$; v celoti $e^{2x} = \sum \frac{(2x)^{n}}{n!}$ z $R = \infty$.« -/
theorem kviz_4 : tc (fun x => exp (2 * x)) 0 3 = iteratedDeriv 3 (fun x => exp (2 * x)) 0 / 3 ! ∧ iteratedDeriv 3 (fun x => exp (2 * x)) 0 / 3 ! = 2 ^ 3 / 6 ∧
    (2 ^ 3 / 6 : ℝ) = 4 / 3 ∧ (∀ x : ℝ, HasSum (fun n : ℕ => (2 * x) ^ n / n !) (exp (2 * x))) ∧ ∀ x : ℝ, K0 fun n => |(2 * x) ^ n / (n ! : ℝ)| :=
  ⟨rfl, by rw [d2x]; norm_num [Nat.factorial], by norm_num, fun x => vexp (2 * x), fun x => absh (vexp (2 * x))⟩

/-- Kviz 5, predznak napake.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-5-a
besedilo: »Prvi izpuščeni člen $+\frac{x^{2}}{2}$ je pozitiven, zato prava vrednost leži nad oceno.« -/
theorem kviz_5_a (x : ℝ) (h0 : 0 < x) : 0 < x ^ 2 / 2 ∧ 1 - x < exp (-x) :=
  ⟨by positivity, by linarith [Real.add_one_lt_exp (neg_ne_zero.mpr h0.ne')]⟩

example := kviz_5_a 1 one_pos

/-- Kviz 5, prvi izpuščeni člen.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-5-b
besedilo: »Majhen $kt$ pomeni majhno, ne ničelno napako: $100 \cdot \frac{0{,}1^{2}}{2} = 0{,}5$.« -/
theorem kviz_5_b : (100 * (0.1 ^ 2 / 2) : ℝ) = 0.5 ∧ 100 * exp (-0.1) ≠ 100 * (1 - 0.1) := by
  have h := e01
  rw [abs_lt] at h
  exact ⟨by norm_num, fun e => by linarith⟩

/-- Kviz 5, razlaga.
trditev: UNI-UPFAMNIT-ANA2/potencne-in-taylorjeve-vrste#kviz-5
besedilo: »Točno je $100\,e^{-0{,}1} \approx 90{,}48\,\mathrm{mg/L}$; linearna ocena je za približno $0{,}48\,\mathrm{mg/L}$ prenizka.« -/
theorem kviz_5 : |100 * exp (-0.1) - 90.48| < 0.005 ∧ |100 * exp (-0.1) - 100 * (1 - 0.1) - 0.48| < 0.005 ∧ 100 * (1 - 0.1) < 100 * exp (-0.1) := by
  have h := e01
  rw [abs_lt] at h
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by linarith⟩

end Evklid.Lekcije.UNI_UPFAMNIT_ANA2.PotencneInTaylorjeveVrste
