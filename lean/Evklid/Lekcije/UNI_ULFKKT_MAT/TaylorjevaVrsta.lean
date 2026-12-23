/-
vir: content/lessons/UNI-ULFKKT-MAT/taylorjeva-vrsta.md
sha256: 7596151e8fa1da24939e428da77047bc4ed79ceb7bc7e7c404998a48e1f6c93c
Model: `V0 a S` pomeni, da delne vsote a₀ + … + aₙ₋₁ konvergirajo k S; `HasSum` (absolutna konvergenca) je močnejši. `tc f a n` je f⁽ⁿ⁾(a)/n!,
`T f a n` Taylorjev polinom stopnje n, `R f a n` = f − T f a n. Odvod reda n je Mathlibov `iteratedDeriv n f`; »f ima odvode na intervalu I« pomeni
`ContDiffAt` v vsaki točki množice I (`OrdConnected`). `bin α n` je posplošeni binomski koeficient, `pl` funkcija e^{−1/x²} s pl 0 = 0.
Fizikalne količine so realna števila v navedenih enotah; približki so dokazani z mejami.
Ni v Leanu: konvergenca binomske vrste na robu, splošna pravila za vstavljanje, množenje in integriranje vrst iz točke 5 (dokazani so členoma
odvajanje, tudi k-kratno, in vsi uporabljeni primeri), približek pri Arrheniusovi enačbi, Lagrangeova oblika kot posledica integralske po izreku o
povprečni vrednosti (obe obliki sta dokazani vsaka zase), oddaljevanje in nihanje polinomov za ln(1 + x) zunaj (−1, 1] (dokazana je divergenca),
opisi risb, razredi analitičnih funkcij, izrek o polmeru v kompleksni ravnini (dokazan je zgled 1/(1 + x²)), popačenje signala in delovanje
knjižnic, meje v stavku »Na sliki«, kjer se T₁, T₃, T₅ »držijo« sinusa, izpitni cilji in napotki.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.TaylorjevaVrsta

open Real Filter Topology Set
open scoped Nat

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

/-- Lagrangeov ostanek.
pomozno -/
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

/-- Lagrangeov ostanek samo z obstojem odvodov do reda n + 1 (brez zveznosti zadnjega); ξ strogo med a in x.
pomozno -/
theorem formula_sibka {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (hx : a ≠ x) (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ n f t)
    (h' : ∀ t ∈ uIoo a x, DifferentiableAt ℝ (iteratedDeriv n f) t) :
    ∃ ξ ∈ uIoo a x, R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  have hu : UniqueDiffOn ℝ (uIcc a x) := uniqueDiffOn_uIcc hx
  have eq : ∀ t ∈ uIcc a x, iteratedDerivWithin n f (uIcc a x) t = iteratedDeriv n f t := fun t ht =>
    iteratedDerivWithin_eq_iteratedDeriv hu (h t ht) ht
  have nb : ∀ t ∈ uIoo a x, uIcc a x ∈ 𝓝 t := fun t ht =>
    mem_of_superset (isOpen_Ioo.mem_nhds ht) uIoo_subset_uIcc_self
  have ev : ∀ t ∈ uIoo a x, iteratedDerivWithin n f (uIcc a x) =ᶠ[𝓝 t] iteratedDeriv n f := fun t ht =>
    mem_of_superset (nb t ht) eq
  obtain ⟨ξ, h1, h2⟩ := taylor_mean_remainder_lagrange hx (fun t ht => (h t ht).contDiffWithinAt)
    fun t ht => ((h' t ht).congr_of_eventuallyEq (ev t ht)).differentiableWithinAt
  refine ⟨ξ, h1, ?_⟩
  have e : taylorWithinEval f n (uIcc a x) a x = T f a n x := by
    rw [taylor_within_apply]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ (n : WithTop ℕ∞) := by exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.mp hk)
    rw [iteratedDerivWithin_eq_iteratedDeriv hu ((h a left_mem_uIcc).of_le hk') left_mem_uIcc]
    unfold tc; rw [smul_eq_mul]; ring
  have g : iteratedDerivWithin (n + 1) f (uIcc a x) ξ = iteratedDeriv (n + 1) f ξ := by
    rw [iteratedDerivWithin_succ, iteratedDeriv_succ, derivWithin_of_mem_nhds (nb ξ h1), (ev ξ h1).deriv_eq]
  rw [e, g] at h2
  unfold R
  rw [h2]; ring

/-- Isto za poljubna a in x (pri a = x je ostanek 0).
pomozno -/
theorem formula_a {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ n f t)
    (h' : ∀ t ∈ uIoo a x, DifferentiableAt ℝ (iteratedDeriv n f) t) :
    ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ uIoo a x) ∧ R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by
  rcases eq_or_ne a x with rfl | hx
  · refine ⟨a, left_mem_uIcc, fun k => absurd rfl k, ?_⟩
    unfold R T
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by rw [sub_self, zero_pow (Nat.succ_ne_zero k), mul_zero]]
    simp [tc]
  · obtain ⟨ξ, h1, h2⟩ := formula_sibka hx h h'
    exact ⟨ξ, uIoo_subset_uIcc_self h1, fun _ => h1, h2⟩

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
theorem razj {r : ℝ} (hr : 0 ≤ r) {N : ℕ} (hN : 2 * r < N) (j : ℕ) : r ^ (N + j) / (N + j)! ≤ (1 / 2) ^ j * (r ^ N / N !) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have := (raz hr hN (Nat.le_add_right N j)).2
    rw [← add_assoc, pow_succ (1 / 2 : ℝ) j]; linarith

/-- pomozno -/
theorem ocen {f : ℝ → ℝ} {a x M : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) (hM : ∀ t ∈ uIcc a x, |iteratedDeriv (n + 1) f t| ≤ M) :
    |R f a n x| ≤ M * |x - a| ^ (n + 1) / (n + 1)! := by
  obtain ⟨ξ, h1, h2⟩ := lagr h
  have e : R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := by unfold R; linarith
  rw [e, abs_mul, abs_div, abs_pow, Nat.abs_cast, div_mul_eq_mul_div]
  gcongr
  exact hM ξ h1

/-- pomozno -/
theorem omej {f : ℝ → ℝ} {I : Set ℝ} (hI : I.OrdConnected) {M a x : ℝ} (hf : ∀ n : ℕ, ∀ t ∈ I, ContDiffAt ℝ n f t)
    (hM : ∀ n : ℕ, ∀ t ∈ I, |iteratedDeriv n f t| ≤ M) (ha : a ∈ I) (hx : x ∈ I) : Tendsto (fun n => R f a n x) atTop (𝓝 0) := by
  have hs : uIcc a x ⊆ I := hI.uIcc_subset ha hx
  have h1 : ∀ n : ℕ, ‖R f a n x‖ ≤ M * (|x - a| ^ (n + 1) / (n + 1)!) := fun n => by
    rw [Real.norm_eq_abs, ← mul_div_assoc]
    exact ocen (fun t ht => by exact_mod_cast hf (n + 1) t (hs ht)) fun t ht => hM (n + 1) t (hs ht)
  refine squeeze_zero_norm h1 ?_
  simpa using ((tendsto_add_atTop_iff_nat 1).mpr (fakt |x - a|)).const_mul M

/-- Vrsta, ki na |x − a| < r konvergira k f, je njen potenčni razvoj.
pomozno -/
theorem fps {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) :
    HasFPowerSeriesOnBall f (FormalMultilinearSeries.ofScalars ℝ c) a (ENNReal.ofReal r) := by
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

/-- pomozno -/
theorem enol {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) (n : ℕ) :
    iteratedDeriv n f a = n ! * c n := by
  have H := fps hr h
  have h1 := H.factorial_smul 1 n
  rw [FormalMultilinearSeries.ofScalars_apply_eq, one_pow, nsmul_eq_mul, smul_eq_mul, mul_one] at h1
  rw [h1, iteratedDeriv_eq_iteratedFDeriv]

/-- Členoma odvajanje.
pomozno -/
theorem odv {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) {x : ℝ} (hx : |x - a| < r) :
    HasSum (fun n : ℕ => ((n : ℝ) + 1) * c (n + 1) * (x - a) ^ n) (deriv f x) := by
  have hy : x - a ∈ Metric.eball (0 : ℝ) (ENNReal.ofReal r) := by
    rw [Metric.mem_eball, edist_zero_right, ← ofReal_norm]
    exact (ENNReal.ofReal_lt_ofReal_iff hr).2 hx
  have h1 := ((fps hr h).fderiv.hasSum hy).mapL (ContinuousLinearMap.apply ℝ ℝ (1 : ℝ))
  rw [add_sub_cancel] at h1
  simp only [ContinuousLinearMap.apply_apply, fderiv_apply_one_eq_deriv] at h1
  refine h1.congr_fun fun n => ?_
  rw [FormalMultilinearSeries.apply_eq_pow_smul_coeff, smul_apply, FormalMultilinearSeries.derivSeries_coeff_one,
    FormalMultilinearSeries.coeff_ofScalars, nsmul_eq_mul, smul_eq_mul]
  push_cast; ring

/-- k-kratno členoma odvajanje: f⁽ᵏ⁾(x) = ∑_{n ≥ k} n(n − 1)⋯(n − k + 1) cₙ (x − a)ⁿ⁻ᵏ, indeks je zamaknjen za k.
pomozno -/
theorem odvk {f : ℝ → ℝ} {c : ℕ → ℝ} {a r : ℝ} (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) (k : ℕ) :
    ∀ x, |x - a| < r → V0 (fun n => ((n + k).descFactorial k : ℝ) * c (n + k) * (x - a) ^ n) (iteratedDeriv k f x) := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    intro x hx
    rw [iteratedDeriv_succ]
    refine (v0 (odv hr ih hx)).congr fun m => Finset.sum_congr rfl fun n _ => ?_
    beta_reduce
    rw [show n + (k + 1) = n + 1 + k by ring, Nat.descFactorial_succ, Nat.add_sub_cancel]
    push_cast; ring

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
theorem dsin (k : ℕ) : iteratedDeriv (4 * k) sin = sin ∧ iteratedDeriv (4 * k + 1) sin = cos ∧ iteratedDeriv (4 * k + 2) sin = -sin ∧
    iteratedDeriv (4 * k + 3) sin = -cos := by
  have e : (-1 : ℝ → ℝ) ^ (2 * k) = 1 := by rw [pow_mul]; norm_num
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show 4 * k = 2 * (2 * k) by ring, iteratedDeriv_even_sin, e, one_mul]
  · rw [show 4 * k + 1 = 2 * (2 * k) + 1 by ring, iteratedDeriv_odd_sin, e, one_mul]
  · rw [show 4 * k + 2 = 2 * (2 * k + 1) by ring, iteratedDeriv_even_sin, pow_succ, e]; ring
  · rw [show 4 * k + 3 = 2 * (2 * k + 1) + 1 by ring, iteratedDeriv_odd_sin, pow_succ, e]; ring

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

/-- Alternirajoča vrsta: ocena napake.
pomozno -/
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

/-- Absolutna konvergenca vrste za ln(1 + x) znotraj intervala.
pomozno -/
theorem vlogs {x : ℝ} (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n * (x ^ (n + 1) / (n + 1))) (log (1 + x)) := by
  have := (hasSum_pow_div_log_of_abs_lt_one (x := -x) (by rwa [abs_neg])).neg
  rw [neg_neg, sub_neg_eq_add] at this
  refine this.congr_fun fun n => ?_
  rw [neg_pow x (n + 1), pow_succ (-1 : ℝ) n]; ring

/-- Vrsta za ln(1 + x), −1 < x ≤ 1.
pomozno -/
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
theorem padx {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) : Antitone (fun n : ℕ => x ^ (n + 1) / ((n : ℝ) + 1)) ∧ Tendsto (fun n : ℕ => x ^ (n + 1) / ((n : ℝ) + 1)) atTop (𝓝 0) := by
  refine ⟨antitone_nat_of_succ_le fun n => ?_, squeeze_zero (fun n => by positivity) (fun n => ?_) tendsto_one_div_add_atTop_nhds_zero_nat⟩
  · push_cast
    exact div_le_div₀ (by positivity) (pow_le_pow_of_le_one h0 h1 (by omega)) (by positivity) (by linarith)
  · exact div_le_div_of_nonneg_right (pow_le_one₀ h0 h1) (by positivity)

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

/-! Funkcija e^{−1/x²} -/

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

/-- Vsi odvodi e^{−1/x²} so oblike Pₙ(1/x) e^{−1/x²}.
pomozno -/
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

/-! ## Zakaj se tega učimo -/

/-- Meje za eˣ iz delne vsote.
pomozno -/
theorem eoc {x c e : ℝ} (n : ℕ) (hx : |x| ≤ 1) (hn : 0 < n)
    (h : |(∑ m ∈ Finset.range n, x ^ m / m !) - c| + |x| ^ n * (n.succ / (n ! * n)) < e) : |exp x - c| < e := by
  have h1 := Real.exp_bound hx hn
  have := abs_sub_le (exp x) (∑ m ∈ Finset.range n, x ^ m / m !) c
  linarith

/-- ΔU = 5 mV.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#uvod-5
besedilo: »| $5\,\mathrm{mV}$ | $1{,}213\,\mathrm{mA}$ | $1{,}193\,\mathrm{mA}$ |« -/
theorem uvod_5 : |1 * exp (5 / 25.85) - 1.213| < 0.0005 ∧ |1 * (1 + 5 / 25.85) - (1.193 : ℝ)| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [one_mul]
  exact eoc 6 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])

/-- ΔU = 10 mV.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#uvod-10
besedilo: »| $10\,\mathrm{mV}$ | $1{,}472\,\mathrm{mA}$ | $1{,}387\,\mathrm{mA}$ |« -/
theorem uvod_10 : |1 * exp (10 / 25.85) - 1.472| < 0.0005 ∧ |1 * (1 + 10 / 25.85) - (1.387 : ℝ)| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [one_mul]
  exact eoc 8 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])

/-- pomozno -/
theorem u20 : |exp (20 / 25.85) - 2.168| < 0.0005 :=
  eoc 10 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])

/-- ΔU = 20 mV.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#uvod-20
besedilo: »| $20\,\mathrm{mV}$ | $2{,}168\,\mathrm{mA}$ | $1{,}774\,\mathrm{mA}$ |« -/
theorem uvod_20 : |1 * exp (20 / 25.85) - 2.168| < 0.0005 ∧ |1 * (1 + 20 / 25.85) - (1.774 : ℝ)| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [one_mul]; exact u20

/-! ## 1. in 2.: Taylorjeva vrsta in ostanek -/

/-- Taylorjeva formula z Lagrangeovim ostankom: dovolj je, da (n + 1)-vi odvod obstaja (zveznost ni potrebna); ξ je pri a ≠ x strogo vmes.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#formula
besedilo: »Taylorjevo formulo $f(x) = T_n(x) + R_n(x)$ z Lagrangeovim ostankom $R_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x - a)^{n+1}$, $\xi$ med $a$ in $x$.« -/
theorem formula {f : ℝ → ℝ} {a x : ℝ} {n : ℕ} (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ n f t)
    (h' : ∀ t ∈ uIoo a x, DifferentiableAt ℝ (iteratedDeriv n f) t) : f x = T f a n x + R f a n x ∧
    ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ uIoo a x) ∧ R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := 
  ⟨by unfold R; ring, formula_a h h'⟩

example := formula (f := exp) (a := 0) (x := 1) (n := 1) (fun _ _ => Real.contDiff_exp.contDiffAt)
  fun _ _ => ((Real.contDiff_exp (n := 2)).differentiable_iteratedDeriv 1 (by norm_num)).differentiableAt

/-- Taylorjeva vrsta: potenčna vrsta s koeficienti f⁽ⁿ⁾(a)/n!.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta
besedilo: »$$T(x) = \sum_{n=0}^{\infty} \frac{f^{(n)}(a)}{n!}(x - a)^n.$$« -/
theorem vrsta (f : ℝ → ℝ) (a x S : ℝ) : V0 (fun n => tc f a n * (x - a) ^ n) S ↔ V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) S := by
  unfold tc; exact Iff.rfl

/-- Maclaurinova vrsta; delne vsote so Taylorjevi polinomi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#maclaurin
besedilo: »Pri $a = 0$ ji pravimo **Maclaurinova vrsta**. Delne vsote Taylorjeve vrste so ravno Taylorjevi polinomi $T_n$.« -/
theorem maclaurin (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) : ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f a / k ! * (x - a) ^ k = T f a n x ∧
    T f 0 n x = ∑ k ∈ Finset.range (n + 1), iteratedDeriv k f 0 / k ! * x ^ k := by
  unfold T tc; exact ⟨rfl, by simp only [sub_zero]⟩

/-- pomozno -/
theorem dkub (n : ℕ) (x : ℝ) : iteratedDeriv n (fun x : ℝ => x ^ 3) x = (Nat.descFactorial 3 n : ℕ) * x ^ (3 - n) := by
  rw [iteratedDeriv_pow]

/-- Taylorjeva vrsta funkcije x³ okoli 1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-kub
besedilo: »*Preizkus:* kakšna je Taylorjeva vrsta funkcije $f(x) = x^3$ okoli $a = 1$? (Ker je $f(1) = 1$, $f'(1) = 3$, $f''(1) = 6$, $f'''(1) = 6$ in višji odvodi nič, je vrsta končna: $1 + 3(x - 1) + 3(x - 1)^2 + (x - 1)^3$.)« -/
theorem preizkus_kub (x : ℝ) : (1 : ℝ) ^ 3 = 1 ∧ iteratedDeriv 1 (fun x : ℝ => x ^ 3) 1 = 3 ∧ iteratedDeriv 2 (fun x : ℝ => x ^ 3) 1 = 6 ∧
    iteratedDeriv 3 (fun x : ℝ => x ^ 3) 1 = 6 ∧ (∀ n > 3, iteratedDeriv n (fun x : ℝ => x ^ 3) 1 = 0) ∧
    T (fun x => x ^ 3) 1 3 x = 1 + 3 * (x - 1) + 3 * (x - 1) ^ 2 + (x - 1) ^ 3 ∧ 1 + 3 * (x - 1) + 3 * (x - 1) ^ 2 + (x - 1) ^ 3 = x ^ 3 := by
  refine ⟨by norm_num, ?_, ?_, ?_, fun n hn => ?_, ?_, by ring⟩
  · rw [dkub]; norm_num [Nat.descFactorial]
  · rw [dkub]; norm_num [Nat.descFactorial]
  · rw [dkub]; norm_num [Nat.descFactorial]
  · rw [dkub, Nat.descFactorial_eq_zero_iff_lt.mpr hn]; norm_num
  · unfold T tc
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, dkub]
    norm_num [Nat.descFactorial, Nat.factorial]

example := (preizkus_kub 1).2.2.2.2.1 4 (by norm_num)

/-- Vrsta konvergira k f(x) natanko tedaj, ko gre ostanek proti 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#izrek-ostanek
besedilo: »**Izrek.** Naj ima $f$ odvode vseh redov na intervalu $I$, ki vsebuje $a$, in naj bo $x \in I$. Taylorjeva vrsta v točki $x$ konvergira k $f(x)$ natanko tedaj, ko je $\lim_{n \to \infty} R_n(x) = 0$.« -/
theorem izrek_ostanek (f : ℝ → ℝ) (I : Set ℝ) (a x : ℝ) (_hf : ∀ n : ℕ, ∀ t ∈ I, ContDiffAt ℝ n f t) (_ha : a ∈ I) (_hx : x ∈ I) :
    V0 (fun n => tc f a n * (x - a) ^ n) (f x) ↔ Tendsto (fun n => R f a n x) atTop (𝓝 0) := vr

example := izrek_ostanek exp univ 0 1 (fun _ _ _ => Real.contDiff_exp.contDiffAt) trivial trivial

/-- Dokaz: Tₙ = f − Rₙ.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#izrek-ostanek-dokaz
besedilo: »**Dokaz.** Po Taylorjevi formuli je $T_n(x) = f(x) - R_n(x)$. Delne vsote $T_n(x)$ zato konvergirajo proti $f(x)$ natanko tedaj, ko gre $R_n(x)$ proti $0$. $\square$« -/
theorem izrek_ostanek_dokaz (f : ℝ → ℝ) (a x : ℝ) : (∀ n, T f a n x = f x - R f a n x) ∧
    (Tendsto (fun n => T f a n x) atTop (𝓝 (f x)) ↔ Tendsto (fun n => R f a n x) atTop (𝓝 0)) := by
  refine ⟨fun n => by unfold R; ring, ?_⟩
  unfold R
  constructor
  · intro h; simpa using tendsto_const_nhds (x := f x) |>.sub h
  · intro h; simpa using tendsto_const_nhds (x := f x) |>.sub h

/-- Omejeni odvodi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#omejeni-odvodi
besedilo: »**Izrek (omejeni odvodi).** Če obstaja konstanta $M$, da je $|f^{(n)}(t)| \le M$ za vse $n$ in vse $t \in I$, potem je $f$ na $I$ enaka svoji Taylorjevi vrsti okoli $a$.« -/
theorem omejeni_odvodi (f : ℝ → ℝ) (I : Set ℝ) (hI : I.OrdConnected) (a : ℝ) (ha : a ∈ I) (hf : ∀ n : ℕ, ∀ t ∈ I, ContDiffAt ℝ n f t)
    (hM : ∃ M, ∀ n : ℕ, ∀ t ∈ I, |iteratedDeriv n f t| ≤ M) : ∀ x ∈ I, V0 (fun n => tc f a n * (x - a) ^ n) (f x) := by
  obtain ⟨M, hM⟩ := hM
  exact fun x hx => vr.mpr (omej hI hf hM ha hx)

example := omejeni_odvodi sin univ ordConnected_univ 0 trivial (fun _ _ _ => Real.contDiff_sin.contDiffAt) ⟨1, fun n t _ => Real.abs_iteratedDeriv_sin_le_one n t⟩

/-- Dokaz izreka o omejenih odvodih.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#omejeni-odvodi-dokaz
besedilo: »**Dokaz.** Iz Lagrangeove oblike je $|R_n(x)| \le \frac{M\,|x - a|^{n+1}}{(n+1)!}$. Pokažimo, da za vsak $r \ge 0$ velja $\frac{r^n}{n!} \to 0$. Za $n \ge N > 2r$ je $\frac{r^{n+1}}{(n+1)!} = \frac{r^n}{n!} \cdot \frac{r}{n+1} \le \frac12 \cdot \frac{r^n}{n!}$, zato se člen od $N$ naprej pri vsakem koraku vsaj razpolovi in gre proti $0$. Z $r = |x - a|$ dobimo $R_n(x) \to 0$. $\square$« -/
theorem omejeni_odvodi_dokaz : (∀ (f : ℝ → ℝ) (a x M : ℝ) (n : ℕ), (∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) →
      (∀ t ∈ uIcc a x, |iteratedDeriv (n + 1) f t| ≤ M) → |R f a n x| ≤ M * |x - a| ^ (n + 1) / (n + 1)!) ∧
    (∀ r : ℝ, 0 ≤ r → Tendsto (fun n : ℕ => r ^ n / n !) atTop (𝓝 0)) ∧
    (∀ (r : ℝ) (N n : ℕ), 0 ≤ r → 2 * r < N → N ≤ n → r ^ (n + 1) / (n + 1)! = r ^ n / n ! * (r / (n + 1)) ∧
      r ^ (n + 1) / (n + 1)! ≤ 1 / 2 * (r ^ n / n !)) ∧
    ∀ (f : ℝ → ℝ) (I : Set ℝ) (M a x : ℝ), I.OrdConnected → (∀ n : ℕ, ∀ t ∈ I, ContDiffAt ℝ n f t) → (∀ n : ℕ, ∀ t ∈ I, |iteratedDeriv n f t| ≤ M) →
      a ∈ I → x ∈ I → Tendsto (fun n => R f a n x) atTop (𝓝 0) :=
  ⟨fun _ _ _ _ _ => ocen, fun r _ => fakt r, fun _ _ _ hr hN hn => raz hr hN hn, fun _ _ _ _ _ hI hf hM ha hx => omej hI hf hM ha hx⟩

example := omejeni_odvodi_dokaz.1 sin 0 1 1 0 (fun _ _ => Real.contDiff_sin.contDiffAt) fun t _ => Real.abs_iteratedDeriv_sin_le_one 1 t
example := omejeni_odvodi_dokaz.2.1 1 zero_le_one
example := omejeni_odvodi_dokaz.2.2.1 1 3 3 zero_le_one (by norm_num) le_rfl
example := omejeni_odvodi_dokaz.2.2.2 sin univ 1 0 1 ordConnected_univ (fun _ _ _ => Real.contDiff_sin.contDiffAt)
  (fun n t _ => Real.abs_iteratedDeriv_sin_le_one n t) trivial trivial

/-- pomozno -/
theorem tcpl (n : ℕ) : tc pl 0 n = 0 := by unfold tc; rw [plz, zero_div]

/-- pomozno -/
theorem vpl (x : ℝ) : V0 (fun n => tc pl 0 n * x ^ n) 0 := by simp [V0, tcpl]

/-- Funkcija e^{−1/x²}: vrsta konvergira povsod, a k 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#protiprimer
besedilo: »Funkcija $f(x) = \mathrm{e}^{-1/x^2}$ (in $f(0) = 0$) ima v $0$ vse odvode enake $0$, zato je njena Maclaurinova vrsta enaka $0$ za vsak $x$, funkcija pa je za $x \ne 0$ pozitivna. Vrsta konvergira povsod, a k napačni funkciji.« -/
theorem protiprimer : (∀ x : ℝ, x ≠ 0 → pl x = exp (-1 / x ^ 2)) ∧ pl 0 = 0 ∧ (∀ n : ℕ, ContDiff ℝ n pl ∧ iteratedDeriv n pl 0 = 0) ∧
    (∀ x : ℝ, V0 (fun n => tc pl 0 n * x ^ n) 0) ∧
    ∀ x : ℝ, x ≠ 0 → 0 < pl x :=
  ⟨fun x hx => by unfold pl; rw [ite_eq_right hx], by simp [pl], fun n => ⟨plg' n, plz n⟩, vpl, fun _ => plpos⟩

example := protiprimer.1 1 one_ne_zero
example := protiprimer.2.2.2.2 1 one_ne_zero

/-- pomozno -/
theorem osin (x : ℝ) (n : ℕ) : |R sin 0 n x| ≤ |x| ^ (n + 1) / (n + 1)! := by
  simpa using ocen (f := sin) (a := 0) (x := x) (M := 1) (n := n) (fun _ _ => Real.contDiff_sin.contDiffAt)
    fun t _ => Real.abs_iteratedDeriv_sin_le_one (n + 1) t

/-- Sinus je enak svoji vrsti za vsak x.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#premisli-sinus
besedilo: »Vsi odvodi so po absolutni vrednosti največ $1$ na vsej realni osi, zato lahko vzamemo $M = 1$ in poljubno velik interval $I$. Ocena $|R_n(x)| \le \frac{|x|^{n+1}}{(n+1)!}$ gre proti $0$ za vsak $x$, ker fakulteta raste hitreje od vsake potence.« -/
theorem premisli_sinus (x : ℝ) : (∀ (n : ℕ) (t : ℝ), |iteratedDeriv n sin t| ≤ 1) ∧ (∀ n : ℕ, |R sin 0 n x| ≤ |x| ^ (n + 1) / (n + 1)!) ∧
    Tendsto (fun n : ℕ => |x| ^ (n + 1) / (n + 1)!) atTop (𝓝 0) ∧ V0 (fun n => tc sin 0 n * (x - 0) ^ n) (sin x) := by
  have h := (tendsto_add_atTop_iff_nat 1).mpr (fakt |x|)
  exact ⟨Real.abs_iteratedDeriv_sin_le_one, osin x, h, vr.mpr (squeeze_zero_norm (fun n => osin x n) h)⟩

/-! ## 3. in 4.: e^x, sin x, cos x -/

/-- Odvodi in meja na [−r, r].
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#eksponentna
besedilo: »**3. Eksponentna funkcija.** Za $f(x) = \mathrm{e}^x$ je $f^{(n)}(x) = \mathrm{e}^x$ in $f^{(n)}(0) = 1$. Na intervalu $[-r, r]$ so vsi odvodi omejeni z $M = \mathrm{e}^r$, zato po izreku iz točke 2 velja za **vsak** realni $x$:« -/
theorem eksponentna (r : ℝ) : (∀ (n : ℕ) (x : ℝ), iteratedDeriv n exp x = exp x) ∧ (∀ n : ℕ, iteratedDeriv n exp 0 = 1) ∧
    (∀ n : ℕ, ∀ t ∈ Icc (-r) r, |iteratedDeriv n exp t| ≤ exp r) ∧ ∀ x : ℝ, V0 (fun n => tc exp 0 n * (x - 0) ^ n) (exp x) := by
  refine ⟨dexp, fun n => by rw [dexp, exp_zero], fun n t ht => by rw [dexp, abs_of_pos (exp_pos t)]; exact exp_le_exp.mpr ht.2, fun x => ?_⟩
  refine (v0 (vexp x)).congr fun n => Finset.sum_congr rfl fun k _ => ?_
  beta_reduce; unfold tc; rw [dexp, exp_zero, sub_zero]; ring

example := (eksponentna 1).2.2.1 0 0 (by norm_num)

/-- Vrsta za eˣ.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta-exp
besedilo: »$$\mathrm{e}^x = \sum_{n=0}^{\infty} \frac{x^n}{n!} = 1 + x + \frac{x^2}{2!} + \frac{x^3}{3!} + \dots$$« -/
theorem vrsta_exp (x : ℝ) : HasSum (fun n : ℕ => x ^ n / n !) (exp x) ∧ ∑ n ∈ Finset.range 4, x ^ n / n ! = 1 + x + x ^ 2 / 2 ! + x ^ 3 / 3 ! := by
  refine ⟨vexp x, ?_⟩
  simp [Finset.sum_range_succ]

/-- Pri x > 0 vsak nov člen vrste za eˣ zmanjša napako, delne vsote gredo proti eˣ.
pomozno -/
theorem dioda_vsak (x : ℝ) (hx : 0 < x) : StrictAnti (fun n => |exp x - ∑ k ∈ Finset.range n, x ^ k / (k !)|) ∧
    Tendsto (fun n => ∑ k ∈ Finset.range n, x ^ k / k !) atTop (𝓝 (exp x)) := by
  have p : ∀ k : ℕ, 0 < x ^ k / k ! := fun k => by positivity
  refine ⟨strictAnti_nat_of_succ_lt fun n => ?_, v0 (vexp x)⟩
  rw [abs_of_nonneg (sub_nonneg.2 (Real.sum_le_exp_of_nonneg hx.le _)), abs_of_nonneg (sub_nonneg.2 (Real.sum_le_exp_of_nonneg hx.le _)),
    Finset.sum_range_succ]
  linarith [p n]

example := dioda_vsak 1 one_pos

/-- Dioda: 1,774; 2,073; 2,150 proti 2,168; vsak nov člen zmanjša napako.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#dioda
besedilo: »Zdaj razumemo tabelo z diodo: $I = I_0\,\mathrm{e}^{x}$ z $x = \Delta U / U_T$. Pri $\Delta U = 20\,\mathrm{mV}$ je $x \approx 0{,}774$; tangenta upošteva le $1 + x$, prvi izpuščeni člen $\frac{x^2}{2} \approx 0{,}30$ pa sploh ni majhen. Z vsakim novim členom se napoved približa meritvi: $1{,}774$; $2{,}073$; $2{,}150$ in naprej proti $2{,}168\,\mathrm{mA}$.« -/
theorem dioda : |20 / 25.85 - (0.774 : ℝ)| < 0.0005 ∧ |(20 / 25.85) ^ 2 / 2 - (0.30 : ℝ)| < 0.005 ∧ |1 + 20 / 25.85 - (1.774 : ℝ)| < 0.0005 ∧
    |1 + 20 / 25.85 + (20 / 25.85) ^ 2 / 2 - (2.073 : ℝ)| < 0.0005 ∧ |1 + 20 / 25.85 + (20 / 25.85) ^ 2 / 2 + (20 / 25.85) ^ 3 / 6 - (2.150 : ℝ)| < 0.0005 ∧
    |exp (20 / 25.85) - 2.168| < 0.0005 ∧ StrictAnti (fun n => |exp (20 / 25.85) - ∑ k ∈ Finset.range n, (20 / 25.85 : ℝ) ^ k / (k !)|) ∧
    Tendsto (fun n => ∑ k ∈ Finset.range n, (20 / 25.85 : ℝ) ^ k / k !) atTop (𝓝 (exp (20 / 25.85))) :=
  ⟨by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], u20, dioda_vsak _ (by norm_num)⟩

/-- ∑ 2ⁿ/n! = e².
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-e2
besedilo: »*Preizkus:* kolikšna je vsota $\sum_{n=0}^{\infty} \frac{2^n}{n!}$? (To je vrsta za $\mathrm{e}^x$ pri $x = 2$, torej $\mathrm{e}^2 \approx 7{,}389$.)« -/
theorem preizkus_e2 : HasSum (fun n : ℕ => (2 : ℝ) ^ n / n !) (exp 2) ∧ |exp 2 - 7.389| < 0.0005 := by
  refine ⟨vexp 2, ?_⟩
  have h1 := exp_one_gt_d9
  have h2 := exp_one_lt_d9
  have h3 : exp 2 = exp 1 * exp 1 := by rw [← exp_add]; norm_num
  rw [h3, abs_lt]; constructor <;> nlinarith

/-- Odvodi sinusa.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#sinus-odvodi
besedilo: »Odvodi sinusa se ponavljajo s periodo $4$: $\sin$, $\cos$, $-\sin$, $-\cos$. V $0$ dajo zaporedje $0, 1, 0, -1, 0, 1, \dots$« -/
theorem sinus_odvodi (k : ℕ) : (iteratedDeriv (4 * k) sin = sin ∧ iteratedDeriv (4 * k + 1) sin = cos ∧ iteratedDeriv (4 * k + 2) sin = -sin ∧
    iteratedDeriv (4 * k + 3) sin = -cos) ∧ iteratedDeriv (4 * k) sin 0 = 0 ∧ iteratedDeriv (4 * k + 1) sin 0 = 1 ∧ iteratedDeriv (4 * k + 2) sin 0 = 0 ∧
    iteratedDeriv (4 * k + 3) sin 0 = -1 := by
  obtain ⟨a, b, c, d⟩ := dsin k
  exact ⟨⟨a, b, c, d⟩, by rw [a, sin_zero], by rw [b, cos_zero], by rw [c]; simp, by rw [d]; simp⟩

/-- Vrsta za sinus.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta-sinus
besedilo: »$$\sin x = \sum_{k=0}^{\infty} \frac{(-1)^k x^{2k+1}}{(2k+1)!} = x - \frac{x^3}{3!} + \frac{x^5}{5!} - \dots$$« -/
theorem vrsta_sinus (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)!) (sin x) ∧
    ∑ k ∈ Finset.range 3, (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)! = x - x ^ 3 / 3 ! + x ^ 5 / 5 ! := by
  refine ⟨Real.hasSum_sin x, ?_⟩
  simp [Finset.sum_range_succ]; ring

/-- Vrsta za kosinus.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta-kosinus
besedilo: »$$\cos x = \sum_{k=0}^{\infty} \frac{(-1)^k x^{2k}}{(2k)!} = 1 - \frac{x^2}{2!} + \frac{x^4}{4!} - \dots$$« -/
theorem vrsta_kosinus (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / (2 * k)!) (cos x) ∧
    ∑ k ∈ Finset.range 3, (-1) ^ k * x ^ (2 * k) / (2 * k)! = 1 - x ^ 2 / 2 ! + x ^ 4 / 4 ! := by
  refine ⟨Real.hasSum_cos x, ?_⟩
  simp [Finset.sum_range_succ]; ring

/-- Lihost, sodost in členoma odvajana vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#sinus-lih
besedilo: »Sinus je lih in ima le lihe potence, kosinus je sod in ima le sode. Členoma odvajana vrsta za $\sin x$ je natanko vrsta za $\cos x$, kot mora biti.« -/
theorem sinus_lih : (∀ x : ℝ, sin (-x) = -sin x ∧ cos (-x) = cos x) ∧ (∀ k : ℕ, iteratedDeriv (2 * k) sin 0 = 0 ∧ iteratedDeriv (2 * k + 1) cos 0 = 0) ∧
    ∀ (k : ℕ) (x : ℝ), HasDerivAt (fun x : ℝ => (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)!) ((-1) ^ k * x ^ (2 * k) / (2 * k)!) x := by
  refine ⟨fun x => ⟨sin_neg x, cos_neg x⟩, fun k => ⟨by rw [iteratedDeriv_even_sin]; simp, by rw [iteratedDeriv_odd_cos]; simp⟩, fun k x => ?_⟩
  refine (((hasDerivAt_pow (2 * k + 1) x).const_mul ((-1 : ℝ) ^ k)).div_const _).congr_deriv ?_
  rw [Nat.factorial_succ, Nat.add_sub_cancel]; push_cast; field_simp

/-- sin 1 po dveh členih.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-sin1
besedilo: »*Preizkus:* koliko je $\sin 1$ po prvih dveh členih? ($1 - \frac16 \approx 0{,}8333$; prava vrednost je $0{,}8415$, tretji člen $\frac{1}{120}$ popravi skoraj vso razliko.)« -/
theorem preizkus_sin1 : |1 - 1 / 6 - (0.8333 : ℝ)| < 0.00005 ∧ |sin 1 - 0.8415| < 0.00005 ∧ |sin 1 - (1 - 1 / 6 + 1 / 120)| < 0.0003 := by
  have ha : Antitone fun k : ℕ => 1 / ((2 * k + 1)! : ℝ) := antitone_nat_of_succ_le fun n =>
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.factorial_le (by omega))
  have h0 : Tendsto (fun k : ℕ => 1 / ((2 * k + 1)! : ℝ)) atTop (𝓝 0) := by
    have := (fakt 1).comp (tendsto_atTop_mono (fun k : ℕ => (by omega : k ≤ 2 * k + 1)) tendsto_id)
    exact this.congr fun k => by simp only [Function.comp, one_pow]
  have h1 := abs_le.mp (leib ha h0 (S := sin 1) (by simpa [div_eq_mul_inv] using v0 (Real.hasSum_sin 1)) 4)
  norm_num [Finset.sum_range_succ, Nat.factorial] at h1
  refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [h1.1, h1.2]

/-! ## 5. Enoličnost -/

/-- Enoličnost razvoja.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#enolicnost
besedilo: »**Izrek (enoličnost).** Če je $f(x) = \sum_{n=0}^{\infty} c_n (x - a)^n$ za vse $x$ z $|x - a| < R$, kjer je $R > 0$, potem je $c_n = \frac{f^{(n)}(a)}{n!}$ za vsak $n$. Vsaka potenčna vrsta, ki predstavlja $f$ okoli $a$, je torej njena Taylorjeva vrsta.« -/
theorem enolicnost (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ) (hr : r > 0) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) :
    (∀ n, c n = iteratedDeriv n f a / n !) ∧ ∀ n, c n = tc f a n := by
  have h1 : ∀ n, c n = iteratedDeriv n f a / n ! := fun n => by rw [enol hr h n]; field_simp
  exact ⟨h1, fun n => by rw [h1]; rfl⟩

example := enolicnost exp (fun n => 1 / n !) 0 1 one_pos fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)

/-- pomozno -/
theorem clen (c : ℝ) (a x : ℝ) (n k : ℕ) : iteratedDeriv k (fun x => c * (x - a) ^ n) x = c * ((n.descFactorial k : ℕ) * (x - a) ^ (n - k)) := by
  rw [iteratedDeriv_const_mul_field, iteratedDeriv_comp_sub_const (f := fun y => y ^ n)]
  beta_reduce
  rw [iteratedDeriv_pow]

/-- Dokaz enoličnosti: k-kratno členoma odvajanje (vsota po n ≥ k je zapisana z indeksom n + k), k-ti odvod člena in vrednost v a.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#enolicnost-dokaz
besedilo: »Znotraj konvergenčnega intervala smemo potenčno vrsto členoma odvajati. Po $k$-kratnem odvajanju je $f^{(k)}(x) = \sum_{n \ge k} n(n-1)\cdots(n-k+1)\,c_n (x - a)^{n-k}$. Pri $x = a$ ostane samo člen $n = k$, zato je $f^{(k)}(a) = k!\,c_k$.« -/
theorem enolicnost_dokaz (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ) (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) (k : ℕ) :
    (∀ x, |x - a| < r → V0 (fun n => ((n + k).descFactorial k : ℝ) * c (n + k) * (x - a) ^ n) (iteratedDeriv k f x)) ∧
    (∀ n x, iteratedDeriv k (fun x => c n * (x - a) ^ n) x = c n * ((n.descFactorial k : ℕ) * (x - a) ^ (n - k))) ∧
    (∀ n, n ≠ k → iteratedDeriv k (fun x => c n * (x - a) ^ n) a = 0) ∧ iteratedDeriv k (fun x => c k * (x - a) ^ k) a = k ! * c k ∧
    iteratedDeriv k f a = k ! * c k := by
  refine ⟨odvk hr h k, fun n x => clen _ _ _ _ _, fun n hn => ?_, ?_, enol hr h k⟩
  · rw [clen, sub_self]
    rcases lt_or_gt_of_ne hn with h' | h'
    · rw [Nat.descFactorial_eq_zero_iff_lt.mpr h']; simp
    · rw [zero_pow (by omega)]; simp
  · rw [clen, Nat.descFactorial_self]; simp [mul_comm]

example := enolicnost_dokaz exp (fun n => 1 / n !) 0 1 one_pos (fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)) 2
example := (enolicnost_dokaz exp (fun n => 1 / n !) 0 1 one_pos (fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)) 2).1 (1 / 2) (by norm_num [abs_lt])
example := (enolicnost_dokaz exp (fun n => 1 / n !) 0 1 one_pos (fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)) 2).2.2.1 1 (by norm_num)

/-- Vrsta z redkimi členi kot potenčna vrsta.
pomozno -/
theorem redka {d : ℕ → ℝ} {m s : ℕ} (hs : s < m) {x S : ℝ} (h : HasSum (fun k => d k * x ^ (m * k + s)) S) :
    HasSum (fun n => (if n % m = s then d (n / m) else 0) * x ^ n) S := by
  have hm : 0 < m := by omega
  have e1 : ∀ k, (m * k + s) % m = s := fun k => by rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hs]
  have e2 : ∀ k, (m * k + s) / m = k := fun k => by rw [Nat.mul_add_div hm, Nat.div_eq_of_lt hs, add_zero]
  refine (Function.Injective.hasSum_iff (g := fun k => m * k + s) (fun a b hab => ?_) fun n hn => ?_).mp ?_
  · have := congrArg (· / m) hab
    simpa only [e2] using this
  · have : n % m ≠ s := fun e => hn ⟨n / m, by simp only; rw [← e]; exact Nat.div_add_mod n m⟩
    rw [ite_eq_right this, zero_mul]
  · refine h.congr_fun fun k => ?_
    simp only [Function.comp, e1, e2, ite_true]

/-- pomozno -/
theorem vgauss (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k / k ! * x ^ (2 * k + 0)) (exp (-x ^ 2)) := by
  refine (vexp (-x ^ 2)).congr_fun fun k => ?_
  rw [neg_pow (x ^ 2), ← pow_mul, add_zero]; ring

/-- pomozno -/
theorem gauss6 : iteratedDeriv 6 (fun x => exp (-x ^ 2)) 0 = -120 := by
  rw [enol0 one_pos (fun x _ => redka two_pos (vgauss x)) 6]
  norm_num [Nat.factorial]

/-- Vstavljanje u = −x².
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#gauss-uvod
besedilo: »iz vrste za $\mathrm{e}^u$ z $u = -x^2$ dobimo« -/
theorem gauss_uvod (x : ℝ) : HasSum (fun n : ℕ => (-x ^ 2) ^ n / n !) (exp (-x ^ 2)) := vexp _

/-- Vrsta za e^{−x²}.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#gauss
besedilo: »$$\mathrm{e}^{-x^2} = 1 - x^2 + \frac{x^4}{2!} - \frac{x^6}{3!} + \dots$$« -/
theorem gauss (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / k !) (exp (-x ^ 2)) ∧
    ∑ k ∈ Finset.range 4, (-1) ^ k * x ^ (2 * k) / k ! = 1 - x ^ 2 + (x ^ 4 / 2 !) - x ^ 6 / 3 ! := by
  refine ⟨(vgauss x).congr_fun fun k => by rw [add_zero]; ring, ?_⟩
  simp [Finset.sum_range_succ]; ring

/-- Šesti odvod v 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#gauss-odvod
besedilo: »pri $x^6$ je koeficient $-\frac16$, zato je šesti odvod $\mathrm{e}^{-x^2}$ v $0$ enak $6! \cdot \left(-\frac16\right) = -120$.« -/
theorem gauss_odvod : (-1 : ℝ) ^ 3 / 3 ! = -1 / 6 ∧ iteratedDeriv 6 (fun x => exp (-x ^ 2)) 0 = 6 ! * (-1 / 6) ∧ (6 ! : ℝ) * (-1 / 6) = -120 := by
  have h : (6 ! : ℝ) * (-1 / 6) = -120 := by norm_num [Nat.factorial]
  exact ⟨by norm_num [Nat.factorial], by rw [h, gauss6], h⟩

/-- pomozno -/
theorem vgeo {x : ℝ} (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n * x ^ n) (1 / (1 + x)) := by
  have := hasSum_geometric_of_abs_lt_one (r := -x) (by rwa [abs_neg])
  rw [sub_neg_eq_add, ← one_div] at this
  exact this.congr_fun fun n => by rw [neg_pow x n]

/-- Razvoj 1/(1 + x).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-geometrijska
besedilo: »*Preizkus:* kakšen je razvoj $\frac{1}{1 + x}$? (Geometrijska vrsta s količnikom $-x$: $1 - x + x^2 - x^3 + \dots$ za $|x| < 1$.)« -/
theorem preizkus_geometrijska (x : ℝ) (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n * x ^ n) (1 / (1 + x)) ∧
    ∑ n ∈ Finset.range 4, (-1) ^ n * x ^ n = 1 - x + x ^ 2 - x ^ 3 := by
  refine ⟨vgeo hx, ?_⟩
  simp [Finset.sum_range_succ]; ring

example := preizkus_geometrijska 0 (by norm_num)

/-! ## 6. Logaritem -/

/-- Geometrijska vrsta in njen integral.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#logaritem-integral
besedilo: »**6. Logaritem.** Za $|t| < 1$ je $\frac{1}{1 + t} = \sum_{n=0}^{\infty} (-1)^n t^n$. Integriramo od $0$ do $x$ členoma (to smemo znotraj konvergenčnega intervala):« -/
theorem logaritem_integral (x : ℝ) (hx : |x| < 1) : (∀ t : ℝ, |t| < 1 → HasSum (fun n : ℕ => (-1) ^ n * t ^ n) (1 / (1 + t))) ∧
    (∫ t in (0 : ℝ)..x, 1 / (1 + t)) = log (1 + x) ∧ (∀ n : ℕ, ∫ t in (0 : ℝ)..x, (-1) ^ n * t ^ n = (-1) ^ n * (x ^ (n + 1) / (n + 1))) ∧
    HasSum (fun n : ℕ => ∫ t in (0 : ℝ)..x, (-1) ^ n * t ^ n) (∫ t in (0 : ℝ)..x, 1 / (1 + t)) := by
  have h0 := abs_lt.mp hx
  have h1 : (∫ t in (0 : ℝ)..x, 1 / (1 + t)) = log (1 + x) := by
    have := intervalIntegral.integral_comp_add_left (a := 0) (b := x) (fun x : ℝ => 1 / x) 1
    rw [this, integral_one_div_of_pos (by norm_num) (by linarith)]; norm_num
  have h2 : ∀ n : ℕ, ∫ t in (0 : ℝ)..x, (-1) ^ n * t ^ n = (-1) ^ n * (x ^ (n + 1) / (n + 1)) := fun n => by
    rw [intervalIntegral.integral_const_mul, integral_pow]; simp
  refine ⟨fun t => vgeo, h1, h2, ?_⟩
  simp only [h1, h2]; exact vlogs hx

example := logaritem_integral 0 (by norm_num)
example := (logaritem_integral 0 (by norm_num)).1 0 (by norm_num)

/-- pomozno -/
theorem lgob (x : ℝ) (n : ℕ) : (-1) ^ (n + 1 + 1) * x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) = (-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1)) := by
  rw [pow_succ (-1 : ℝ) (n + 1), pow_succ (-1 : ℝ) n]; push_cast; ring

/-- Vrsta za ln(1 + x) (seštevamo od n = 1).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta-ln
besedilo: »$$\ln(1 + x) = \sum_{n=1}^{\infty} \frac{(-1)^{n+1} x^n}{n} = x - \frac{x^2}{2} + \frac{x^3}{3} - \dots$$« -/
theorem vrsta_ln (x : ℝ) (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ (n + 1 + 1) * x ^ (n + 1) / ((n + 1 : ℕ) : ℝ)) (log (1 + x)) ∧
    ∑ n ∈ Finset.range 3, (-1) ^ (n + 1 + 1) * x ^ (n + 1) / ((n + 1 : ℕ) : ℝ) = x - x ^ 2 / 2 + x ^ 3 / 3 := by
  refine ⟨(vlogs hx).congr_fun (lgob x), ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring

example := vrsta_ln 0 (by norm_num)

/-- Polmer 1; v −1 vrsta divergira, v 1 konvergira.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#logaritem-rob
besedilo: »Konvergenčni polmer je $R = 1$. V robni točki $x = -1$ dobimo $-\sum \frac1n$, ki divergira. V $x = 1$ vrsta po Leibnizu konvergira, a ali k $\ln 2$? To dokažemo neposredno. Iz vsote geometrijske vrste je« -/
theorem logaritem_rob : (∀ x : ℝ, |x| < 1 → K0 fun n => (-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1))) ∧
    (∀ x : ℝ, 1 < |x| → ¬ K0 fun n => (-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1))) ∧
    (∀ n : ℕ, (-1 : ℝ) ^ n * ((-1) ^ (n + 1) / ((n : ℝ) + 1)) = -(1 / ((n : ℝ) + 1))) ∧ (¬ K0 fun n => (-1 : ℝ) ^ n * ((-1) ^ (n + 1) / ((n : ℝ) + 1))) ∧
    K0 fun n => (-1 : ℝ) ^ n * (1 ^ (n + 1) / ((n : ℝ) + 1)) := by
  have e : ∀ n : ℕ, (-1 : ℝ) ^ n * ((-1) ^ (n + 1) / ((n : ℝ) + 1)) = -(1 / ((n : ℝ) + 1)) := fun n => by
    have : (-1 : ℝ) ^ n * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
    rw [pow_succ]; linear_combination (-1 / ((n : ℝ) + 1)) * this
  refine ⟨fun x hx => ⟨_, v0 (vlogs hx)⟩, fun x => logd, e, fun h => harm ?_, _, vlog (by norm_num) le_rfl⟩
  simp only [e] at h
  simpa using neg0 h

example := logaritem_rob.1 0 (by norm_num)
example := logaritem_rob.2.1 2 (by norm_num)

/-- Končna geometrijska vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#geometrijska-ostanek
besedilo: »$$\frac{1}{1 + t} = \sum_{n=0}^{N} (-t)^n + \frac{(-t)^{N+1}}{1 + t}.$$« -/
theorem geometrijska_ostanek (t : ℝ) (ht : t ≠ -1) (N : ℕ) : 1 / (1 + t) = ∑ n ∈ Finset.range (N + 1), (-t) ^ n + (-t) ^ (N + 1) / (1 + t) := by
  have g := geom_sum_mul (-t) (N + 1)
  have h : 1 + t ≠ 0 := fun h => ht (by linarith)
  rw [div_eq_iff h, add_mul, div_mul_cancel₀ _ h]
  linear_combination g

example := geometrijska_ostanek 1 (by norm_num) 1

/-- Ocena integrala ostanka in razvoj na (−1, 1].
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#logaritem-ostanek
besedilo: »Integral zadnjega člena od $0$ do $1$ je po absolutni vrednosti največ $\int_0^1 t^{N+1}\,\mathrm{d}t = \frac{1}{N+2} \to 0$. Torej velja razvoj na intervalu $(-1, 1]$ in« -/
theorem logaritem_ostanek : (∀ N : ℕ, |∫ t in (0 : ℝ)..1, (-t) ^ (N + 1) / (1 + t)| ≤ ∫ t in (0 : ℝ)..1, t ^ (N + 1)) ∧
    (∀ N : ℕ, ∫ t in (0 : ℝ)..1, t ^ (N + 1) = 1 / ((N : ℝ) + 2)) ∧ Tendsto (fun N : ℕ => 1 / ((N : ℝ) + 2)) atTop (𝓝 0) ∧
    ∀ x ∈ Ioc (-1 : ℝ) 1, V0 (fun n => (-1) ^ n * (x ^ (n + 1) / (n + 1))) (log (1 + x)) := by
  refine ⟨fun N => ?_, fun N => ?_, ?_, fun x hx => vlog hx.1 hx.2⟩
  · rw [← Real.norm_eq_abs]
    refine intervalIntegral.norm_integral_le_of_norm_le zero_le_one ?_ ((continuous_pow (N + 1)).intervalIntegrable _ _)
    refine Eventually.of_forall fun t ht => ?_
    have ht0 : 0 < 1 + t := by linarith [ht.1]
    rw [norm_div, norm_pow, norm_neg, Real.norm_of_nonneg ht.1.le, Real.norm_of_nonneg ht0.le]
    exact div_le_self (pow_nonneg ht.1.le _) (by linarith [ht.1])
  · rw [integral_pow]; push_cast; norm_num; ring
  · have := (tendsto_add_atTop_iff_nat 1).mpr (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    refine this.congr fun N => ?_
    push_cast; ring_nf

example := logaritem_ostanek.2.2.2 1 (by norm_num)

/-- ln 2 je vsota alternirajoče harmonične vrste.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#vrsta-ln2
besedilo: »$$\ln 2 = 1 - \frac12 + \frac13 - \frac14 + \dots$$« -/
theorem vrsta_ln2 : V0 (fun n => (-1) ^ n / ((n : ℝ) + 1)) (log 2) ∧ ∑ n ∈ Finset.range 4, (-1 : ℝ) ^ n / ((n : ℝ) + 1) = 1 - 1 / 2 + 1 / 3 - 1 / 4 := by
  have := vlog (x := 1) (by norm_num) le_rfl
  norm_num at this
  exact ⟨by simpa [div_eq_mul_inv] using this, by norm_num [Finset.sum_range_succ]⟩

/-- pomozno -/
theorem lnoc {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) (n : ℕ) :
    |log (1 + x) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (x ^ (k + 1) / (k + 1))| ≤ x ^ (n + 1) / (n + 1) :=
  leib (b := fun n => x ^ (n + 1) / ((n : ℝ) + 1)) (padx h0 h1).1 (padx h0 h1).2 (vlog (by linarith) h1) n

/-- ln 1,1 po dveh členih.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-ln
besedilo: »*Preizkus:* koliko je $\ln 1{,}1$ po dveh členih? ($0{,}1 - 0{,}005 = 0{,}095$; prava vrednost je $0{,}09531$.)« -/
theorem preizkus_ln : (0.1 : ℝ) - 0.1 ^ 2 / 2 = 0.1 - 0.005 ∧ (0.1 : ℝ) - 0.005 = 0.095 ∧ |log 1.1 - 0.09531| < 0.000005 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  have h := lnoc (x := 0.1) (by norm_num) (by norm_num) 5
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  norm_num
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-! ## 7. Binomska vrsta -/

/-- pomozno -/
theorem binr (α : ℝ) (n : ℕ) : ((n : ℝ) + 1) * bin α (n + 1) = (α - n) * bin α n := by
  unfold bin; rw [Finset.prod_range_succ, Nat.factorial_succ]; push_cast; field_simp

/-- pomozno -/
theorem bin0 (α : ℝ) : bin α 0 = 1 := by simp [bin]

/-- pomozno -/
theorem bin1 (α : ℝ) : bin α 1 = α := by simp [bin]

/-- pomozno -/
theorem bin2 (α : ℝ) : bin α 2 = α * (α - 1) / 2 := by simp [bin, Finset.prod_range_succ]

/-- pomozno -/
theorem bin3 (α : ℝ) : bin α 3 = α * (α - 1) * (α - 2) / 6 := by norm_num [bin, Finset.prod_range_succ, Nat.factorial]

/-- Posplošeni binomski koeficient.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomski
besedilo: »$$\binom{\alpha}{n} = \frac{\alpha(\alpha - 1)\cdots(\alpha - n + 1)}{n!}, \qquad \binom{\alpha}{0} = 1.$$« -/
theorem binomski (α : ℝ) (n : ℕ) : bin α n = (∏ i ∈ Finset.range n, (α - i)) / n ! ∧ bin α 0 = 1 ∧
    (n ≥ 1 → ∏ i ∈ Finset.range n, (α - i) = α * ∏ i ∈ Finset.range (n - 1), (α - (i + 1 : ℕ))) := by
  refine ⟨rfl, bin0 α, fun hn => ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [Finset.prod_range_succ', Nat.add_sub_cancel, Nat.cast_zero, sub_zero, mul_comm]

example := (binomski 1 1).2.2 le_rfl

/-- Binomska vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomska-vrsta
besedilo: »$$(1 + x)^\alpha = \sum_{n=0}^{\infty} \binom{\alpha}{n} x^n = 1 + \alpha x + \frac{\alpha(\alpha - 1)}{2!}x^2 + \dots$$« -/
theorem binomska_vrsta (α x : ℝ) (hx : |x| < 1) : HasSum (fun n => bin α n * x ^ n) ((1 + x) ^ α) ∧
    ∑ n ∈ Finset.range 3, bin α n * x ^ n = 1 + α * x + α * (α - 1) / 2 ! * x ^ 2 := by
  refine ⟨binv hx, ?_⟩
  simp [Finset.sum_range_succ, bin0, bin1, bin2]

example := binomska_vrsta 1 0 (by norm_num)

/-- pomozno -/
theorem dbin (α : ℝ) (n : ℕ) : iteratedDeriv n (fun x : ℝ => (1 + x) ^ α) 0 = ∏ i ∈ Finset.range n, (α - i) := by
  rw [enol0 one_pos (fun x hx => binv hx) n]; unfold bin; field_simp

/-- Pri naravnem α je to običajni binomski koeficient.
pomozno -/
theorem bin_choose (m n : ℕ) : bin m n = m.choose n := by
  unfold bin
  rw [Nat.cast_choose_eq_descPochhammer_div, descPochhammer_eval_eq_prod_range]

/-- Koeficienti so Taylorjevi; naravni α; kvocient.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomska-koeficienti
besedilo: »Koeficienti so Taylorjevi, saj je $n$-ti odvod $(1 + x)^\alpha$ v $0$ enak $\alpha(\alpha - 1)\cdots(\alpha - n + 1)$. Če je $\alpha$ naravno število ali $0$, so koeficienti od $n = \alpha + 1$ naprej enaki $0$ in dobimo znano binomsko formulo, ki velja za vse $x$. Sicer je $\left|\binom{\alpha}{n} \big/ \binom{\alpha}{n+1}\right| = \left|\frac{n+1}{\alpha - n}\right| \to 1$« -/
theorem binomska_koeficienti : (∀ (α : ℝ) (n : ℕ), iteratedDeriv n (fun x : ℝ => (1 + x) ^ α) 0 = ∏ i ∈ Finset.range n, (α - i)) ∧
    (∀ m n : ℕ, m + 1 ≤ n → bin m n = 0) ∧ (∀ (m : ℕ) (x : ℝ), (1 + x) ^ m = ∑ n ∈ Finset.range (m + 1), bin m n * x ^ n) ∧ (∀ m n : ℕ, bin m n = m.choose n) ∧
    ∀ α : ℝ, (∀ m : ℕ, α ≠ m) → (∀ n : ℕ, |bin α n / bin α (n + 1)| = |((n : ℝ) + 1) / (α - n)|) ∧
      Tendsto (fun n : ℕ => |((n : ℝ) + 1) / (α - n)|) atTop (𝓝 1) := by
  refine ⟨dbin, fun m n h => ?_, fun m x => ?_, bin_choose, fun α hα => ⟨fun n => ?_, ?_⟩⟩
  · unfold bin; rw [Finset.prod_eq_zero (Finset.mem_range.mpr h) (sub_self _), zero_div]
  · rw [add_comm, add_pow]; exact Finset.sum_congr rfl fun n _ => by rw [one_pow, bin_choose]; ring
  · have h1 : α - n ≠ 0 := sub_ne_zero.mpr (hα n)
    have h2 : ∀ k, bin α k ≠ 0 := fun k => by
      unfold bin
      exact div_ne_zero (Finset.prod_ne_zero_iff.mpr fun i _ => sub_ne_zero.mpr (hα i)) (by positivity)
    congr 1
    rw [div_eq_div_iff (h2 _) h1]; linear_combination -(binr α n)
  · have h1 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1)) atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have h2 : Tendsto (fun n : ℕ => |((α + 1) * (1 / ((n : ℝ) + 1)) - 1)⁻¹|) atTop (𝓝 1) := by
      have := (((h1.const_mul (α + 1)).sub_const 1).inv₀ (by norm_num)).abs
      simpa using this
    refine h2.congr fun n => ?_
    congr 1
    have h3 : (n : ℝ) + 1 ≠ 0 := by positivity
    rw [show (α + 1) * (1 / ((n : ℝ) + 1)) - 1 = (α - n) / (n + 1) by field_simp; ring, inv_div]

example := binomska_koeficienti.2.1 1 2 le_rfl
example := binomska_koeficienti.2.2.2.2 (-1) fun m h => by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]

/-- Polmer binomske vrste je 1: za |x| < 1 konvergira, za |x| > 1 divergira, če α ni naravno število (ali 0).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomska-polmer
besedilo: »Sicer je $\left|\binom{\alpha}{n} \big/ \binom{\alpha}{n+1}\right| = \left|\frac{n+1}{\alpha - n}\right| \to 1$, torej je $R = 1$.« -/
theorem binomska_polmer (α : ℝ) (hα : ∀ m : ℕ, α ≠ m) : (∀ n : ℕ, |bin α n / bin α (n + 1)| = |((n : ℝ) + 1) / (α - n)|) ∧
    Tendsto (fun n : ℕ => |((n : ℝ) + 1) / (α - n)|) atTop (𝓝 1) ∧ (∀ x : ℝ, |x| < 1 → K0 fun n => bin α n * x ^ n) ∧
    ∀ x : ℝ, 1 < |x| → ¬ K0 fun n => bin α n * x ^ n := by
  refine ⟨(binomska_koeficienti.2.2.2.2 α hα).1, (binomska_koeficienti.2.2.2.2 α hα).2, fun x hx => ⟨_, v0 (binomska_vrsta α x hx).1⟩, fun x hx k => ?_⟩
  obtain ⟨y, h1, h2⟩ := exists_between hx
  have y0 : 0 < y := by linarith
  have ne : ∀ n, bin α n ≠ 0 := fun n => by
    unfold bin
    exact div_ne_zero (Finset.prod_ne_zero_iff.2 fun i _ => sub_ne_zero.2 (hα i)) (by positivity)
  obtain ⟨C, hC⟩ := (pot k).norm.bddAbove_range
  have s : Summable fun n => bin α n * y ^ n := by
    refine Summable.of_norm_bounded (g := fun n => C * (y / |x|) ^ n)
      ((summable_geometric_of_lt_one (by positivity) ((div_lt_one (by linarith)).2 h2)).mul_left C) fun n => ?_
    have h := hC ⟨n, rfl⟩
    have p : 0 < |x| ^ n := by positivity
    simp only [norm_mul, norm_pow, Real.norm_eq_abs] at h ⊢
    rw [abs_of_pos y0, div_pow, mul_div_assoc', le_div_iff₀ p]
    nlinarith [mul_le_mul_of_nonneg_right h (pow_nonneg y0.le n)]
  obtain ⟨r1, r2⟩ := binomska_koeficienti.2.2.2.2 α hα
  have t : Tendsto (fun n => ‖bin α (n + 1) * y ^ (n + 1)‖ / ‖bin α n * y ^ n‖) atTop (𝓝 y) := by
    have := (r2.inv₀ one_ne_zero).mul_const y
    rw [inv_one, one_mul] at this
    refine this.congr fun n => ?_
    have a := abs_pos.2 (ne n)
    have b := abs_pos.2 (ne (n + 1))
    rw [← r1, abs_div, norm_mul, norm_mul, norm_pow, norm_pow, Real.norm_eq_abs, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos y0]
    field_simp; ring
  exact not_summable_of_ratio_test_tendsto_gt_one h1 t s

example := (binomska_polmer (-1) fun m h => by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]).2.2.1 (1 / 2) (by norm_num [abs_lt])
example := (binomska_polmer (-1) fun m h => by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]).2.2.2 2 (by norm_num)

/-- pomozno -/
theorem vkor {x : ℝ} (hx : |x| < 1) : HasSum (fun n => bin (1 / 2) n * x ^ n) √(1 + x) := by rw [Real.sqrt_eq_rpow]; exact binv hx

/-- Koren.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomska-koren
besedilo: »$$\sqrt{1 + x} = 1 + \frac{x}{2} - \frac{x^2}{8} + \frac{x^3}{16} - \dots$$« -/
theorem binomska_koren (x : ℝ) (hx : |x| < 1) : HasSum (fun n => bin (1 / 2) n * x ^ n) √(1 + x) ∧
    ∑ n ∈ Finset.range 4, bin (1 / 2) n * x ^ n = 1 + x / 2 - x ^ 2 / 8 + x ^ 3 / 16 := by
  refine ⟨vkor hx, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, bin0, bin1, bin2, bin3]; ring

example := binomska_koren 0 (by norm_num)

/-- pomozno -/
theorem rkor {x : ℝ} (hx : |x| < 1) : (1 - x) ^ (-1 / 2 : ℝ) = 1 / √(1 - x) := by
  have h : 0 < 1 - x := by linarith [(abs_lt.mp hx).2]
  rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, rpow_neg h.le, ← Real.sqrt_eq_rpow, one_div]

/-- pomozno -/
theorem vrkor {x : ℝ} (hx : |x| < 1) : HasSum (fun n => bin (-1 / 2) n * (-x) ^ n) (1 / √(1 - x)) := by
  have := binv (α := -1 / 2) (x := -x) (by rwa [abs_neg])
  rwa [← sub_eq_add_neg, rkor hx] at this

/-- Recipročni koren.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#binomska-reciprocni
besedilo: »$$\frac{1}{\sqrt{1 - x}} = 1 + \frac{x}{2} + \frac{3x^2}{8} + \frac{5x^3}{16} + \dots$$« -/
theorem binomska_reciprocni (x : ℝ) (hx : |x| < 1) : HasSum (fun n => bin (-1 / 2) n * (-x) ^ n) (1 / √(1 - x)) ∧
    ∑ n ∈ Finset.range 4, bin (-1 / 2) n * (-x) ^ n = 1 + x / 2 + 3 * x ^ 2 / 8 + 5 * x ^ 3 / 16 := by
  refine ⟨vrkor hx, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, bin0, bin1, bin2, bin3]; ring

example := binomska_reciprocni 0 (by norm_num)

/-- Koeficient pri x².
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preizkus-koeficient
besedilo: »*Preizkus:* kateri koeficient pri $x^2$ ima $(1 + x)^{1/2}$? ($\frac{\frac12 \cdot \left(-\frac12\right)}{2} = -\frac18$.)« -/
theorem preizkus_koeficient : bin (1 / 2) 2 = 1 / 2 * (-1 / 2) / 2 ∧ (1 / 2 : ℝ) * (-1 / 2) / 2 = -1 / 8 := by
  rw [bin2]; norm_num

/-! ## 8. Ocena napake -/

/-- Lagrangeova ocena.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#lagrangeova-ocena
besedilo: »**Lagrangeova ocena:** če je $|f^{(n+1)}| \le M$ med $a$ in $x$, je $|f(x) - T_n(x)| \le \frac{M\,|x - a|^{n+1}}{(n+1)!}$. Deluje vedno, ko znamo omejiti odvod.« -/
theorem lagrangeova_ocena (f : ℝ → ℝ) (a x M : ℝ) (n : ℕ) (hf : ∀ t ∈ uIcc a x, ContDiffAt ℝ n f t)
    (hf' : ∀ t ∈ uIoo a x, DifferentiableAt ℝ (iteratedDeriv n f) t) (hM : ∀ t ∈ uIoo a x, |iteratedDeriv (n + 1) f t| ≤ M) :
    |f x - T f a n x| ≤ M * |x - a| ^ (n + 1) / (n + 1)! := by
  obtain ⟨ξ, -, h1, h2⟩ := formula_a hf hf'
  change |R f a n x| ≤ _
  rw [h2, abs_mul, abs_div, abs_pow, Nat.abs_cast, div_mul_eq_mul_div]
  rcases eq_or_ne a x with rfl | hx
  · simp
  · gcongr
    exact hM ξ (h1 hx)

example := lagrangeova_ocena sin 0 1 1 1 (fun _ _ => Real.contDiff_sin.contDiffAt)
  (fun _ _ => ((Real.contDiff_sin (n := 2)).differentiable_iteratedDeriv 1 (by norm_num)).differentiableAt)
  fun t _ => Real.abs_iteratedDeriv_sin_le_one 2 t

/-- Leibnizova ocena, če členi padajo od N naprej.
pomozno -/
theorem leibN {b : ℕ → ℝ} {N : ℕ} (hb : ∀ n ≥ N, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) {S : ℝ} (hS : V0 (fun n => (-1) ^ n * b n) S) {n : ℕ}
    (hn : N ≤ n) : |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| ≤ b n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  have u : ((-1 : ℝ) ^ N) * (-1) ^ N = 1 := by rw [← mul_pow]; norm_num
  have ha : Antitone fun k => b (N + k) := antitone_nat_of_succ_le fun k => hb (N + k) (by omega)
  have h1 : Tendsto (fun k => b (N + k)) atTop (𝓝 0) := by simpa only [add_comm N] using (tendsto_add_atTop_iff_nat N).mpr h0
  have e : ∀ m, ∑ k ∈ Finset.range m, (-1 : ℝ) ^ k * b (N + k) =
      (-1) ^ N * (∑ k ∈ Finset.range (N + m), (-1 : ℝ) ^ k * b k - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k * b k) := fun m => by
    rw [Finset.sum_range_add, add_sub_cancel_left, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [pow_add]; linear_combination (-(-1 : ℝ) ^ k * b (N + k)) * u
  have h2 : V0 (fun k => (-1) ^ k * b (N + k)) ((-1) ^ N * (S - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k * b k)) := by
    unfold V0; simp only [e]
    have : Tendsto (fun m => ∑ k ∈ Finset.range (N + m), (-1 : ℝ) ^ k * b k) atTop (𝓝 S) := by
      simpa only [add_comm N] using (tendsto_add_atTop_iff_nat N).mpr hS
    exact (this.sub_const _).const_mul _
  have h3 := leib ha h1 h2 m
  rw [e, ← mul_sub, sub_sub_sub_cancel_right, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul] at h3
  exact h3

/-- pomozno -/
theorem fakpod {x : ℝ} (g : ℕ → ℕ) (hg : ∀ k, k ≤ g k) : Tendsto (fun k : ℕ => x ^ g k / (g k)!) atTop (𝓝 0) :=
  (fakt x).comp (tendsto_atTop_mono hg tendsto_id)

/-- Leibnizova ocena in uporaba za sin, cos, e⁻ˣ in ln(1 + x).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#leibnizova-ocena
besedilo: »**Leibnizova ocena:** če je vrsta pri danem $x$ alternirajoča in absolutne vrednosti členov padajo proti $0$, je napaka največ absolutna vrednost **prvega izpuščenega člena**. Velja za $\sin x$, $\cos x$, $\mathrm{e}^{-x}$ pri $x > 0$ in $\ln(1 + x)$ pri $0 < x \le 1$ (pri $\sin x$, $\cos x$ in $\mathrm{e}^{-x}$ šele od člena naprej, ko začnejo absolutne vrednosti padati).« -/
theorem leibnizova_ocena : (∀ (b : ℕ → ℝ) (S : ℝ), Antitone b → Tendsto b atTop (𝓝 0) → V0 (fun n => (-1) ^ n * b n) S →
      ∀ n, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| ≤ b n) ∧
    (∀ x : ℝ, 0 < x → ∀ n : ℕ, x ≤ n + 1 → |exp (-x) - ∑ k ∈ Finset.range n, (-1) ^ k * (x ^ k / k !)| ≤ x ^ n / n !) ∧
    (∀ x : ℝ, 0 < x → ∀ n : ℕ, x ≤ 2 * n + 2 → |sin x - ∑ k ∈ Finset.range n, (-1) ^ k * (x ^ (2 * k + 1) / (2 * k + 1)!)| ≤ x ^ (2 * n + 1) / (2 * n + 1)!) ∧
    (∀ x : ℝ, 0 < x → ∀ n : ℕ, x ≤ 2 * n + 1 → |cos x - ∑ k ∈ Finset.range n, (-1) ^ k * (x ^ (2 * k) / (2 * k)!)| ≤ x ^ (2 * n) / (2 * n)!) ∧
    ∀ x : ℝ, 0 < x → x ≤ 1 → ∀ n : ℕ, |log (1 + x) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (x ^ (k + 1) / (k + 1))| ≤ x ^ (n + 1) / (n + 1) := by
  have kor : ∀ (x : ℝ) (j : ℕ), 0 < x → x ≤ j + 1 → x ^ (j + 1) / (j + 1)! ≤ x ^ j / j ! := fun x j h0 h => by
    rw [show x ^ (j + 1) / (j + 1)! = x ^ j / j ! * (x / (j + 1)) by rw [Nat.factorial_succ, pow_succ]; push_cast; field_simp]
    exact mul_le_of_le_one_right (by positivity) ((div_le_one (by positivity)).mpr h)
  refine ⟨fun b S hb h0 hS => leib hb h0 hS, fun x hx n hn => ?_, fun x hx n hn => ?_, fun x hx n hn => ?_, fun x hx h1 => lnoc hx.le h1⟩
  · refine leibN (b := fun k => x ^ k / k !) (N := n) (fun k hk => ?_) (fakt x) ((v0 (vexp (-x))).congr fun m => Finset.sum_congr rfl fun k _ => ?_) le_rfl
    · have : (n : ℝ) ≤ k := by exact_mod_cast hk
      exact kor x k hx (by linarith)
    · beta_reduce; rw [neg_pow x k]; ring
  · refine leibN (b := fun k => x ^ (2 * k + 1) / (2 * k + 1)!) (N := n) (fun k hk => ?_) (fakpod (fun k => 2 * k + 1) fun k => by omega)
      ((v0 (Real.hasSum_sin x)).congr fun m => Finset.sum_congr rfl fun k _ => by ring) le_rfl
    have : (n : ℝ) ≤ k := by exact_mod_cast hk
    have a1 := kor x (2 * k + 1) hx (by push_cast; linarith)
    have a2 := kor x (2 * k + 1 + 1) hx (by push_cast; linarith)
    exact a2.trans a1
  · refine leibN (b := fun k => x ^ (2 * k) / (2 * k)!) (N := n) (fun k hk => ?_) (fakpod (fun k => 2 * k) fun k => by omega)
      ((v0 (Real.hasSum_cos x)).congr fun m => Finset.sum_congr rfl fun k _ => by ring) le_rfl
    have : (n : ℝ) ≤ k := by exact_mod_cast hk
    have a1 := kor x (2 * k) hx (by push_cast; linarith)
    have a2 := kor x (2 * k + 1) hx (by push_cast; linarith)
    exact a2.trans a1

/-- pomozno -/
theorem al2 : Antitone fun n : ℕ => 1 / ((n : ℝ) + 1) :=
  antitone_nat_of_succ_le fun n => one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)

example := leibnizova_ocena.1 (fun n => 1 / ((n : ℝ) + 1)) (log 2) al2 tendsto_one_div_add_atTop_nhds_zero_nat (by simpa [div_eq_mul_inv] using vrsta_ln2.1)
example := leibnizova_ocena.2.1 1 one_pos 0 (by norm_num)
example := leibnizova_ocena.2.2.1 1 one_pos 0 (by norm_num)
example := leibnizova_ocena.2.2.2.1 1 one_pos 0 (by norm_num)
example := leibnizova_ocena.2.2.2.2 1 one_pos le_rfl 0

/-- Pomožno: napaka delne vsote alternirajoče vrste za ln 2 je med 1/(2(N + 1)) in 1/(2N).
pomozno -/
theorem log2ost (N : ℕ) : 1 / (2 * ((N : ℝ) + 1)) ≤ |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| ∧
    |log 2 - ∑ k ∈ Finset.range (N + 1), (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (2 * ((N : ℝ) + 1)) := by
  have ci : ∀ n : ℕ, IntervalIntegrable (fun t : ℝ => t ^ n * (1 + t)⁻¹) MeasureTheory.volume 0 1 := fun n => by
    have h : ContinuousOn (fun t : ℝ => (1 + t)⁻¹) (Set.uIcc 0 1) := by
      refine ContinuousOn.inv₀ (by fun_prop) fun t ht => ?_
      rw [Set.uIcc_of_le zero_le_one] at ht
      linarith [ht.1]
    exact ((continuous_pow n).continuousOn.mul h).intervalIntegrable
  have s : ∀ n : ℕ, (∫ t in (0 : ℝ)..1, t ^ n * (1 + t)⁻¹) + ∫ t in (0 : ℝ)..1, t ^ (n + 1) * (1 + t)⁻¹ = 1 / ((n : ℝ) + 1) := fun n => by
    rw [← intervalIntegral.integral_add (ci n) (ci (n + 1)), intervalIntegral.integral_congr (g := fun t : ℝ => t ^ n), integral_pow]
    · simp
    · intro t ht
      rw [Set.uIcc_of_le zero_le_one] at ht
      have : 1 + t ≠ 0 := by linarith [ht.1]
      change t ^ n * (1 + t)⁻¹ + t ^ (n + 1) * (1 + t)⁻¹ = t ^ n
      field_simp; ring
  have m : ∀ n : ℕ, ∫ t in (0 : ℝ)..1, t ^ (n + 1) * (1 + t)⁻¹ ≤ ∫ t in (0 : ℝ)..1, t ^ n * (1 + t)⁻¹ := fun n =>
    intervalIntegral.integral_mono_on zero_le_one (ci _) (ci _) fun t ht =>
      mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one ht.1 ht.2 n.le_succ) (inv_nonneg.2 (by linarith [ht.1]))
  have p : ∀ n : ℕ, 0 ≤ ∫ t in (0 : ℝ)..1, t ^ n * (1 + t)⁻¹ := fun n =>
    intervalIntegral.integral_nonneg zero_le_one fun t ht => mul_nonneg (pow_nonneg ht.1 _) (inv_nonneg.2 (by linarith [ht.1]))
  have e : ∀ n : ℕ, log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1) = (-1) ^ n * ∫ t in (0 : ℝ)..1, t ^ n * (1 + t)⁻¹ := by
    intro n
    induction n with
    | zero =>
      have := intervalIntegral.integral_comp_add_left (a := 0) (b := 1) (fun x : ℝ => x⁻¹) 1
      simp only [Finset.range_zero, Finset.sum_empty, sub_zero, pow_zero, one_mul]
      rw [this, integral_inv_of_pos (by norm_num) (by norm_num)]; norm_num
    | succ n ih =>
      rw [Finset.sum_range_succ, ← sub_sub, ih, div_eq_mul_one_div, ← s n, pow_succ]; ring
  have a : ∀ n : ℕ, |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| = ∫ t in (0 : ℝ)..1, t ^ n * (1 + t)⁻¹ := fun n => by
    rw [e, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (p n)]
  have h : 1 / (2 * ((N : ℝ) + 1)) = 1 / 2 * (1 / ((N : ℝ) + 1)) := by rw [one_div_mul_one_div]
  rw [a, a, h, ← s N]
  constructor <;> linarith [m N]

/-- Koliko členov vrste za ln 2: Leibnizova ocena, dejanska napaka je približno 1/(2n); 5001 člen že zadošča, 4998 členov še ne.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#premisli-ln2
besedilo: »Po Leibnizu je napaka največ prvi izpuščeni člen $\frac{1}{n+1}$, zato zagotovo zadošča $n + 1 > 10\,000$, torej okoli $10\,000$ členov (v resnici je napaka približno polovica te meje in zadošča že okoli $5000$ členov).« -/
theorem premisli_ln2 : (∀ n : ℕ, |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (n + 1)) ∧
    (∀ n : ℕ, 1 / ((n : ℝ) + 1) < 10⁻¹ ^ 4 ↔ (n : ℝ) + 1 > 10000) ∧
    (∀ n : ℕ, (n : ℝ) + 1 > 10000 → |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| < 10⁻¹ ^ 4) ∧
    (∀ n : ℕ, 1 / (2 * ((n : ℝ) + 1)) ≤ |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| ∧
      |log 2 - ∑ k ∈ Finset.range (n + 1), (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (2 * ((n : ℝ) + 1))) ∧
    (∀ n : ℕ, 5001 ≤ n → |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| < 10⁻¹ ^ 4) ∧
    ∀ n : ℕ, n ≤ 4998 → 10⁻¹ ^ 4 < |log 2 - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k / (k + 1)| := by
  have e : ∀ n : ℕ, 1 / ((n : ℝ) + 1) < 10⁻¹ ^ 4 ↔ (n : ℝ) + 1 > 10000 := fun n => by
    rw [div_lt_iff₀ (by positivity)]
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  refine ⟨log2o, e, fun n h => (log2o n).trans_lt ((e n).2 h), log2ost, fun n hn => ?_, fun n hn => lt_of_lt_of_le ?_ (log2ost n).1⟩
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    refine (log2ost m).2.trans_lt ?_
    have h : (5000 : ℝ) ≤ m := by exact_mod_cast (show 5000 ≤ m by omega)
    rw [div_lt_iff₀ (by positivity)]; norm_num; linarith
  · have h : (n : ℝ) ≤ 4998 := by exact_mod_cast hn
    rw [lt_div_iff₀ (by positivity)]; norm_num; linarith

example := premisli_ln2.2.2.1 10000 (by norm_num)
example := premisli_ln2.2.2.2.2.1 5001 le_rfl
example := premisli_ln2.2.2.2.2.2 4998 le_rfl

/-! ## Primer 1 -/

/-- Vrsta in Leibnizova ocena.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-formula
besedilo: »$\mathrm{e}^{x} = 1 + x + \dfrac{x^2}{2!} + \dfrac{x^3}{3!} + \dots$ za vsak $x$; pri alternirajoči vrsti s padajočimi členi je napaka največ prvi izpuščeni člen.« -/
theorem primer1_formula : (∀ x : ℝ, HasSum (fun n : ℕ => x ^ n / n !) (exp x)) ∧ ∀ (b : ℕ → ℝ) (S : ℝ), Antitone b → Tendsto b atTop (𝓝 0) →
    V0 (fun n => (-1) ^ n * b n) S → ∀ n, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| ≤ b n := ⟨vexp, leibnizova_ocena.1⟩

example := primer1_formula.2 (fun n => 1 / ((n : ℝ) + 1)) (log 2) al2 tendsto_one_div_add_atTop_nhds_zero_nat (by simpa [div_eq_mul_inv] using vrsta_ln2.1)

/-- Vstavljanje.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-vstavljanje
besedilo: »Vstavimo $x = -t/\tau = -0{,}2$: $\mathrm{e}^{-0{,}2} = 1 - 0{,}2 + \frac{0{,}04}{2} - \frac{0{,}008}{6} + \dots$« -/
theorem primer1_vstavljanje : (∀ τ : ℝ, τ ≠ 0 → -(0.2 * τ) / τ = -0.2) ∧ HasSum (fun n : ℕ => (-0.2 : ℝ) ^ n / n !) (exp (-0.2)) ∧
    ∑ n ∈ Finset.range 4, (-0.2 : ℝ) ^ n / n ! = 1 - 0.2 + 0.04 / 2 - 0.008 / 6 :=
  ⟨fun τ h => by field_simp, vexp _, by norm_num [Finset.sum_range_succ, Nat.factorial]⟩

example := primer1_vstavljanje.1 1 one_ne_zero

/-- Prvi trije členi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-cleni
besedilo: »Prvi trije členi: $1 - 0{,}2 + 0{,}02 = 0{,}82$.« -/
theorem primer1_cleni : (1 : ℝ) - 0.2 + 0.02 = 0.82 := by norm_num

/-- Napetost.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-napetost
besedilo: »Napetost: $U \approx 12\,\mathrm{V} \cdot 0{,}82 = 9{,}84\,\mathrm{V}$.« -/
theorem primer1_napetost : (12 : ℝ) * 0.82 = 9.84 := by norm_num

/-- pomozno -/
theorem p1n : |exp (-0.2) - 0.82| ≤ 0.008 / 6 := by
  have := leibnizova_ocena.2.1 0.2 (by norm_num) 3 (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at this ⊢
  exact this

/-- pomozno -/
theorem p1m : |12 * exp (-0.2) - 9.825| < 0.0005 := by
  have : |exp (-0.2) - 0.818731| < 0.000002 := eoc 7 (by norm_num [abs_le]) (by norm_num) (by norm_num [Finset.sum_range_succ, Nat.factorial, abs_of_pos, abs_of_neg])
  rw [abs_lt] at this ⊢; constructor <;> linarith [this.1, this.2]

/-- Ocena napake.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-ocena
besedilo: »Vrsta je alternirajoča in členi $1$; $0{,}2$; $0{,}02$; $0{,}00133$ padajo proti $0$, zato je napaka faktorja največ prvi izpuščeni člen $\frac{0{,}008}{6} \approx 0{,}00133$.« -/
theorem primer1_ocena : ((1 : ℝ) > 0.2 ∧ (0.2 : ℝ) > 0.02 ∧ |0.008 / 6 - (0.00133 : ℝ)| < 0.000005) ∧ |exp (-0.2) - 0.82| ≤ 0.008 / 6 :=
  ⟨⟨by norm_num, by norm_num, by norm_num [abs_lt]⟩, p1n⟩

/-- Napaka napetosti.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-napaka
besedilo: »Napaka napetosti je torej največ $12\,\mathrm{V} \cdot 0{,}00133 = 0{,}016\,\mathrm{V}$, in ker je izpuščeni člen negativen, je približek prevelik.« -/
theorem primer1_napaka : |12 * exp (-0.2) - 9.84| ≤ 0.016 ∧ (12 : ℝ) * (0.008 / 6) = 0.016 ∧ 12 * exp (-0.2) < 9.84 := by
  have h := abs_le.mp p1n
  have h2 := abs_lt.mp p1m
  exact ⟨by rw [abs_le]; constructor <;> linarith [h.1, h.2], by norm_num, by linarith [h2.2]⟩

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-preizkus
besedilo: »Preizkus s kalkulatorjem: $12 \cdot \mathrm{e}^{-0{,}2} \approx 9{,}825\,\mathrm{V}$; razlika $0{,}015\,\mathrm{V}$ je res pod mejo.« -/
theorem primer1_preizkus : |12 * exp (-0.2) - 9.825| < 0.0005 ∧ |9.84 - 12 * exp (-0.2) - 0.015| < 0.0005 ∧ (0.015 : ℝ) < 0.016 := by
  have h2 := abs_lt.mp p1m
  exact ⟨p1m, by rw [abs_lt]; constructor <;> linarith [h2.1, h2.2], by norm_num⟩

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer1-odgovor
besedilo: »Odgovor: $U \approx 9{,}84\,\mathrm{V}$, približek je za največ $0{,}016\,\mathrm{V}$ prevelik.« -/
theorem primer1_odgovor : 0 < 9.84 - 12 * exp (-0.2) ∧ 9.84 - 12 * exp (-0.2) ≤ 0.016 := by
  have h := abs_le.mp p1n
  have h2 := abs_lt.mp p1m
  constructor <;> linarith [h.1, h2.2]

/-! ## Primer 2 -/

/-- Binomska vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-formula
besedilo: »Binomska vrsta: $(1 + x)^\alpha = 1 + \alpha x + \dfrac{\alpha(\alpha - 1)}{2!}x^2 + \dots$ za $|x| < 1$.« -/
theorem primer2_formula (α x : ℝ) (hx : |x| < 1) : HasSum (fun n => bin α n * x ^ n) ((1 + x) ^ α) ∧ bin α 0 * x ^ 0 = 1 ∧ bin α 1 * x ^ 1 = α * x ∧
    bin α 2 * x ^ 2 = α * (α - 1) / 2 ! * x ^ 2 := by
  refine ⟨binv hx, by simp [bin0], by simp [bin1], by rw [bin2]; norm_num [Nat.factorial]⟩

example := primer2_formula 1 0 (by norm_num)

/-- pomozno -/
theorem bet {β : ℝ} (h0 : 0 ≤ β) (h : β < 1) : |β ^ 2| < 1 := by rw [abs_of_nonneg (by positivity)]; exact pow_lt_one₀ h0 h two_ne_zero

/-- Veljavnost razvoja.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-vstavljanje
besedilo: »Vstavimo $\alpha = -\frac12$ in $x = -\beta^2$; ker je $\beta < 1$, je $|x| < 1$ in razvoj velja.« -/
theorem primer2_vstavljanje (β : ℝ) (h0 : 0 ≤ β) (h : β < 1) : |-β ^ 2| < 1 ∧ HasSum (fun n => bin (-1 / 2) n * (-β ^ 2) ^ n) (1 / √(1 - β ^ 2)) :=
  ⟨by rw [abs_neg]; exact bet h0 h, vrkor (bet h0 h)⟩

example := primer2_vstavljanje 0 le_rfl one_pos

/-- Koeficienta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-koeficienta
besedilo: »Koeficienti: $\alpha = -\frac12$, $\frac{\alpha(\alpha - 1)}{2} = \frac{\left(-\frac12\right)\left(-\frac32\right)}{2} = \frac38$.« -/
theorem primer2_koeficienta : bin (-1 / 2) 1 = -1 / 2 ∧ bin (-1 / 2) 2 = (-1 / 2) * (-3 / 2) / 2 ∧ (-1 / 2 : ℝ) * (-3 / 2) / 2 = 3 / 8 := by
  rw [bin1, bin2]; norm_num

/-- Razvoj do β⁴.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-razvoj
besedilo: »Zato je $(1 - \beta^2)^{-1/2} = 1 + \frac12\beta^2 + \frac38\beta^4 + \dots$« -/
theorem primer2_razvoj (β : ℝ) (h0 : 0 ≤ β) (h : β < 1) : HasSum (fun n => bin (-1 / 2) n * (-β ^ 2) ^ n) ((1 - β ^ 2) ^ (-1 / 2 : ℝ)) ∧
    ∑ n ∈ Finset.range 3, bin (-1 / 2) n * (-β ^ 2) ^ n = 1 + 1 / 2 * β ^ 2 + 3 / 8 * β ^ 4 := by
  refine ⟨by rw [rkor (bet h0 h)]; exact vrkor (bet h0 h), ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, bin0, bin1, bin2]; ring

example := primer2_razvoj 0 le_rfl one_pos

/-- pomozno -/
theorem p2e (m c β : ℝ) (h0 : 0 ≤ β) (h : β < 1) : HasSum (fun n => m * c ^ 2 * (bin (-1 / 2) (n + 1) * (-β ^ 2) ^ (n + 1))) (m * c ^ 2 * (1 / √(1 - β ^ 2) - 1)) := by
  have := (hasSum_nat_add_iff' 1).mpr (vrkor (bet h0 h))
  simp only [Finset.sum_range_one, bin0, pow_zero, mul_one] at this
  exact this.mul_left _

/-- Kinetična energija.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-energija
besedilo: »Odštejemo $1$ in pomnožimo z $mc^2$: $E_\mathrm{k} = \frac12 mc^2\beta^2 + \frac38 mc^2\beta^4 + \dots = \frac12 mv^2 + \frac38 \frac{mv^4}{c^2} + \dots$« -/
theorem primer2_energija (m c v : ℝ) (hc : 0 < c) (h0 : 0 ≤ v) (h : v < c) :
    HasSum (fun n => m * c ^ 2 * (bin (-1 / 2) (n + 1) * (-(v / c) ^ 2) ^ (n + 1))) (m * c ^ 2 * (1 / √(1 - (v / c) ^ 2) - 1)) ∧
    ∑ n ∈ Finset.range 2, m * c ^ 2 * (bin (-1 / 2) (n + 1) * (-(v / c) ^ 2) ^ (n + 1)) = 1 / 2 * m * c ^ 2 * (v / c) ^ 2 + 3 / 8 * m * c ^ 2 * (v / c) ^ 4 ∧
    1 / 2 * m * c ^ 2 * (v / c) ^ 2 + 3 / 8 * m * c ^ 2 * (v / c) ^ 4 = 1 / 2 * m * v ^ 2 + 3 / 8 * (m * v ^ 4 / c ^ 2) := by
  refine ⟨p2e m c _ (by positivity) ((div_lt_one hc).mpr h), ?_, by field_simp⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, bin1, one_add_one_eq_two, bin2]; ring

example := primer2_energija 1 1 0 one_pos le_rfl one_pos

/-- Relativni popravek.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-popravek
besedilo: »Prvi člen je klasična kinetična energija. Relativni popravek je razmerje drugega in prvega člena: $\frac{3/8\,\beta^4}{1/2\,\beta^2} = \frac34\beta^2$.« -/
theorem primer2_popravek (m c β : ℝ) (hc : c ≠ 0) (hβ : β ≠ 0) : 1 / 2 * m * c ^ 2 * β ^ 2 = 1 / 2 * m * (β * c) ^ 2 ∧
    (3 / 8 * β ^ 4) / (1 / 2 * β ^ 2) = 3 / 4 * β ^ 2 ∧ (m ≠ 0 → (3 / 8 * m * c ^ 2 * β ^ 4) / (1 / 2 * m * c ^ 2 * β ^ 2) = 3 / 4 * β ^ 2) := by
  refine ⟨by ring, by field_simp; norm_num, fun hm => by field_simp; norm_num⟩

example := (primer2_popravek 1 1 1 one_ne_zero one_ne_zero).2.2 one_ne_zero

/-- β = 0,1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-stevilka
besedilo: »Pri $\beta = 0{,}1$: $\frac34 \cdot 0{,}01 = 0{,}0075$.« -/
theorem primer2_stevilka : (0.1 : ℝ) ^ 2 = 0.01 ∧ (3 / 4 : ℝ) * 0.01 = 0.0075 := by norm_num

/-- pomozno -/
theorem k99 : 0.994987437 < √0.99 ∧ √0.99 < 0.994987438 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Preizkus.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-preizkus
besedilo: »Preizkus: natančno je $\frac{1}{\sqrt{0{,}99}} - 1 \approx 0{,}0050378$, približek $0{,}005 + 0{,}0000375 = 0{,}0050375$ se ujema na šest decimalk; razliko $3 \cdot 10^{-7}$ pojasni naslednji člen $\frac{5}{16}\beta^6$.« -/
theorem primer2_preizkus : |1 / √0.99 - 1 - 0.0050378| < 0.00000005 ∧ (0.005 : ℝ) + 0.0000375 = 0.0050375 ∧ |(1 / √0.99 - 1 - 0.0050375) - 3 * 10⁻¹ ^ 7| < 0.5 * 10⁻¹ ^ 7 ∧
    (bin (-1 / 2) 3 * (-(0.1 : ℝ) ^ 2) ^ 3 = 5 / 16 * 0.1 ^ 6) := by
  have h := k99
  have h0 : 0 < √0.99 := by linarith [h.1]
  have a1 : 1.00503781 < 1 / √0.99 := by rw [lt_div_iff₀ h0]; linarith [h.2]
  have a2 : 1 / √0.99 < 1.00503782 := by rw [div_lt_iff₀ h0]; linarith [h.1]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num, by
    rw [show (3 : ℝ) * 10⁻¹ ^ 7 = 0.0000003 by norm_num, show (0.5 : ℝ) * 10⁻¹ ^ 7 = 0.00000005 by norm_num, abs_lt]; constructor <;> linarith, by rw [bin3]; norm_num⟩

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer2-odgovor
besedilo: »Odgovor: $E_\mathrm{k} = \frac12 mv^2 + \frac38\frac{mv^4}{c^2} + \dots$; pri $v = 0{,}1\,c$ je relativistični popravek $0{,}75\,\%$ klasične energije.« -/
theorem primer2_odgovor (m c v : ℝ) (hc : 0 < c) (h0 : 0 ≤ v) (h : v < c) :
    HasSum (fun n => m * c ^ 2 * (bin (-1 / 2) (n + 1) * (-(v / c) ^ 2) ^ (n + 1))) (m * c ^ 2 * (1 / √(1 - (v / c) ^ 2) - 1)) ∧
    ∑ n ∈ Finset.range 2, m * c ^ 2 * (bin (-1 / 2) (n + 1) * (-(v / c) ^ 2) ^ (n + 1)) = 1 / 2 * m * v ^ 2 + 3 / 8 * (m * v ^ 4 / c ^ 2) ∧
    (3 / 4 : ℝ) * 0.1 ^ 2 = 0.75 / 100 := by
  obtain ⟨a, b, d⟩ := primer2_energija m c v hc h0 h
  exact ⟨a, b.trans d, by norm_num⟩

example := primer2_odgovor 1 1 0 one_pos le_rfl one_pos

/-! ## Primer 3 -/

/-- ln(1 + x) in geometrijska vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-formula
besedilo: »$\ln(1 + x) = \sum_{n=1}^{\infty} \dfrac{(-1)^{n+1}x^n}{n}$ za $-1 < x \le 1$; geometrijska vrsta $\sum_{j=0}^{\infty} q^j = \dfrac{1}{1 - q}$ za $|q| < 1$.« -/
theorem primer3_formula : (∀ x : ℝ, -1 < x → x ≤ 1 → V0 (fun n => (-1) ^ (n + 1 + 1) * x ^ (n + 1) / ((n + 1 : ℕ) : ℝ)) (log (1 + x))) ∧
    ∀ q : ℝ, |q| < 1 → HasSum (fun j : ℕ => q ^ j) (1 / (1 - q)) := by
  refine ⟨fun x h1 h2 => by simp only [lgob]; exact vlog h1 h2, fun q hq => ?_⟩
  rw [one_div]; exact hasSum_geometric_of_abs_lt_one hq

example := primer3_formula.1 1 (by norm_num) le_rfl
example := primer3_formula.2 0 (by norm_num)

/-- pomozno -/
theorem vlogm {x : ℝ} (h1 : -1 ≤ x) (h2 : x < 1) : V0 (fun n : ℕ => -(x ^ (n + 1) / ((n : ℝ) + 1))) (log (1 - x)) := by
  have := vlog (x := -x) (by linarith) (by linarith)
  rw [← sub_eq_add_neg] at this
  refine this.congr fun m => Finset.sum_congr rfl fun n _ => ?_
  beta_reduce
  have u : (-1 : ℝ) ^ n * (-1) ^ n = 1 := by rw [← mul_pow]; norm_num
  rw [neg_pow x (n + 1), pow_succ (-1 : ℝ) n]; linear_combination (-(x ^ (n + 1) / ((n : ℝ) + 1))) * u

/-- Vrsta za ln(1 − x).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-minus
besedilo: »Iz razvoja z $x \to -x$: $\ln(1 - x) = -x - \frac{x^2}{2} - \frac{x^3}{3} - \dots$ za $-1 \le x < 1$.« -/
theorem primer3_minus (x : ℝ) (h1 : -1 ≤ x) (h2 : x < 1) : V0 (fun n : ℕ => -(x ^ (n + 1) / ((n : ℝ) + 1))) (log (1 - x)) ∧
    ∑ n ∈ Finset.range 3, -(x ^ (n + 1) / ((n : ℝ) + 1)) = -x - x ^ 2 / 2 - x ^ 3 / 3 := by
  refine ⟨vlogm h1 h2, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring

example := primer3_minus 0 (by norm_num) (by norm_num)

/-- pomozno -/
theorem vf {x : ℝ} (hx : |x| < 1) : HasSum (fun k : ℕ => 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) (log ((1 + x) / (1 - x))) := by
  have h := abs_lt.mp hx
  rw [Real.log_div (by linarith) (by linarith)]
  exact (hasSum_log_sub_log_of_abs_lt_one hx).congr_fun fun k => by ring

/-- Vrsta za ln((1 + x)/(1 − x)).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-razlika
besedilo: »Odštejemo: sodi členi se uničijo, lihi podvojijo: $f(x) = 2\left(x + \frac{x^3}{3} + \frac{x^5}{5} + \dots\right) = \sum_{k=0}^{\infty} \frac{2x^{2k+1}}{2k+1}$.« -/
theorem primer3_razlika (x : ℝ) (hx : |x| < 1) : log ((1 + x) / (1 - x)) = log (1 + x) - log (1 - x) ∧
    HasSum (fun k : ℕ => 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) (log ((1 + x) / (1 - x))) ∧
    ∑ k ∈ Finset.range 3, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) = 2 * (x + x ^ 3 / 3 + x ^ 5 / 5) := by
  have h := abs_lt.mp hx
  refine ⟨Real.log_div (by linarith) (by linarith), vf hx, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring

example := primer3_razlika 0 (by norm_num)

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

/-- Območje konvergence.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-obmocje
besedilo: »Oba razvoja veljata hkrati za $|x| < 1$. Pri $x = \pm1$ je vrsta $\pm 2\sum \frac{1}{2k+1}$, ki divergira (primerjava s harmonično vrsto). Območje je $(-1, 1)$.« -/
theorem primer3_obmocje : (∀ k : ℕ, 2 * (1 : ℝ) ^ (2 * k + 1) / (2 * (k : ℝ) + 1) = 2 * (1 / (2 * (k : ℝ) + 1)) ∧
      2 * (-1 : ℝ) ^ (2 * k + 1) / (2 * (k : ℝ) + 1) = -(2 * (1 / (2 * (k : ℝ) + 1)))) ∧
    ∀ x : ℝ, (K0 fun k : ℕ => 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ↔ x ∈ Ioo (-1 : ℝ) 1 := by
  refine ⟨fun k => ⟨by rw [one_pow]; ring, by rw [Odd.neg_one_pow ⟨k, rfl⟩]; ring⟩, fun x => ⟨fun h => ?_, fun h => ⟨_, v0 (vf (abs_lt.mpr h))⟩⟩⟩
  exact abs_lt.mp (not_le.mp fun hx => vfd hx h)

/-- Izbira x = 1/3.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-izbira
besedilo: »(b) Iščemo $x$ z $\frac{1 + x}{1 - x} = 2$: $1 + x = 2 - 2x$, torej $x = \frac13$, kar je daleč od roba.« -/
theorem primer3_izbira (x : ℝ) (hx : x ≠ 1) : ((1 + x) / (1 - x) = 2 ↔ 1 + x = 2 - 2 * x) ∧ (1 + x = 2 - 2 * x ↔ x = 1 / 3) := by
  refine ⟨?_, by constructor <;> intro h <;> linarith⟩
  rw [div_eq_iff (sub_ne_zero.mpr hx.symm)]; constructor <;> intro h <;> linarith

example := primer3_izbira 0 zero_ne_one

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

/-- Sklep na ostanek (prvi del koraka).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-ostanek
besedilo: »Ostanek po členih $k = 0, \dots, m - 1$ ni alternirajoč, zato ga omejimo z geometrijsko vrsto. Ker je $2k + 1 \ge 2m + 1$ za $k \ge m$:« -/
theorem primer3_ostanek (m k : ℕ) (hk : k ≥ m) : 2 * k + 1 ≥ 2 * m + 1 ∧ ∀ x : ℝ, 0 < x → 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1) > 0 :=
  ⟨by omega, fun x hx => by positivity⟩

example := primer3_ostanek 0 0 le_rfl
example := (primer3_ostanek 0 0 le_rfl).2 1 one_pos

/-- Ocena ostanka z geometrijsko vrsto.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-ocena
besedilo: »$$|R| = \sum_{k=m}^{\infty} \frac{2x^{2k+1}}{2k+1} \le \frac{2x^{2m+1}}{2m+1}\sum_{j=0}^{\infty} x^{2j} = \frac{2x^{2m+1}}{(2m+1)(1 - x^2)}.$$« -/
theorem primer3_ocena (x : ℝ) (h0 : 0 < x) (h1 : x < 1) (m : ℕ) :
    HasSum (fun j : ℕ => 2 * x ^ (2 * (j + m) + 1) / (2 * ((j + m : ℕ) : ℝ) + 1))
      (log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ∧
    HasSum (fun j : ℕ => 2 * x ^ (2 * m + 1) / (2 * (m : ℝ) + 1) * x ^ (2 * j)) (2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2))) ∧
    |log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)| ≤ 2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) := by
  obtain ⟨a, b, -, d, e⟩ := ost h0 h1 m
  exact ⟨a, b, by rw [abs_of_pos d]; exact e⟩

example := primer3_ocena (1 / 3) (by norm_num) (by norm_num) 4

/-- Izbira m = 4.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-meja
besedilo: »Pri $x = \frac13$ je $1 - x^2 = \frac89$. Za $m = 3$ je meja $\frac{2 \cdot 3^{-7}}{7 \cdot 8/9} \approx 1{,}5 \cdot 10^{-4}$, premalo; za $m = 4$ je $\frac{2 \cdot 3^{-9}}{9 \cdot 8/9} = \frac{2}{8 \cdot 19\,683} \approx 1{,}27 \cdot 10^{-5}$, dovolj.« -/
theorem primer3_meja : (1 : ℝ) - (1 / 3) ^ 2 = 8 / 9 ∧ |2 * 3⁻¹ ^ 7 / (7 * (8 / 9)) - (1.5 * 10⁻¹ ^ 4 : ℝ)| < 0.05 * 10⁻¹ ^ 4 ∧ (10⁻¹ : ℝ) ^ 4 < 2 * 3⁻¹ ^ 7 / (7 * (8 / 9)) ∧
    2 * 3⁻¹ ^ 9 / (9 * (8 / 9)) = 2 / (8 * 19683 : ℝ) ∧ |2 / (8 * 19683) - (1.27 * 10⁻¹ ^ 5 : ℝ)| < 0.005 * 10⁻¹ ^ 5 ∧ 2 / (8 * 19683) < (10⁻¹ : ℝ) ^ 4 := by
  norm_num [abs_lt]

/-- Štirje členi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-cleni
besedilo: »Seštejemo štiri člene: $\frac23 \approx 0{,}6666667$, $\frac{2}{81} \approx 0{,}0246914$, $\frac{2}{1215} \approx 0{,}0016461$, $\frac{2}{15\,309} \approx 0{,}0001306$.« -/
theorem primer3_cleni : (2 / 3 = 2 * (1 / 3 : ℝ) ∧ 2 / 81 = 2 * (1 / 3 : ℝ) ^ 3 / 3 ∧ 2 / 1215 = 2 * (1 / 3 : ℝ) ^ 5 / 5 ∧ 2 / 15309 = 2 * (1 / 3 : ℝ) ^ 7 / 7) ∧
    |2 / 3 - (0.6666667 : ℝ)| < 0.00000005 ∧ |2 / 81 - (0.0246914 : ℝ)| < 0.00000005 ∧ |2 / 1215 - (0.0016461 : ℝ)| < 0.00000005 ∧
    |2 / 15309 - (0.0001306 : ℝ)| < 0.00000005 := by norm_num [abs_lt]

/-- Vsota.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-vsota
besedilo: »Vsota: $0{,}6666667 + 0{,}0246914 + 0{,}0016461 + 0{,}0001306 = 0{,}6931348$.« -/
theorem primer3_vsota : (0.6666667 : ℝ) + 0.0246914 + 0.0016461 + 0.0001306 = 0.6931348 := by norm_num

/-- pomozno -/
theorem p3l : 0 < log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309) ∧ log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309) ≤ 2 / (8 * 19683) := by
  obtain ⟨-, -, -, d, e⟩ := ost (x := 1 / 3) (by norm_num) (by norm_num) 4
  norm_num [Finset.sum_range_succ] at d e ⊢
  constructor <;> linarith

/-- Prava vrednost.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-prava
besedilo: »Ker so vsi izpuščeni členi pozitivni, je prava vrednost med $0{,}6931348$ in $0{,}6931348 + 0{,}0000127$. Preizkus: $\ln 2 \approx 0{,}6931472$.« -/
theorem primer3_prava : 0.6931348 < log 2 ∧ log 2 < 0.6931348 + 0.0000127 ∧ |log 2 - 0.6931472| < 0.00000005 ∧
    0 < log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309) :=
  ⟨by linarith [log_two_gt_d9], by linarith [log_two_lt_d9], by rw [abs_lt]; constructor <;> linarith [log_two_gt_d9, log_two_lt_d9], p3l.1⟩

/-- Pomožno: napaka pod 1,3·10⁻⁵ se pri tej vrsti začne pri približno 38 461 členih.
pomozno -/
theorem clenov_ln2 : (∀ N : ℕ, N ≤ 38460 → 1.3 * 10⁻¹ ^ 5 < |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)|) ∧
    ∀ N : ℕ, 38462 ≤ N → |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| < 1.3 * 10⁻¹ ^ 5 := by
  constructor
  · intro N hN
    have h : (N : ℝ) ≤ 38460 := by exact_mod_cast hN
    refine lt_of_lt_of_le ?_ (log2ost N).1
    rw [lt_div_iff₀ (by positivity)]; norm_num; linarith
  · intro N hN
    obtain ⟨n, rfl⟩ : ∃ n, N = n + 1 := ⟨N - 1, by omega⟩
    have h : (38461 : ℝ) ≤ n := by exact_mod_cast (by omega : 38461 ≤ n)
    refine lt_of_le_of_lt (log2ost n).2 ?_
    rw [div_lt_iff₀ (by positivity)]; norm_num; linarith

/-- Odgovor primera 3; vrsta 1 − 1/2 + 1/3 − … ima pri 38 460 členih ali manj napako nad 1,3·10⁻⁵, od 38 462 členov naprej pa pod njo.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer3-odgovor
besedilo: »Odgovor: $f(x) = 2\sum_{k=0}^{\infty} \frac{x^{2k+1}}{2k+1}$ na $(-1, 1)$; štirje členi pri $x = \frac13$ dajo $\ln 2 \approx 0{,}69313$ z napako pod $1{,}3 \cdot 10^{-5}$. Vrsta iz točke 6 Razlage bi za isto natančnost potrebovala skoraj $40\,000$ členov.« -/
theorem primer3_odgovor : (∀ x ∈ Ioo (-1 : ℝ) 1, HasSum (fun k : ℕ => 2 * (x ^ (2 * k + 1) / (2 * (k : ℝ) + 1))) (log ((1 + x) / (1 - x)))) ∧
    |log 2 - (2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309)| < 1.3 * 10⁻¹ ^ 5 ∧ |2 / 3 + 2 / 81 + 2 / 1215 + 2 / 15309 - (0.69313 : ℝ)| < 0.000005 ∧
    (∀ N : ℕ, N ≤ 38460 → 1.3 * 10⁻¹ ^ 5 < |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)|) ∧
    ∀ N : ℕ, 38462 ≤ N → |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| < 1.3 * 10⁻¹ ^ 5 := by
  refine ⟨fun x hx => (vf (abs_lt.mpr hx)).congr_fun fun k => by ring, ?_, by norm_num [abs_lt], clenov_ln2⟩
  have h := p3l
  rw [abs_of_pos h.1]; norm_num at h ⊢; linarith [h.2]

example := primer3_odgovor.1 0 (by norm_num)
example := primer3_odgovor.2.2.2.1 0 (by norm_num)
example := primer3_odgovor.2.2.2.2 40000 (by norm_num)

/-! ## Primer 4 -/

/-- Začetka vrst.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer4-formula
besedilo: »$\sin x = x - \dfrac{x^3}{6} + \dots$, $\quad \cos x = 1 - \dfrac{x^2}{2} + \dots$« -/
theorem primer4_formula (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)!) (sin x) ∧
    ∑ k ∈ Finset.range 2, (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)! = x - x ^ 3 / 6 ∧ HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / (2 * k)!) (cos x) ∧
    ∑ k ∈ Finset.range 2, (-1) ^ k * x ^ (2 * k) / (2 * k)! = 1 - x ^ 2 / 2 := by
  refine ⟨Real.hasSum_sin x, ?_, Real.hasSum_cos x, ?_⟩ <;> norm_num [Finset.sum_range_succ, Nat.factorial] <;> ring

/-- Vrsta za x cos x.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer4-xcos
besedilo: »$x\cos x = x - \frac{x^3}{2} + \frac{x^5}{24} - \dots$« -/
theorem primer4_xcos (x : ℝ) : HasSum (fun k : ℕ => x * ((-1) ^ k * x ^ (2 * k) / (2 * k)!)) (x * cos x) ∧
    ∑ k ∈ Finset.range 3, x * ((-1) ^ k * x ^ (2 * k) / (2 * k)!) = x - x ^ 3 / 2 + x ^ 5 / 24 := by
  refine ⟨(Real.hasSum_cos x).mul_left x, ?_⟩
  norm_num [Finset.sum_range_succ, Nat.factorial]; ring

/-- pomozno -/
theorem p4o {x : ℝ} (hx : |x| ≤ 1) : |sin x - x * cos x - x ^ 3 / 3| ≤ |x| ^ 5 / 10 := by
  have h1 := leibnizova_ocena.2.2.1
  have h2 := leibnizova_ocena.2.2.2.1
  have main : ∀ y : ℝ, 0 < y → y ≤ 1 → |sin y - y * cos y - y ^ 3 / 3| ≤ y ^ 5 / 10 := fun y h0 hy => by
    have a := h1 y h0 2 (by norm_num; linarith)
    have b := h2 y h0 2 (by norm_num; linarith)
    norm_num [Finset.sum_range_succ, Nat.factorial] at a b
    rw [abs_le] at a b ⊢
    have e : y * y ^ 4 = y ^ 5 := by ring
    constructor <;> nlinarith [mul_le_mul_of_nonneg_left b.1 h0.le, mul_le_mul_of_nonneg_left b.2 h0.le, pow_pos h0 5]
  rcases lt_trichotomy x 0 with h | rfl | h
  · have := main (-x) (by linarith) (by rw [← abs_of_neg h]; exact hx)
    rw [sin_neg, cos_neg] at this
    rw [abs_of_neg h, ← abs_neg]
    refine le_trans (le_of_eq ?_) this
    congr 1; ring
  · simp
  · rw [abs_of_pos h] at hx ⊢; exact main x h hx

/-- Števec do člena x³; ostanek je reda x⁵.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#primer4-stevec
besedilo: »Števec: $\sin x - x\cos x = \left(x - \frac{x^3}{6}\right) - \left(x - \frac{x^3}{2}\right) + (\text{členi s } x^5 \text{ in višji})$.« -/
theorem primer4_stevec (x : ℝ) : ((x - x ^ 3 / 6) - (x - x ^ 3 / 2) = 1 / 3 * x ^ 3) ∧
    (|x| ≤ 1 → |sin x - x * cos x - ((x - x ^ 3 / 6) - (x - x ^ 3 / 2))| ≤ |x| ^ 5 / 10) := by
  have e : (x - x ^ 3 / 6) - (x - x ^ 3 / 2) = x ^ 3 / 3 := by ring
  exact ⟨by ring, fun h => by rw [e]; exact p4o h⟩

example := (primer4_stevec 0).2 (by norm_num)

/-- Limita je 1/3.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#premisli-limita
besedilo: »Števec je $\left(-\frac16 + \frac12\right)x^3 + \dots = \frac13 x^3 + \dots$, po deljenju z $x^3$ ostane $\frac13$ plus členi, ki gredo z $x$ proti $0$. Limita je $\frac13$. Z L'Hospitalovim pravilom bi potreboval trikratno odvajanje.« -/
theorem premisli_limita : (-1 / 6 + 1 / 2 : ℝ) = 1 / 3 ∧ (∀ x : ℝ, |x| ≤ 1 → |sin x - x * cos x - 1 / 3 * x ^ 3| ≤ |x| ^ 5 / 10) ∧
    Tendsto (fun x : ℝ => (sin x - x * cos x) / x ^ 3) (𝓝[≠] 0) (𝓝 (1 / 3)) := by
  refine ⟨by norm_num, fun x hx => by rw [show 1 / 3 * x ^ 3 = x ^ 3 / 3 by ring]; exact p4o hx, ?_⟩
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have h1 : Tendsto (fun x : ℝ => |x| ^ 2 / 10) (𝓝[≠] 0) (𝓝 0) := by
    have : Continuous fun x : ℝ => |x| ^ 2 / 10 := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h1
  have h2 : ∀ᶠ x : ℝ in 𝓝[≠] 0, |x| ≤ 1 := by
    filter_upwards [nhdsWithin_le_nhds (Metric.closedBall_mem_nhds (0 : ℝ) one_pos)] with x hx
    simpa using hx
  filter_upwards [h2, self_mem_nhdsWithin] with x h3 h4
  have h4 : x ≠ 0 := h4
  have h5 : 0 < |x| := abs_pos.mpr h4
  rw [Real.norm_eq_abs, show (sin x - x * cos x) / x ^ 3 - 1 / 3 = (sin x - x * cos x - x ^ 3 / 3) / x ^ 3 by field_simp, abs_div, abs_pow,
    div_le_iff₀ (by positivity)]
  refine (p4o h3).trans (le_of_eq (by ring))

example := premisli_limita.2.1 0 (by norm_num)

/-! ## Pogoste napake -/

/-- Konvergenca vrste ni enakost s funkcijo.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#napaka-enakost
besedilo: »Pri $\mathrm{e}^{-1/x^2}$ Maclaurinova vrsta konvergira povsod k $0$, funkcija pa ni $0$. Enakost dokažeš z $R_n \to 0$ ali z enoličnostjo, ko vrsto sestaviš iz znanih razvojev.« -/
theorem napaka_enakost : (∀ x : ℝ, V0 (fun n => tc pl 0 n * x ^ n) 0) ∧ (∀ x : ℝ, x ≠ 0 → pl x ≠ 0) ∧
    (∀ (f : ℝ → ℝ) (x : ℝ), Tendsto (fun n => R f 0 n x) atTop (𝓝 0) → V0 (fun n => tc f 0 n * (x - 0) ^ n) (f x)) ∧
    ∀ (f : ℝ → ℝ) (c : ℕ → ℝ) (r : ℝ), 0 < r → (∀ x, |x - 0| < r → V0 (fun n => c n * (x - 0) ^ n) (f x)) → ∀ n, c n = tc f 0 n :=
  ⟨vpl, fun _ hx => (plpos hx).ne', fun _ _ h => vr.mpr h, fun f c r hr h => (enolicnost f c 0 r hr h).2⟩

example := napaka_enakost.2.1 1 one_ne_zero
example := napaka_enakost.2.2.1 sin 0 (squeeze_zero_norm (fun n => osin 0 n) ((tendsto_add_atTop_iff_nat 1).mpr (fakt |(0 : ℝ)|)))
example := napaka_enakost.2.2.2 exp (fun n => 1 / n !) 1 one_pos fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)

/-- pomozno -/
theorem ln3 : (1 + 1 / 2 : ℝ) / (1 - 1 / 2) = 3 := by norm_num

/-- Razvoj zunaj območja.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#napaka-obmocje
besedilo: »$\ln 3 = \ln(1 + 2)$ ni $2 - \frac42 + \frac83 - \dots$: členi $\frac{2^n}{n}$ rastejo in vrsta divergira, čeprav $\ln 3$ obstaja.« -/
theorem napaka_obmocje : (∑ n ∈ Finset.range 3, (-1 : ℝ) ^ n * (2 ^ (n + 1) / ((n : ℝ) + 1)) = 2 - 4 / 2 + 8 / 3) ∧
    (∀ n ≥ 1, (2 : ℝ) ^ n / n ≤ 2 ^ (n + 1) / ((n + 1 : ℕ) : ℝ)) ∧ (¬ K0 fun n => (-1) ^ n * ((2 : ℝ) ^ (n + 1) / ((n : ℝ) + 1))) ∧ exp (log (1 + 2)) = 3 := by
  refine ⟨by norm_num [Finset.sum_range_succ], fun n hn => ?_, logd (by norm_num), by rw [exp_log (by norm_num)]; norm_num⟩
  have h : (1 : ℝ) ≤ n := by exact_mod_cast hn
  rw [div_le_div_iff₀ (by positivity) (by positivity), pow_succ]; push_cast
  nlinarith [pow_pos (two_pos (α := ℝ)) n]

example := napaka_obmocje.2.1 1 le_rfl

/-- Fakulteta pri branju odvodov.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#napaka-fakulteta
besedilo: »**Pozabljena fakulteta pri branju odvodov.** Iz koeficienta $c_n$ je odvod $f^{(n)}(a) = n!\,c_n$, ne $c_n$. Pri $\mathrm{e}^{-x^2}$ je koeficient pri $x^6$ enak $-\frac16$, šesti odvod pa $-120$.« -/
theorem napaka_fakulteta : (∀ (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ), 0 < r → (∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) → ∀ n,
      iteratedDeriv n f a = n ! * c n) ∧ (-1 : ℝ) ^ 3 / 3 ! = -1 / 6 ∧ iteratedDeriv 6 (fun x => exp (-x ^ 2)) 0 = -120 :=
  ⟨fun _ _ _ _ hr h => enol hr h, gauss_odvod.1, gauss6⟩

example := napaka_fakulteta.1 exp (fun n => 1 / n !) 0 1 one_pos fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)

/-- Substitucija v vsak člen.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#napaka-substitucija
besedilo: »**Napačna substitucija.** Pri $\mathrm{e}^{-x^2}$ vstaviš $u = -x^2$ v **vsak** člen: $\frac{u^2}{2!} = \frac{x^4}{2}$, ne $\frac{-x^4}{2}$ in ne $\frac{x^2}{2}$. Predznak je $(-1)^n$, potenca $x^{2n}$.« -/
theorem napaka_substitucija (x : ℝ) : (-x ^ 2) ^ 2 / 2 ! = x ^ 4 / 2 ∧ (∀ n : ℕ, (-x ^ 2) ^ n = (-1) ^ n * x ^ (2 * n)) ∧
    (x ≠ 0 → x ^ 4 / 2 ≠ -x ^ 4 / 2) ∧ (4 : ℝ) ^ 2 / 2 ! ≠ 4 / 2 := by
  refine ⟨by norm_num [Nat.factorial]; ring, fun n => by rw [neg_pow (x ^ 2), ← pow_mul], fun hx h => ?_, by norm_num [Nat.factorial]⟩
  have : 0 < x ^ 4 := by positivity
  linarith

example := (napaka_substitucija 1).2.2.1 one_ne_zero

/-- Pri eˣ (x > 0) in vrsti iz Primera 3 je napaka večja od prvega izpuščenega člena.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#napaka-leibniz
besedilo: »Pri $\mathrm{e}^{x}$ za $x > 0$ ali pri vrsti iz Primera 3 so vsi členi pozitivni in je prava napaka večja od prvega izpuščenega člena« -/
theorem napaka_leibniz (x : ℝ) (hx : 0 < x) (n : ℕ) : (∀ k : ℕ, 0 < x ^ k / k !) ∧ x ^ n / n ! < exp x - ∑ k ∈ Finset.range n, x ^ k / k ! ∧
    (x < 1 → (∀ k : ℕ, 0 < 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) ∧
      2 * x ^ (2 * n + 1) / (2 * (n : ℝ) + 1) < log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range n, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) := by
  refine ⟨fun k => by positivity, ?_, fun h1 => ⟨fun k => by positivity, ?_⟩⟩
  · have a := (hasSum_nat_add_iff' (n + 1)).mpr (vexp x)
    have b := a.summable.tsum_pos (fun j => by positivity) 0 (by positivity)
    rw [a.tsum_eq, Finset.sum_range_succ] at b
    linarith
  · have := (ost hx h1 (n + 1)).2.2.2.1
    rw [Finset.sum_range_succ] at this
    linarith

example := napaka_leibniz (1 / 2) (by norm_num) 1
example := (napaka_leibniz (1 / 2) (by norm_num) 1).2.2 (by norm_num)

/-! ## Povzetek -/

/-- Enakost s funkcijo in omejeni odvodi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#povzetek-ostanek
besedilo: »Taylorjeva vrsta $\sum \frac{f^{(n)}(a)}{n!}(x - a)^n$ je enaka $f(x)$ natanko tedaj, ko $R_n(x) \to 0$; zadostuje $|f^{(n)}| \le M$ za vse $n$ (ker $\frac{r^n}{n!} \to 0$).« -/
theorem povzetek_ostanek : (∀ (f : ℝ → ℝ) (a x : ℝ), V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) (f x) ↔ Tendsto (fun n => R f a n x) atTop (𝓝 0)) ∧
    (∀ (f : ℝ → ℝ) (I : Set ℝ) (M a x : ℝ), I.OrdConnected → (∀ n : ℕ, ∀ t ∈ I, ContDiffAt ℝ n f t) → (∀ n : ℕ, ∀ t ∈ I, |iteratedDeriv n f t| ≤ M) →
      a ∈ I → x ∈ I → V0 (fun n => iteratedDeriv n f a / n ! * (x - a) ^ n) (f x)) ∧ ∀ r : ℝ, Tendsto (fun n : ℕ => r ^ n / n !) atTop (𝓝 0) :=
  ⟨fun _ _ _ => vr, fun _ _ _ _ _ hI hf hM ha hx => vr.mpr (omej hI hf hM ha hx), fakt⟩

example := povzetek_ostanek.2.1 sin univ 1 0 1 ordConnected_univ (fun _ _ _ => Real.contDiff_sin.contDiffAt)
  (fun n t _ => Real.abs_iteratedDeriv_sin_le_one n t) trivial trivial

/-- Vrste za vse x.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#povzetek-vrste
besedilo: »Za vse $x \in \mathbb{R}$: $\mathrm{e}^x = \sum \frac{x^n}{n!}$, $\sin x = \sum \frac{(-1)^k x^{2k+1}}{(2k+1)!}$, $\cos x = \sum \frac{(-1)^k x^{2k}}{(2k)!}$.« -/
theorem povzetek_vrste (x : ℝ) : HasSum (fun n : ℕ => x ^ n / n !) (exp x) ∧ HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k + 1) / (2 * k + 1)!) (sin x) ∧
    HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / (2 * k)!) (cos x) := ⟨vexp x, Real.hasSum_sin x, Real.hasSum_cos x⟩

/-- Logaritem in binomska vrsta.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#povzetek-ln
besedilo: »$\ln(1 + x) = \sum_{n \ge 1} \frac{(-1)^{n+1}x^n}{n}$ na $(-1, 1]$; binomska vrsta $(1 + x)^\alpha = \sum \binom{\alpha}{n}x^n$ za $|x| < 1$.« -/
theorem povzetek_ln : (∀ x ∈ Ioc (-1 : ℝ) 1, V0 (fun n => (-1) ^ (n + 1 + 1) * x ^ (n + 1) / ((n + 1 : ℕ) : ℝ)) (log (1 + x))) ∧
    ∀ α x : ℝ, |x| < 1 → HasSum (fun n => bin α n * x ^ n) ((1 + x) ^ α) := ⟨fun x hx => primer3_formula.1 x hx.1 hx.2, fun _ _ => binv⟩

example := povzetek_ln.1 1 (by norm_num)
example := povzetek_ln.2 1 0 (by norm_num)

/-- Enoličnost.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#povzetek-enolicnost
besedilo: »Enoličnost: vsaka potenčna vrsta, ki predstavlja $f$, je njena Taylorjeva vrsta« -/
theorem povzetek_enolicnost (f : ℝ → ℝ) (c : ℕ → ℝ) (a r : ℝ) (hr : 0 < r) (h : ∀ x, |x - a| < r → V0 (fun n => c n * (x - a) ^ n) (f x)) :
    (∀ n, c n = tc f a n) ∧ ∀ n, iteratedDeriv n f a = n ! * c n := ⟨(enolicnost f c a r hr h).2, enol hr h⟩

example := povzetek_enolicnost exp (fun n => 1 / n !) 0 1 one_pos fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)

/-- Tri ocene napake.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#povzetek-napaka
besedilo: »Napaka: Lagrange $\frac{M|x - a|^{n+1}}{(n+1)!}$; pri alternirajoči vrsti s padajočimi členi prvi izpuščeni člen; sicer primerjava z geometrijsko vrsto.« -/
theorem povzetek_napaka : (∀ (f : ℝ → ℝ) (a x M : ℝ) (n : ℕ), (∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1) f t) →
      (∀ t ∈ uIcc a x, |iteratedDeriv (n + 1) f t| ≤ M) → |R f a n x| ≤ M * |x - a| ^ (n + 1) / (n + 1)!) ∧
    (∀ (b : ℕ → ℝ) (S : ℝ), Antitone b → Tendsto b atTop (𝓝 0) → V0 (fun n => (-1) ^ n * b n) S →
      ∀ n, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * b k| ≤ b n) ∧
    ∀ x : ℝ, 0 < x → x < 1 → ∀ m : ℕ, |log ((1 + x) / (1 - x)) - ∑ k ∈ Finset.range m, 2 * x ^ (2 * k + 1) / (2 * (k : ℝ) + 1)| ≤
      2 * x ^ (2 * m + 1) / ((2 * (m : ℝ) + 1) * (1 - x ^ 2)) :=
  ⟨omejeni_odvodi_dokaz.1, leibnizova_ocena.1, fun x h0 h1 m => (primer3_ocena x h0 h1 m).2.2⟩

example := povzetek_napaka.1 sin 0 1 1 0 (fun _ _ => Real.contDiff_sin.contDiffAt) fun t _ => Real.abs_iteratedDeriv_sin_le_one 1 t
example := povzetek_napaka.2.1 (fun n => 1 / ((n : ℝ) + 1)) (log 2) al2 tendsto_one_div_add_atTop_nhds_zero_nat (by simpa [div_eq_mul_inv] using vrsta_ln2.1)
example := povzetek_napaka.2.2 (1 / 3) (by norm_num) (by norm_num) 4

/-! ## Naloga 1 -/

/-- g(x) = ln(1 + x)/x, g(0) = 1. -/
noncomputable def g (x : ℝ) : ℝ := if x = 0 then 1 else log (1 + x) / x

/-- pomozno -/
theorem vg {x : ℝ} (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) (g x) := by
  rcases eq_or_ne x 0 with rfl | h
  · have : g 0 = (-1) ^ 0 / (((0 : ℕ) : ℝ) + 1) * 0 ^ 0 := by simp [g]
    rw [this]
    exact hasSum_single 0 fun n hn => by rw [zero_pow hn, mul_zero]
  · have := (vlogs hx).div_const x
    unfold g; rw [ite_eq_right h]
    exact this.congr_fun fun n => by rw [pow_succ]; field_simp

/-- Razvoj g.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-razvoj
besedilo: »(a) Za $0 < |x| < 1$ delimo vrsto za $\ln(1 + x)$ z $x$: $g(x) = 1 - \frac{x}{2} + \frac{x^2}{3} - \dots = \sum_{n=0}^{\infty} \frac{(-1)^n x^n}{n+1}$. Pri $x = 0$ je vsota $1 = g(0)$, zato razvoj velja na vsem $(-1, 1)$.« -/
theorem naloga1_razvoj (x : ℝ) (hx : |x| < 1) : (x ≠ 0 → g x = log (1 + x) / x) ∧ g 0 = 1 ∧ HasSum (fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) (g x) ∧
    ∑ n ∈ Finset.range 3, (-1) ^ n / ((n : ℝ) + 1) * x ^ n = 1 - x / 2 + x ^ 2 / 3 := by
  refine ⟨fun h => by unfold g; rw [ite_eq_right h], by simp [g], vg hx, ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; norm_num; ring

example := naloga1_razvoj 0 (by norm_num)
example := (naloga1_razvoj (1 / 2) (by norm_num [abs_lt])).1 (by norm_num)

/-- Polmer 1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-polmer
besedilo: »Polmer: $\left|\frac{c_n}{c_{n+1}}\right| = \frac{n+2}{n+1} \to 1$, torej $R = 1$.« -/
theorem naloga1_polmer : (∀ n : ℕ, |((-1 : ℝ) ^ n / ((n : ℝ) + 1)) / ((-1) ^ (n + 1) / (((n + 1 : ℕ) : ℝ) + 1))| = ((n : ℝ) + 2) / (n + 1)) ∧
    Tendsto (fun n : ℕ => ((n : ℝ) + 2) / (n + 1)) atTop (𝓝 1) ∧ (∀ x : ℝ, |x| < 1 → K0 fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) ∧
    ∀ x : ℝ, 1 < |x| → ¬ K0 fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n := by
  refine ⟨fun n => ?_, ?_, fun x hx => ⟨_, v0 (vg hx)⟩, fun x hx => ?_⟩
  · have h1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have h2 : (0 : ℝ) < (n : ℝ) + 1 + 1 := by positivity
    push_cast
    rw [abs_div, abs_div, abs_div, abs_pow, abs_pow, abs_neg, abs_one, one_pow, one_pow, abs_of_pos h1, abs_of_pos h2]
    field_simp; ring
  · have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_add 1
    rw [add_zero] at h
    refine h.congr fun n => ?_
    have : (n : ℝ) + 1 ≠ 0 := by positivity
    field_simp; ring
  · rintro ⟨S, h⟩
    refine logd hx ⟨x * S, ?_⟩
    have := Tendsto.const_mul x h
    refine this.congr fun m => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun n _ => by beta_reduce; rw [pow_succ]; ring

example := naloga1_polmer.2.2.1 0 (by norm_num)
example := naloga1_polmer.2.2.2 2 (by norm_num)

/-- pomozno -/
theorem g6 : iteratedDeriv 6 g 0 = 6 ! * ((-1) ^ 6 / (((6 : ℕ) : ℝ) + 1)) := enol0 one_pos (fun _ hx => vg hx) 6

/-- Šesti odvod.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-odvod
besedilo: »(b) Po enoličnosti je $g^{(6)}(0) = 6!\,c_6 = 720 \cdot \frac17 = \frac{720}{7} \approx 102{,}86$ (predznak $(-1)^6 = 1$).« -/
theorem naloga1_odvod : iteratedDeriv 6 g 0 = 6 ! * ((-1) ^ 6 / 7) ∧ (6 ! : ℝ) * ((-1) ^ 6 / 7) = 720 * (1 / 7) ∧ (720 : ℝ) * (1 / 7) = 720 / 7 ∧
    |720 / 7 - (102.86 : ℝ)| < 0.005 ∧ (-1 : ℝ) ^ 6 = 1 :=
  ⟨by rw [g6]; norm_num, by norm_num [Nat.factorial], by norm_num, by norm_num [abs_lt], by norm_num⟩

/-- pomozno -/
theorem gint : HasSum (fun n : ℕ => (-1 : ℝ) ^ n * (1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1)))) (∫ x in (0 : ℝ)..1 / 2, g x) := by
  have h := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := MeasureTheory.volume) (a := 0) (b := 1 / 2)
    (F := fun (n : ℕ) (x : ℝ) => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) (f := g) (fun n _ => (1 / 2) ^ n)
    (fun n => (by fun_prop : Continuous fun x : ℝ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n).aestronglyMeasurable)
    (fun n => Eventually.of_forall fun x hx => by
      rw [uIoc_of_le (by norm_num)] at hx
      have h1 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      rw [norm_mul, norm_div, norm_pow, norm_pow, norm_neg, norm_one, one_pow, Real.norm_of_nonneg hx.1.le, Real.norm_of_nonneg (by linarith : (0 : ℝ) ≤ (n : ℝ) + 1)]
      calc 1 / ((n : ℝ) + 1) * x ^ n ≤ 1 * x ^ n := mul_le_mul_of_nonneg_right ((div_le_one (by linarith)).mpr h1) (pow_nonneg hx.1.le _)
        _ ≤ (1 / 2) ^ n := by rw [one_mul]; exact pow_le_pow_left₀ hx.1.le hx.2 n)
    (Eventually.of_forall fun _ _ => summable_geometric_of_lt_one (by norm_num) (by norm_num)) intervalIntegrable_const
    (Eventually.of_forall fun x hx => by
      rw [uIoc_of_le (by norm_num)] at hx
      exact vg (abs_lt.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩))
  refine h.congr_fun fun n => ?_
  rw [intervalIntegral.integral_const_mul, integral_pow, zero_pow (Nat.succ_ne_zero n), sub_zero, one_div_pow]
  field_simp

/-- Integral členoma.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-integral
besedilo: »(c) Interval $[0, \frac12]$ leži znotraj $(-1, 1)$, zato smemo integrirati členoma: $\int_0^{1/2} g = \sum_{n=0}^{\infty} \frac{(-1)^n (1/2)^{n+1}}{(n+1)^2} = \sum_{k=1}^{\infty} \frac{(-1)^{k+1}}{k^2\,2^k}$.« -/
theorem naloga1_integral : HasSum (fun n : ℕ => (-1 : ℝ) ^ n * (1 / 2) ^ (n + 1) / ((n : ℝ) + 1) ^ 2) (∫ x in (0 : ℝ)..1 / 2, g x) ∧
    HasSum (fun n : ℕ => (-1 : ℝ) ^ (n + 1 + 1) / (((n + 1 : ℕ) : ℝ) ^ 2 * 2 ^ (n + 1))) (∫ x in (0 : ℝ)..1 / 2, g x) := by
  constructor
  · exact gint.congr_fun fun n => by rw [one_div_pow]; field_simp
  · exact gint.congr_fun fun n => by rw [pow_succ (-1 : ℝ) (n + 1), pow_succ (-1 : ℝ) n]; push_cast; ring

/-- pomozno -/
theorem bpad : Antitone (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1))) ∧ Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1))) atTop (𝓝 0) := by
  refine ⟨antitone_nat_of_succ_le fun n => ?_, squeeze_zero (fun n => by positivity) (fun n => ?_) tendsto_one_div_add_atTop_nhds_zero_nat⟩
  · refine one_div_le_one_div_of_le (by positivity) (mul_le_mul ?_ (pow_le_pow_right₀ one_le_two (by omega)) (by positivity) (by positivity))
    push_cast; nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  · refine one_div_le_one_div_of_le (by positivity) ?_
    have h1 : (1 : ℝ) ≤ 2 ^ (n + 1) := one_le_pow₀ one_le_two
    have h2 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
    nlinarith [mul_le_mul_of_nonneg_left h1 (sq_nonneg ((n : ℝ) + 1))]

/-- pomozno -/
theorem gleib (n : ℕ) : |(∫ x in (0 : ℝ)..1 / 2, g x) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (1 / (((k : ℝ) + 1) ^ 2 * 2 ^ (k + 1)))| ≤
    1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1)) := leib bpad.1 bpad.2 (v0 gint) n

/-- Leibnizova ocena.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-leibniz
besedilo: »Vrsta je alternirajoča, absolutne vrednosti $b_k = \frac{1}{k^2 2^k}$ padajo proti $0$, zato je napaka največ prvi izpuščeni člen.« -/
theorem naloga1_leibniz : Antitone (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1))) ∧ Tendsto (fun n : ℕ => 1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1))) atTop (𝓝 0) ∧
    ∀ n : ℕ, |(∫ x in (0 : ℝ)..1 / 2, g x) - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ k * (1 / (((k : ℝ) + 1) ^ 2 * 2 ^ (k + 1)))| ≤ 1 / (((n : ℝ) + 1) ^ 2 * 2 ^ (n + 1)) :=
  ⟨bpad.1, bpad.2, gleib⟩

/-- Izbira števila členov.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-izbira
besedilo: »$b_7 = \frac{1}{49 \cdot 128} \approx 1{,}59 \cdot 10^{-4}$ je še prevelik, $b_8 = \frac{1}{64 \cdot 256} \approx 6{,}1 \cdot 10^{-5} < 10^{-4}$. Seštejemo člene $k = 1, \dots, 7$.« -/
theorem naloga1_izbira : (1 / (7 ^ 2 * 2 ^ 7) = 1 / (49 * 128 : ℝ)) ∧ |1 / (49 * 128) - (1.59 * 10⁻¹ ^ 4 : ℝ)| < 0.005 * 10⁻¹ ^ 4 ∧ (10⁻¹ : ℝ) ^ 4 < 1 / (49 * 128) ∧
    (1 / (8 ^ 2 * 2 ^ 8) = 1 / (64 * 256 : ℝ)) ∧ |1 / (64 * 256) - (6.1 * 10⁻¹ ^ 5 : ℝ)| < 0.05 * 10⁻¹ ^ 5 ∧ 1 / (64 * 256) < (10⁻¹ : ℝ) ^ 4 := by norm_num [abs_lt]

/-- Členi.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-cleni
besedilo: »Členi: $0{,}5$; $-0{,}0625$; $0{,}0138889$; $-0{,}0039063$; $0{,}00125$; $-0{,}000434$; $0{,}0001594$.« -/
theorem naloga1_cleni : 1 / (1 ^ 2 * 2 ^ 1) = (0.5 : ℝ) ∧ -(1 / (2 ^ 2 * 2 ^ 2)) = (-0.0625 : ℝ) ∧ |1 / (3 ^ 2 * 2 ^ 3) - (0.0138889 : ℝ)| < 0.00000005 ∧
    |1 / (4 ^ 2 * 2 ^ 4) - (0.0039063 : ℝ)| ≤ 0.00000005 ∧ 1 / (5 ^ 2 * 2 ^ 5) = (0.00125 : ℝ) ∧ |1 / (6 ^ 2 * 2 ^ 6) - (0.000434 : ℝ)| < 0.00000005 ∧
    |1 / (7 ^ 2 * 2 ^ 7) - (0.0001594 : ℝ)| < 0.00000005 := by norm_num [abs_lt, abs_le]

/-- Vsota.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-vsota
besedilo: »Vsota: $0{,}5 - 0{,}0625 + 0{,}0138889 - 0{,}0039063 + 0{,}00125 - 0{,}000434 + 0{,}0001594 = 0{,}448458$.« -/
theorem naloga1_vsota : |0.5 - 0.0625 + 0.0138889 - 0.0039063 + 0.00125 - 0.000434 + 0.0001594 - (0.448458 : ℝ)| < 0.0000005 := by norm_num [abs_lt]

/-- Odgovor naloge 1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-odgovor
besedilo: »Odgovor: $g(x) = \sum_{n \ge 0} \frac{(-1)^n x^n}{n+1}$, $R = 1$; $g^{(6)}(0) = \frac{720}{7}$; integral je približno $0{,}44846$ z napako pod $6{,}1 \cdot 10^{-5}$ (prava vrednost $0{,}448414$).« -/
theorem naloga1_odgovor : (∀ x : ℝ, |x| < 1 → HasSum (fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) (g x)) ∧
    (∀ x : ℝ, 1 < |x| → ¬ K0 fun n : ℕ => (-1) ^ n / ((n : ℝ) + 1) * x ^ n) ∧ iteratedDeriv 6 g 0 = 720 / 7 ∧
    |(∫ x in (0 : ℝ)..1 / 2, g x) - 0.44846| < 6.1 * 10⁻¹ ^ 5 ∧ |(∫ x in (0 : ℝ)..1 / 2, g x) - 0.448414| < 0.0000005 := by
  have h := gleib 14
  norm_num [Finset.sum_range_succ] at h
  rw [abs_le] at h
  refine ⟨fun x hx => vg hx, naloga1_polmer.2.2.2, by rw [g6]; norm_num [Nat.factorial], ?_, ?_⟩ <;> norm_num <;> rw [abs_lt] <;> constructor <;> linarith [h.1, h.2]

example := naloga1_odgovor.1 0 (by norm_num)
example := naloga1_odgovor.2.1 2 (by norm_num)

/-- Opomba k (b).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga1-opomba
besedilo: »koeficient pri $x^6$ je $\frac{(-1)^6}{7}$, ne $\frac{(-1)^7}{7}$.« -/
theorem naloga1_opomba : iteratedDeriv 6 g 0 / 6 ! = (-1) ^ 6 / 7 ∧ (-1 : ℝ) ^ 6 / 7 ≠ (-1) ^ 7 / 7 := by
  refine ⟨?_, by norm_num⟩
  rw [g6]; norm_num [Nat.factorial]

/-! ## Naloga 2 -/

/-- Taylorjeva formula.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-formula
besedilo: »Izrek: naj ima $f$ na intervalu, ki vsebuje $a$ in $x$, odvode do reda $n + 1$. Potem je $f(x) = T_n(x) + R_n(x)$ z $R_n(x) = \frac{f^{(n+1)}(\xi)}{(n+1)!}(x - a)^{n+1}$ za neki $\xi$ med $a$ in $x$.« -/
theorem naloga2_formula (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) (h : ∀ t ∈ uIcc a x, ContDiffAt ℝ n f t)
    (h' : ∀ t ∈ uIoo a x, DifferentiableAt ℝ (iteratedDeriv n f) t) : f x = T f a n x + R f a n x ∧
    ∃ ξ ∈ uIcc a x, (a ≠ x → ξ ∈ uIoo a x) ∧ R f a n x = iteratedDeriv (n + 1) f ξ / (n + 1)! * (x - a) ^ (n + 1) := formula h h'

example := naloga2_formula exp 0 1 1 (fun _ _ => Real.contDiff_exp.contDiffAt)
  fun _ _ => ((Real.contDiff_exp (n := 2)).differentiable_iteratedDeriv 1 (by norm_num)).differentiableAt

/-- pomozno -/
theorem ksi {x ξ : ℝ} (h : ξ ∈ uIcc 0 x) : |ξ| ≤ |x| := by simpa using abs_sub_left_of_mem_uIcc h

/-- Odvod v ξ.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-odvod
besedilo: »Za $f = \exp$, $a = 0$ in izbrani $x$ je $f^{(n+1)}(\xi) = \mathrm{e}^\xi \le \mathrm{e}^{|x|}$, ker je $|\xi| \le |x|$.« -/
theorem naloga2_odvod (n : ℕ) (x ξ : ℝ) (h : ξ ∈ uIcc 0 x) : iteratedDeriv (n + 1) exp ξ = exp ξ ∧ exp ξ ≤ exp |x| ∧ |ξ| ≤ |x| :=
  ⟨dexp _ _, exp_le_exp.mpr ((le_abs_self ξ).trans (ksi h)), ksi h⟩

example := naloga2_odvod 0 1 0 left_mem_uIcc

/-- pomozno -/
theorem oexp (x : ℝ) (n : ℕ) : |R exp 0 n x| ≤ exp |x| * (|x| ^ (n + 1) / (n + 1)!) := by
  have := ocen (f := exp) (a := 0) (x := x) (M := exp |x|) (n := n) (fun _ _ => Real.contDiff_exp.contDiffAt) fun t ht => by
    rw [dexp, abs_of_pos (exp_pos t)]; exact (naloga2_odvod n x t ht).2.1
  rwa [sub_zero, mul_div_assoc] at this

/-- Ocena ostanka.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-ocena
besedilo: »Zato je $|R_n(x)| \le \mathrm{e}^{|x|}\,\frac{|x|^{n+1}}{(n+1)!}$.« -/
theorem naloga2_ocena (x : ℝ) (n : ℕ) : |R exp 0 n x| ≤ exp |x| * (|x| ^ (n + 1) / (n + 1)!) := oexp x n

/-- rⁿ/n! → 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-limita
besedilo: »Za $r = |x|$ in $n \ge N > 2r$ je $\frac{r^{n+1}}{(n+1)!} \le \frac12 \cdot \frac{r^n}{n!}$, zato je $\frac{r^{N+j}}{(N+j)!} \le 2^{-j}\frac{r^N}{N!} \to 0$ za $j \to \infty$.« -/
theorem naloga2_limita (x : ℝ) (N : ℕ) (hN : 2 * |x| < N) : (∀ n ≥ N, |x| ^ (n + 1) / (n + 1)! ≤ 1 / 2 * (|x| ^ n / n !)) ∧
    (∀ j : ℕ, |x| ^ (N + j) / (N + j)! ≤ (1 / 2) ^ j * (|x| ^ N / N !)) ∧ Tendsto (fun j : ℕ => (1 / 2 : ℝ) ^ j * (|x| ^ N / N !)) atTop (𝓝 0) := by
  refine ⟨fun n hn => (raz (abs_nonneg x) hN hn).2, razj (abs_nonneg x) hN, ?_⟩
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)).mul_const (|x| ^ N / N !)

example := naloga2_limita 1 3 (by norm_num)
example := (naloga2_limita 1 3 (by norm_num)).1 3 le_rfl

/-- Sklep.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-sklep
besedilo: »Torej $R_n(x) \to 0$ in po izreku iz točke 2 Razlage vrsta konvergira k $\mathrm{e}^x$.« -/
theorem naloga2_sklep (x : ℝ) : Tendsto (fun n => R exp 0 n x) atTop (𝓝 0) ∧ V0 (fun n => tc exp 0 n * (x - 0) ^ n) (exp x) := by
  have h : Tendsto (fun n => R exp 0 n x) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n => oexp x n) ?_
    simpa using ((tendsto_add_atTop_iff_nat 1).mpr (fakt |x|)).const_mul (exp |x|)
  exact ⟨h, vr.mpr h⟩

/-- pomozno -/
theorem Te (n : ℕ) : R exp 0 n 1 = exp 1 - ∑ k ∈ Finset.range (n + 1), 1 / (k ! : ℝ) := by
  unfold R T tc
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [dexp, exp_zero, sub_zero, one_pow, mul_one]

/-- Ocena pri x = 1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-ena
besedilo: »Pri $x = 1$ je $|R_n(1)| \le \frac{\mathrm{e}}{(n+1)!} < \frac{3}{(n+1)!}$. Zahtevamo $(n+1)! > 3\,000\,000$.« -/
theorem naloga2_ena (n : ℕ) : |R exp 0 n 1| ≤ exp 1 / (n + 1)! ∧ exp 1 / (n + 1)! < 3 / (n + 1)! ∧ (3 / ((n + 1)! : ℝ) < 10⁻¹ ^ 6 ↔ (n + 1)! > 3000000) := by
  have hf : (0 : ℝ) < ((n + 1)! : ℝ) := by positivity
  refine ⟨?_, div_lt_div_of_pos_right (by linarith [exp_one_lt_d9]) hf, ?_⟩
  · have := oexp 1 n
    rwa [abs_one, one_pow, mul_one_div] at this
  · rw [div_lt_iff₀ hf, show (10⁻¹ : ℝ) ^ 6 = 1 / 1000000 by norm_num]
    constructor
    · intro h
      have : (3000000 : ℝ) < ((n + 1)! : ℝ) := by linarith
      exact_mod_cast this
    · intro h
      have : (3000000 : ℝ) < ((n + 1)! : ℝ) := by exact_mod_cast h
      linarith

/-- 10! zadošča.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-izbira
besedilo: »$9! = 362\,880$ je premalo, $10! = 3\,628\,800$ zadošča, torej $n + 1 = 10$ in $n = 9$.« -/
theorem naloga2_izbira : 9 ! = 362880 ∧ ¬ 9 ! > 3000000 ∧ 10 ! = 3628800 ∧ 10 ! > 3000000 ∧ |R exp 0 9 1| < 10⁻¹ ^ 6 := by
  have h := naloga2_ena 9
  have h10 : (9 + 1)! > 3000000 := by decide
  exact ⟨by decide, by decide, by decide, by decide, (h.1.trans_lt h.2.1).trans (h.2.2.mpr h10)⟩

/-- Odgovor naloge 2.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga2-odgovor
besedilo: »Odgovor: seštejemo člene od $\frac{1}{0!}$ do $\frac{1}{9!}$ (deset členov); vsota $2{,}7182815$ se od $\mathrm{e} \approx 2{,}7182818$ razlikuje za $3 \cdot 10^{-7}$.« -/
theorem naloga2_odgovor : |∑ k ∈ Finset.range 10, 1 / (k ! : ℝ) - 2.7182815| < 0.00000005 ∧ |exp 1 - 2.7182818| < 0.00000005 ∧
    |(exp 1 - ∑ k ∈ Finset.range 10, 1 / (k ! : ℝ)) - 3 * 10⁻¹ ^ 7| < 0.5 * 10⁻¹ ^ 7 := by
  have h1 := exp_one_gt_d9
  have h2 := exp_one_lt_d9
  refine ⟨by norm_num [Finset.sum_range_succ, Nat.factorial, abs_lt], by rw [abs_lt]; constructor <;> linarith, ?_⟩
  norm_num [Finset.sum_range_succ, Nat.factorial]
  rw [abs_lt]; constructor <;> linarith

/-! ## Naloga 3 -/

/-- Protiprimer: gladka funkcija, ki na nobeni okolici ni enaka svoji vrsti.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-protiprimer
besedilo: »(a) Ne velja. Protiprimer: $f(x) = \mathrm{e}^{-1/x^2}$ za $x \ne 0$ in $f(0) = 0$.« -/
theorem naloga3_protiprimer : (∀ x : ℝ, pl x = if x = 0 then 0 else exp (-1 / x ^ 2)) ∧ (∀ n : ℕ, ContDiff ℝ n pl) ∧
    ¬ ∃ r > 0, ∀ x : ℝ, |x| < r → V0 (fun n => tc pl 0 n * x ^ n) (pl x) := by
  refine ⟨fun x => rfl, plg', ?_⟩
  rintro ⟨r, hr, h⟩
  have hx : r / 2 ≠ 0 := by positivity
  exact (plpos hx).ne (ena (vpl _) (h (r / 2) (by rw [abs_of_pos (by positivity)]; linarith)))

/-- Oblika odvodov.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-indukcija
besedilo: »Za $x \ne 0$ je z indukcijo vsak odvod oblike $f^{(n)}(x) = P_n\!\left(\frac1x\right)\mathrm{e}^{-1/x^2}$, kjer je $P_n$ polinom: odvod produkta polinoma v $\frac1x$ in $\mathrm{e}^{-1/x^2}$ je spet takšen produkt.« -/
theorem naloga3_indukcija : (∀ n : ℕ, ∃ p : Polynomial ℝ, ∀ x : ℝ, x ≠ 0 → iteratedDeriv n pl x = p.eval (1 / x) * exp (-1 / x ^ 2)) ∧
    ∀ p : Polynomial ℝ, ∃ q : Polynomial ℝ, ∀ x : ℝ, x ≠ 0 → HasDerivAt (fun x : ℝ => p.eval (1 / x) * exp (-1 / x ^ 2)) (q.eval (1 / x) * exp (-1 / x ^ 2)) x := by
  have e : ∀ x : ℝ, x ≠ 0 → pl x = exp (-1 / x ^ 2) := protiprimer.1
  refine ⟨fun n => ?_, fun p => ⟨2 * Polynomial.X ^ 3 * p - Polynomial.X ^ 2 * Polynomial.derivative p, fun x hx => ?_⟩⟩
  · obtain ⟨p, hp⟩ := plo n
    exact ⟨p, fun x hx => by rw [hp, one_div, ← e x hx]⟩
  · have h := pld p x
    rw [e x hx, ← one_div] at h
    refine h.congr_of_eventuallyEq ?_
    filter_upwards [isOpen_ne.mem_nhds hx] with y hy
    rw [e y hy, one_div]

example := naloga3_indukcija.2 1

/-- Limita (1/x)ᵏ e^{−1/x²}.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-limita
besedilo: »Z $u = \frac1x$ je $\lim_{x \to 0} \left(\frac1x\right)^k \mathrm{e}^{-1/x^2} = \lim_{|u| \to \infty} u^k \mathrm{e}^{-u^2} = 0$ za vsak $k$, ker eksponent prevlada nad potenco.« -/
theorem naloga3_limita (k : ℕ) : Tendsto (fun x : ℝ => (1 / x) ^ k * exp (-1 / x ^ 2)) (𝓝[≠] 0) (𝓝 0) ∧ Tendsto (fun u : ℝ => u ^ k * exp (-u ^ 2)) atTop (𝓝 0) ∧
    Tendsto (fun u : ℝ => u ^ k * exp (-u ^ 2)) atBot (𝓝 0) := by
  have h2 : ∀ u : ℝ, u ≠ 0 → (u⁻¹)⁻¹ ^ k * pl u⁻¹ = u ^ k * exp (-u ^ 2) := fun u hu => by
    rw [inv_inv, protiprimer.1 _ (inv_ne_zero hu), inv_pow, div_inv_eq_mul, neg_one_mul]
  refine ⟨((plm k).mono_left nhdsWithin_le_nhds).congr' ?_, ((plm k).comp tendsto_inv_atTop_zero).congr' ?_, ((plm k).comp tendsto_inv_atBot_zero).congr' ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with x hx
    rw [protiprimer.1 x hx, one_div]
  · filter_upwards [eventually_gt_atTop 0] with u hu using h2 u hu.ne'
  · filter_upwards [eventually_lt_atBot 0] with u hu using h2 u hu.ne

/-- Odvodi v 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-nic
besedilo: »V $0$ po definiciji: $f'(0) = \lim_{h \to 0} \frac{f(h) - 0}{h} = \lim \frac1h \mathrm{e}^{-1/h^2} = 0$; enako z indukcijo $f^{(n+1)}(0) = \lim \frac{f^{(n)}(h)}{h} = 0$.« -/
theorem naloga3_nic : Tendsto (fun h : ℝ => (pl h - 0) / h) (𝓝[≠] 0) (𝓝 0) ∧ Tendsto (fun h : ℝ => 1 / h * exp (-1 / h ^ 2)) (𝓝[≠] 0) (𝓝 0) ∧ deriv pl 0 = 0 ∧
    ∀ n : ℕ, Tendsto (fun h : ℝ => iteratedDeriv n pl h / h) (𝓝[≠] 0) (𝓝 0) ∧ iteratedDeriv (n + 1) pl 0 = 0 := by
  have a : ∀ n : ℕ, Tendsto (fun h : ℝ => iteratedDeriv n pl h / h) (𝓝[≠] 0) (𝓝 0) := fun n => by
    obtain ⟨p, hp⟩ := plo n
    refine ((plp (p * Polynomial.X)).mono_left nhdsWithin_le_nhds).congr fun x => ?_
    rw [hp]; simp [div_eq_mul_inv, mul_right_comm]
  refine ⟨by simpa using a 0, by simpa using (naloga3_limita 1).1, ?_, fun n => ⟨a n, plz (n + 1)⟩⟩
  have := plz 1
  rwa [iteratedDeriv_one] at this

/-- Sklep.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-sklep
besedilo: »Vsi koeficienti Maclaurinove vrste so $0$, vrsta je enaka $0$, funkcija pa je za vsak $x \ne 0$ pozitivna. Na nobeni okolici $0$ se ne ujemata.« -/
theorem naloga3_sklep : (∀ n : ℕ, tc pl 0 n = 0) ∧ (∀ x : ℝ, V0 (fun n => tc pl 0 n * x ^ n) 0) ∧ (∀ x : ℝ, x ≠ 0 → 0 < pl x) ∧
    ∀ r > 0, ∃ x : ℝ, |x| < r ∧ pl x ≠ 0 := by
  refine ⟨tcpl, vpl, fun _ => plpos, fun r hr => ⟨r / 2, by rw [abs_of_pos (by positivity)]; linarith, (plpos (by positivity)).ne'⟩⟩

example := naloga3_sklep.2.2.1 1 one_ne_zero
example := naloga3_sklep.2.2.2 1 one_pos

/-- (b) velja; n-krat odvajana vrsta in njeni členi pri x = 0.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-enolicnost
besedilo: »(b) Velja: to je izrek o enoličnosti. Znotraj konvergenčnega intervala smemo vrsto $n$-krat odvajati členoma; pri $x = 0$ ostane le $n!\,c_n$, torej $f^{(n)}(0) = n!\,c_n$.« -/
theorem naloga3_enolicnost (f : ℝ → ℝ) (c : ℕ → ℝ) (h : ∀ x : ℝ, |x| < 1 → V0 (fun n => c n * x ^ n) (f x)) (n : ℕ) : iteratedDeriv n f 0 = n ! * c n ∧
    c n = iteratedDeriv n f 0 / n ! ∧ (∀ x : ℝ, |x| < 1 → V0 (fun m => ((m + n).descFactorial n : ℝ) * c (m + n) * x ^ m) (iteratedDeriv n f x)) ∧
    ∀ m, ((m + n).descFactorial n : ℝ) * c (m + n) * 0 ^ m = if m = 0 then n ! * c n else 0 := by
  have h1 : ∀ x, |x - 0| < 1 → V0 (fun n => c n * (x - 0) ^ n) (f x) := fun x hx => by rw [sub_zero] at hx ⊢; exact h x hx
  refine ⟨enol one_pos h1 n, (enolicnost f c 0 1 one_pos h1).1 n, fun x hx => ?_, fun m => ?_⟩
  · simpa using odvk one_pos h1 n x (by simpa using hx)
  · rcases eq_or_ne m 0 with rfl | hm
    · simp [Nat.descFactorial_self]
    · simp [hm]

example := naloga3_enolicnost exp (fun n => 1 / n !) (fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)) 2

/-- Odgovor.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#naloga3-odgovor
besedilo: »Odgovor: (a) ne velja, odvodi vseh redov ne zadoščajo, potreben je pogoj $R_n \to 0$; (b) velja.« -/
theorem naloga3_odgovor : (∃ f : ℝ → ℝ, (∀ n : ℕ, ContDiff ℝ n f) ∧ ¬ ∃ r > 0, ∀ x : ℝ, |x| < r → V0 (fun n => tc f 0 n * x ^ n) (f x)) ∧
    (∀ (f : ℝ → ℝ) (x : ℝ), V0 (fun n => tc f 0 n * (x - 0) ^ n) (f x) ↔ Tendsto (fun n => R f 0 n x) atTop (𝓝 0)) ∧
    ∀ (f : ℝ → ℝ) (c : ℕ → ℝ), (∀ x : ℝ, |x| < 1 → V0 (fun n => c n * x ^ n) (f x)) → ∀ n, c n = iteratedDeriv n f 0 / n ! :=
  ⟨⟨pl, plg', naloga3_protiprimer.2.2⟩, fun _ _ => vr, fun f c h n => (naloga3_enolicnost f c h n).2.1⟩

example := naloga3_odgovor.2.2 exp (fun n => 1 / n !) fun x _ => by simpa [div_eq_inv_mul] using v0 (vexp x)

/-! ## Drugače -/

/-- pomozno -/
theorem Ts : (∀ x : ℝ, T sin 0 1 x = x) ∧ (∀ x : ℝ, T sin 0 3 x = x - x ^ 3 / 6) ∧ ∀ x : ℝ, T sin 0 5 x = x - x ^ 3 / 6 + x ^ 5 / 120 := by
  have a1 : iteratedDeriv 1 sin 0 = 1 := (sinus_odvodi 0).2.2.1
  have a2 : iteratedDeriv 2 sin 0 = 0 := (sinus_odvodi 0).2.2.2.1
  have a3 : iteratedDeriv 3 sin 0 = -1 := (sinus_odvodi 0).2.2.2.2
  have a4 : iteratedDeriv 4 sin 0 = 0 := (sinus_odvodi 1).2.1
  have a5 : iteratedDeriv 5 sin 0 = 1 := (sinus_odvodi 1).2.2.1
  refine ⟨fun x => ?_, fun x => ?_, fun x => ?_⟩ <;> unfold T tc <;>
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, iteratedDeriv_zero, sin_zero, a1, a2, a3, a4, a5] <;> norm_num [Nat.factorial] <;> ring

/-- Taylorjevi polinomi sinusa.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#slika-sinus
besedilo: »Taylorjeve polinome $T_1 = x$, $T_3 = x - \frac{x^3}{6}$« -/
theorem slika_sinus (x : ℝ) : T sin 0 1 x = x ∧ T sin 0 3 x = x - x ^ 3 / 6 ∧ T sin 0 5 x = x - x ^ 3 / 6 + x ^ 5 / 120 := ⟨Ts.1 x, Ts.2.1 x, Ts.2.2 x⟩

/-- Model diode za majhne signale: tangenta in upor.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#stroka-dioda
besedilo: »dobimo $I \approx I_0\left(1 + \frac{\Delta U}{U_T}\right)$: dioda se pri majhnem $\Delta U$ obnaša kot upor $r_\mathrm{d} = \frac{U_T}{I_0}$, pri $I_0 = 1\,\mathrm{mA}$ okoli $26\,\Omega$.« -/
theorem stroka_dioda : (∀ I₀ U : ℝ, U ≠ 0 → HasDerivAt (fun u : ℝ => I₀ * exp (u / U)) (I₀ / U) 0 ∧ ∀ u : ℝ, I₀ * T exp 0 1 (u / U) = I₀ * (1 + u / U)) ∧
    (∀ I₀ U u : ℝ, I₀ ≠ 0 → U ≠ 0 → u / (I₀ * (1 + u / U) - I₀) = U / I₀ ∨ u = 0) ∧ (25.85 * 10⁻¹ ^ 3 : ℝ) / (1 * 10⁻¹ ^ 3) = 25.85 ∧ |25.85 - (26 : ℝ)| < 0.5 := by
  refine ⟨fun I₀ U hU => ⟨?_, fun u => ?_⟩, fun I₀ U u h1 h2 => ?_, by norm_num, by norm_num [abs_lt]⟩
  · have h := (((hasDerivAt_id (0 : ℝ)).div_const U).exp).const_mul I₀
    refine h.congr_deriv ?_
    simp [div_eq_mul_inv]
  · unfold T tc
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, dexp]
    simp
  · by_cases hu : u = 0
    · exact Or.inr hu
    · left; rw [show I₀ * (1 + u / U) - I₀ = I₀ * u / U by ring]; field_simp

example := stroka_dioda.1 1 1 one_ne_zero
example := stroka_dioda.2.1 1 1 1 one_ne_zero one_ne_zero

/-- Redukcija argumenta: x = k ln 2 + r.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#stroka-kalkulator
besedilo: »Najprej zapišejo $x = k\ln 2 + r$ z $|r| \le \frac{\ln 2}{2} \approx 0{,}35$, nato $\mathrm{e}^x = 2^k\,\mathrm{e}^r$.« -/
theorem stroka_kalkulator (x : ℝ) : (∃ (k : ℤ) (r : ℝ), x = k * log 2 + r ∧ |r| ≤ log 2 / 2 ∧ exp x = 2 ^ k * exp r) ∧ |log 2 / 2 - 0.35| < 0.005 := by
  have h2 : 0 < log 2 := by linarith [log_two_gt_d9]
  refine ⟨⟨round (x / log 2), x - round (x / log 2) * log 2, by ring, ?_, ?_⟩, by rw [abs_lt]; constructor <;> linarith [log_two_gt_d9, log_two_lt_d9]⟩
  · have h := abs_sub_round (x / log 2)
    rw [show x - round (x / log 2) * log 2 = (x / log 2 - round (x / log 2)) * log 2 by field_simp, abs_mul, abs_of_pos h2]
    nlinarith
  · have : (2 : ℝ) ^ round (x / log 2) = exp (round (x / log 2) * log 2) := by
      rw [mul_comm, ← Real.rpow_def_of_pos two_pos, Real.rpow_intCast]
    rw [this, ← exp_add]; ring_nf

/-- Polnjenje kondenzatorja za majhne t.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#stroka-kondenzator
besedilo: »Pri polnjenju kondenzatorja $U = U_0\left(1 - \mathrm{e}^{-t/\tau}\right)$ za $t \ll \tau$ razvoj da $U \approx U_0\,\frac{t}{\tau}$« -/
theorem stroka_kondenzator (U₀ τ : ℝ) (hτ : 0 < τ) : U₀ * (1 - exp (-0 / τ)) = 0 ∧ HasDerivAt (fun t : ℝ => U₀ * (1 - exp (-t / τ))) (U₀ / τ) 0 ∧
    ∀ t : ℝ, 0 < t → t ≤ τ → |(1 - exp (-t / τ)) - t / τ| ≤ (t / τ) ^ 2 / 2 := by
  refine ⟨by simp, ?_, fun t h0 h1 => ?_⟩
  · have h := ((((hasDerivAt_id (0 : ℝ)).neg.div_const τ).exp).const_sub 1).const_mul U₀
    refine h.congr_deriv ?_
    simp [div_eq_mul_inv]
  · have h := leibnizova_ocena.2.1 (t / τ) (by positivity) 2 (by have := (div_le_one hτ).mpr h1; norm_num; linarith)
    norm_num [Finset.sum_range_succ] at h
    rw [neg_div, ← abs_neg]
    refine le_trans (le_of_eq ?_) h
    congr 1; ring

example := stroka_kondenzator 1 1 one_pos
example := (stroka_kondenzator 1 1 one_pos).2.2 1 one_pos le_rfl

/-- Diferencialna enačba binomske vrste.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#natancno-binomska
besedilo: »Iz $(n + 1)\binom{\alpha}{n+1} = (\alpha - n)\binom{\alpha}{n}$ s členoma odvajanjem dobimo $(1 + x)S'(x) = \alpha S(x)$. Za $h(x) = S(x)(1 + x)^{-\alpha}$ je zato $h'(x) = (1 + x)^{-\alpha - 1}\big((1 + x)S' - \alpha S\big) = 0$, torej je $h$ konstantna, $h(0) = S(0) = 1$, in $S(x) = (1 + x)^\alpha$.« -/
theorem natancno_binomska (α : ℝ) : (∀ n : ℕ, ((n : ℝ) + 1) * bin α (n + 1) = (α - n) * bin α n) ∧ ∀ x : ℝ, |x| < 1 →
    HasDerivAt (fun x : ℝ => ∑' n, bin α n * x ^ n) (α * (1 + x) ^ (α - 1)) x ∧ (1 + x) * (α * (1 + x) ^ (α - 1)) = α * ∑' n, bin α n * x ^ n ∧
    HasDerivAt (fun x : ℝ => (∑' n, bin α n * x ^ n) * (1 + x) ^ (-α)) 0 x ∧ (∑' n, bin α n * (0 : ℝ) ^ n) * (1 + 0) ^ (-α) = 1 ∧
    ∑' n, bin α n * x ^ n = (1 + x) ^ α := by
  refine ⟨binr α, fun x hx => ?_⟩
  have h0 : 0 < 1 + x := by linarith [(abs_lt.mp hx).1]
  have ev : ∀ᶠ y : ℝ in 𝓝 x, |y| < 1 := (isOpen_lt continuous_abs continuous_const).mem_nhds hx
  refine ⟨?_, ?_, ?_, ?_, (binv hx).tsum_eq⟩
  · have h := ((hasDerivAt_id x).const_add 1).rpow_const (p := α) (Or.inl h0.ne')
    refine (h.congr_of_eventuallyEq ?_).congr_deriv (by simp)
    filter_upwards [ev] with y hy using (binv hy).tsum_eq
  · rw [(binv hx).tsum_eq, rpow_sub_one h0.ne']; field_simp
  · refine (hasDerivAt_const x (1 : ℝ)).congr_of_eventuallyEq ?_
    filter_upwards [ev] with y hy
    have hy0 : 0 < 1 + y := by linarith [(abs_lt.mp hy).1]
    rw [(binv hy).tsum_eq, ← rpow_add hy0, add_neg_cancel, rpow_zero]
  · rw [(binv (x := 0) (by norm_num)).tsum_eq, add_zero, one_rpow, one_rpow, mul_one]

example := (natancno_binomska 1).2 0 (by norm_num)

/-- e^{−1/x²} je gladka, a v 0 ni analitična.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#natancno-analiticne
besedilo: »Funkcija $\mathrm{e}^{-1/x^2}$ je gladka, ni pa analitična v $0$.« -/
theorem natancno_analiticne : (∀ n : ℕ, ContDiff ℝ n pl) ∧ ¬ ∃ r > 0, ∀ x : ℝ, |x| < r → V0 (fun n => tc pl 0 n * x ^ n) (pl x) := naloga3_protiprimer.2

/-- 1/(1 + x²): konvergenca le za |x| < 1, ničli imenovalca ±i.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#natancno-polmer
besedilo: »Funkcija je na vsej realni osi lepa, pa vendar njena vrsta $1 - x^2 + x^4 - \dots$ konvergira le za $|x| < 1$. Razlog je v kompleksni ravnini: imenovalec je $0$ pri $x = \pm\mathrm{i}$, ki sta od $0$ oddaljena za $1$.« -/
theorem natancno_polmer : (∀ x : ℝ, 1 + x ^ 2 ≠ 0) ∧ (∀ x : ℝ, |x| < 1 → HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) (1 / (1 + x ^ 2))) ∧
    (∀ x : ℝ, 1 ≤ |x| → ¬ K0 fun n : ℕ => (-1) ^ n * x ^ (2 * n)) ∧ (∀ z : ℂ, 1 + z ^ 2 = 0 ↔ z = Complex.I ∨ z = -Complex.I) ∧ ‖Complex.I‖ = 1 ∧ ‖-Complex.I‖ = 1 := by
  refine ⟨fun x => by positivity, fun x hx => ?_, fun x hx hk => ?_, fun z => ?_, by simp, by simp⟩
  · have h := vgeo (x := x ^ 2) (by rw [abs_pow]; exact pow_lt_one₀ (abs_nonneg x) hx two_ne_zero)
    exact h.congr_fun fun n => by rw [pow_mul]
  · have h := (pot hk).abs
    rw [abs_zero] at h
    have : ∀ n : ℕ, 1 ≤ |(-1) ^ n * x ^ (2 * n)| := fun n => by
      rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_pow]; exact one_le_pow₀ hx
    linarith [ge_of_tendsto' h this]
  · have e : 1 + z ^ 2 = (z - Complex.I) * (z + Complex.I) := by ring_nf; rw [Complex.I_sq]; ring
    rw [e, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

example := natancno_polmer.2.1 0 (by norm_num)
example := natancno_polmer.2.2.1 1 (by norm_num)

/-- Ostanek v integralski obliki; f ima med a in x zvezne odvode do reda n + 1.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#natancno-integral
besedilo: »$$R_n(x) = \frac{1}{n!}\int_a^x (x - t)^n f^{(n+1)}(t)\,\mathrm{d}t.$$« -/
theorem natancno_integral (f : ℝ → ℝ) (a x : ℝ) (n : ℕ) (hf : ∀ t ∈ uIcc a x, ContDiffAt ℝ (n + 1 : ℕ) f t) :
    R f a n x = 1 / n ! * ∫ t in a..x, (x - t) ^ n * iteratedDeriv (n + 1) f t := by
  rcases eq_or_ne a x with rfl | hx
  · unfold R T
    rw [Finset.sum_range_succ', Finset.sum_eq_zero fun k _ => by rw [sub_self, zero_pow (Nat.succ_ne_zero k), mul_zero]]
    simp [tc]
  · have hu : UniqueDiffOn ℝ (uIcc a x) := uniqueDiffOn_uIcc hx
    have h := taylor_integral_remainder (x₀ := a) (x := x) (fun t ht => (hf t ht).contDiffWithinAt)
    have e : taylorWithinEval f n (uIcc a x) a x = T f a n x := by
      rw [taylor_within_apply]
      refine Finset.sum_congr rfl fun k hk => ?_
      have hk' : ((k : ℕ) : WithTop ℕ∞) ≤ ((n + 1 : ℕ) : WithTop ℕ∞) := by exact_mod_cast (Finset.mem_range.mp hk).le
      rw [iteratedDerivWithin_eq_iteratedDeriv hu ((hf a left_mem_uIcc).of_le hk') left_mem_uIcc]
      unfold tc; rw [smul_eq_mul]; ring
    rw [e] at h
    unfold R
    rw [h, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [iteratedDerivWithin_eq_iteratedDeriv hu (hf t ht) ht, smul_eq_mul]; ring

example := natancno_integral exp 0 1 1 fun _ _ => Real.contDiff_exp.contDiffAt

/-! ## Preveri se -/

/-- To je vrsta za cos x.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-1a
besedilo: »To je vrsta za $\cos x$: imenovalci so $(2k)!$, pri $\mathrm{e}^{-x^2}$ pa $k!$, ker vstaviš $u = -x^2$ v $\frac{u^k}{k!}$.« -/
theorem preveri_1a (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / (2 * k)!) (cos x) ∧ HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / k !) (exp (-x ^ 2)) ∧
    ∀ k : ℕ, (-x ^ 2) ^ k / k ! = (-1) ^ k * x ^ (2 * k) / k ! :=
  ⟨Real.hasSum_cos x, (gauss x).1, fun k => by rw [neg_pow (x ^ 2), ← pow_mul]⟩

/-- Geometrijska vrsta za 1/(1 + x²).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-1b
besedilo: »To je geometrijska vrsta za $\frac{1}{1 + x^2}$; manjkajo fakultete iz vrste za $\mathrm{e}^u$.« -/
theorem preveri_1b (x : ℝ) (hx : |x| < 1) : HasSum (fun n : ℕ => (-1) ^ n * x ^ (2 * n)) (1 / (1 + x ^ 2)) := natancno_polmer.2.1 x hx

example := preveri_1b 0 (by norm_num)

/-- Prava vrsta za e^{−x²}.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-1
besedilo: »V $\mathrm{e}^u = \sum \frac{u^k}{k!}$ vstavimo $u = -x^2$: člen je $\frac{(-1)^k x^{2k}}{k!}$. Po enoličnosti je to prava Maclaurinova vrsta.« -/
theorem preveri_1 : (∀ (x : ℝ) (k : ℕ), (-x ^ 2) ^ k / k ! = (-1) ^ k * x ^ (2 * k) / k !) ∧ (∀ x : ℝ, HasSum (fun k : ℕ => (-1) ^ k * x ^ (2 * k) / k !) (exp (-x ^ 2))) ∧
    ∀ n : ℕ, tc (fun x => exp (-x ^ 2)) 0 n = if n % 2 = 0 then (-1) ^ (n / 2) / ((n / 2)! : ℝ) else 0 := by
  refine ⟨fun x => (preveri_1a x).2.2, fun x => (gauss x).1, fun n => ?_⟩
  unfold tc
  rw [enol0 one_pos (fun x _ => redka two_pos (vgauss x)) n, mul_div_assoc, mul_comm, div_mul_cancel₀ _ (by positivity)]

/-- pomozno -/
theorem k102 : 1.00995049 < √1.02 ∧ √1.02 < 1.0099505 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Člen x/2 smo že upoštevali.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-2a
besedilo: »To je velikost člena $\frac{x}{2}$, ki smo ga že upoštevali; napaka je prvi izpuščeni člen $\frac{x^2}{8}$.« -/
theorem preveri_2a : (0.02 : ℝ) / 2 = 1 * 10⁻¹ ^ 2 ∧ (0.02 : ℝ) ^ 2 / 8 = 5 * 10⁻¹ ^ 5 ∧ bin (1 / 2) 2 * 0.02 ^ 2 = -(0.02 ^ 2 / 8) := by
  rw [bin2]; norm_num

/-- x²/2 ni pravi člen.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-2b
besedilo: »To je $x^2/2$, kot pri vrsti za $\mathrm{e}^x$; binomski koeficient pri $x^2$ za $\alpha = \frac12$ je $-\frac18$.« -/
theorem preveri_2b : (0.02 : ℝ) ^ 2 / 2 = 2 * 10⁻¹ ^ 4 ∧ tc exp 0 2 = 1 / 2 ∧ bin (1 / 2) 2 = -1 / 8 := by
  refine ⟨by norm_num, by unfold tc; rw [dexp, exp_zero]; norm_num [Nat.factorial], by rw [bin2]; norm_num⟩

/-- Napaka približka √1,02 ≈ 1,01.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-2
besedilo: »$\sqrt{1 + x} = 1 + \frac{x}{2} - \frac{x^2}{8} + \dots$; pri $x = 0{,}02$ je izpuščeni člen $\frac{0{,}0004}{8} = 5 \cdot 10^{-5}$. Res je $\sqrt{1{,}02} \approx 1{,}009950$.« -/
theorem preveri_2 : (∀ x : ℝ, |x| < 1 → HasSum (fun n => bin (1 / 2) n * x ^ n) √(1 + x) ∧ ∑ n ∈ Finset.range 3, bin (1 / 2) n * x ^ n = 1 + x / 2 - x ^ 2 / 8) ∧
    (0.02 : ℝ) ^ 2 / 8 = 0.0004 / 8 ∧ (0.0004 : ℝ) / 8 = 5 * 10⁻¹ ^ 5 ∧ |√1.02 - 1.009950| < 0.0000005 ∧ |(1.01 - √1.02) - 5 * 10⁻¹ ^ 5| < 0.5 * 10⁻¹ ^ 5 := by
  have h := k102
  refine ⟨fun x hx => ⟨vkor hx, ?_⟩, by norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · simp only [Finset.sum_range_succ, Finset.sum_range_zero, bin0, bin1, bin2]; ring
  · rw [show (5 : ℝ) * 10⁻¹ ^ 5 = 0.00005 by norm_num, show (0.5 : ℝ) * 10⁻¹ ^ 5 = 0.000005 by norm_num, abs_lt]; constructor <;> linarith

example := preveri_2.1 0 (by norm_num)

/-- Potrebni pogoj; členi 2ⁿ/n rastejo.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-3a
besedilo: »Alternirajoča vrsta konvergira le, če gredo členi proti $0$; tu členi $\frac{2^n}{n}$ rastejo.« -/
theorem preveri_3a : (∀ b : ℕ → ℝ, K0 (fun n => (-1) ^ n * b n) → Tendsto b atTop (𝓝 0)) ∧ ∀ n ≥ 1, (2 : ℝ) ^ n / n ≤ 2 ^ (n + 1) / ((n + 1 : ℕ) : ℝ) := by
  refine ⟨fun b h => ?_, napaka_obmocje.2.1⟩
  have h1 := (pot h).abs
  rw [abs_zero] at h1
  refine squeeze_zero_norm (fun n => le_of_eq ?_) h1
  rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, Real.norm_eq_abs]

example := preveri_3a.1 (fun n => 1 / ((n : ℝ) + 1)) ⟨log 2, by simpa [div_eq_mul_inv] using vrsta_ln2.1⟩
example := preveri_3a.2 1 le_rfl

/-- ln 3 z vrsto iz Primera 3.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-3b
besedilo: »Lahko: $\ln 3 = \ln\frac{1 + 1/2}{1 - 1/2} = 2\left(\frac12 + \frac{1}{24} + \dots\right)$, kot v Primeru 3.« -/
theorem preveri_3b : (1 + 1 / 2 : ℝ) / (1 - 1 / 2) = 3 ∧ HasSum (fun k : ℕ => 2 * (1 / 2 : ℝ) ^ (2 * k + 1) / (2 * (k : ℝ) + 1)) (log 3) ∧
    ∑ k ∈ Finset.range 2, 2 * (1 / 2 : ℝ) ^ (2 * k + 1) / (2 * (k : ℝ) + 1) = 2 * (1 / 2 + 1 / 24) := by
  refine ⟨ln3, ?_, by norm_num [Finset.sum_range_succ]⟩
  have := vf (x := 1 / 2) (by norm_num [abs_lt])
  rwa [ln3] at this

/-- Pri x = 2 vrsta divergira.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-3
besedilo: »Razvoj velja le za $-1 < x \le 1$. Pri $x = 2$ členi $\frac{2^n}{n}$ ne gredo proti $0$, zato vrsta po potrebnem pogoju divergira. Obstoj funkcijske vrednosti ne zagotavlja konvergence vrste.« -/
theorem preveri_3 : (∀ x : ℝ, (K0 fun n : ℕ => (-1) ^ n * (x ^ (n + 1) / ((n : ℝ) + 1))) ↔ -1 < x ∧ x ≤ 1) ∧
    (∀ x : ℝ, -1 < x → x ≤ 1 → V0 (fun n => (-1) ^ n * (x ^ (n + 1) / (n + 1))) (log (1 + x))) ∧ (¬ Tendsto (fun n : ℕ => (2 : ℝ) ^ n / n) atTop (𝓝 0)) ∧
    ¬ K0 fun n : ℕ => (-1) ^ n * ((2 : ℝ) ^ (n + 1) / ((n : ℝ) + 1)) := by
  refine ⟨fun x => ⟨fun h => ?_, fun h => ⟨_, vlog h.1 h.2⟩⟩, fun x => vlog, fun h => ?_, logd (by norm_num)⟩
  · have h1 : |x| ≤ 1 := not_lt.mp fun hx => logd hx h
    rw [abs_le] at h1
    refine ⟨lt_of_le_of_ne h1.1 fun e => ?_, h1.2⟩
    rw [← e] at h
    exact logaritem_rob.2.2.2.1 h
  · have h1 : ∀ n : ℕ, 1 ≤ n → (2 : ℝ) ≤ 2 ^ n / n := fun n hn => by
      induction n, hn using Nat.le_induction with
      | base => norm_num
      | succ n hn ih => exact ih.trans (napaka_obmocje.2.1 n hn)
    linarith [ge_of_tendsto h (eventually_atTop.mpr ⟨1, h1⟩)]

example := preveri_3.2.1 1 (by norm_num) le_rfl

/-- (1 + x)² je polinom.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-4a
besedilo: »$(1 + x)^2 = 1 + 2x + x^2$ je polinom, pri $x^2$ ima koeficient $1$, ne $2$.« -/
theorem preveri_4a (x : ℝ) : (1 + x) ^ 2 = 1 + 2 * x + x ^ 2 ∧ (2 : ℝ) ^ 2 / 2 ! = 2 ∧ (1 : ℝ) ≠ 2 := ⟨by ring, by norm_num [Nat.factorial], by norm_num⟩

/-- Vrsta za 1/(1 − 2x).
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-4b
besedilo: »Ta funkcija ima vrsto $\sum (2x)^n$ brez fakultet: $1 + 2x + 4x^2 + \dots$« -/
theorem preveri_4b (x : ℝ) (hx : |x| < 1 / 2) : HasSum (fun n : ℕ => (2 * x) ^ n) (1 / (1 - 2 * x)) ∧ ∑ n ∈ Finset.range 3, (2 * x) ^ n = 1 + 2 * x + 4 * x ^ 2 := by
  refine ⟨primer3_formula.2 (2 * x) (by rw [abs_mul, abs_two]; linarith), ?_⟩
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]; ring

example := preveri_4b 0 (by norm_num)

/-- ∑ uⁿ/n! = eᵘ z u = 2x.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-4
besedilo: »$\sum \frac{u^n}{n!} = \mathrm{e}^u$ z $u = 2x$. Po enoličnosti je to edina funkcija s to vrsto (na območju konvergence, ki je vsa realna os).« -/
theorem preveri_4 : (∀ u : ℝ, HasSum (fun n : ℕ => u ^ n / n !) (exp u)) ∧ (∀ x : ℝ, HasSum (fun n : ℕ => (2 * x) ^ n / n !) (exp (2 * x))) ∧
    ∀ f : ℝ → ℝ, (∀ x : ℝ, V0 (fun n : ℕ => (2 * x) ^ n / n !) (f x)) → f = fun x => exp (2 * x) :=
  ⟨vexp, fun _ => vexp _, fun _ h => funext fun x => ena (h x) (v0 (vexp _))⟩

example := preveri_4.2.2 (fun x => exp (2 * x)) fun _ => v0 (vexp _)

/-- pomozno -/
theorem vsk (x : ℝ) : HasSum (fun k : ℕ => (-1) ^ k / (2 * k + 1)! * x ^ (4 * k + 2)) (sin (x ^ 2)) :=
  (Real.hasSum_sin (x ^ 2)).congr_fun fun k => by rw [← pow_mul]; ring

/-- pomozno -/
theorem sk6 : iteratedDeriv 6 (fun x => sin (x ^ 2)) 0 = -120 := by
  rw [enol0 one_pos (fun x _ => redka (by norm_num) (vsk x)) 6]
  norm_num [Nat.factorial]

/-- Koeficient ni odvod.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-5a
besedilo: »To je koeficient pri $x^6$; odvod je $6!$-krat večji: $f^{(6)}(0) = 6!\,c_6$.« -/
theorem preveri_5a : tc (fun x => sin (x ^ 2)) 0 6 = -1 / 6 ∧ iteratedDeriv 6 (fun x => sin (x ^ 2)) 0 = 6 ! * tc (fun x => sin (x ^ 2)) 0 6 := by
  have h : tc (fun x => sin (x ^ 2)) 0 6 = -1 / 6 := by unfold tc; rw [sk6]; norm_num [Nat.factorial]
  exact ⟨h, by rw [h, sk6]; norm_num [Nat.factorial]⟩

/-- sin(x²) je soda, lihi odvodi v 0 so nič.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-5b
besedilo: »$\sin(x^2)$ je soda funkcija, zato so ničelni lihi odvodi; šesti odvod je sod.« -/
theorem preveri_5b : (∀ x : ℝ, sin ((-x) ^ 2) = sin (x ^ 2)) ∧ ∀ k : ℕ, iteratedDeriv (2 * k + 1) (fun x => sin (x ^ 2)) 0 = 0 := by
  refine ⟨fun x => by rw [neg_sq], fun k => ?_⟩
  rw [enol0 one_pos (fun x _ => redka (by norm_num) (vsk x)) (2 * k + 1), ite_eq_right (by omega), mul_zero]

/-- f⁽⁶⁾(0) = −120.
trditev: UNI-ULFKKT-MAT/taylorjeva-vrsta#preveri-5
besedilo: »$\sin(x^2) = x^2 - \frac{x^6}{6} + \dots$, zato je $c_6 = -\frac16$ in $f^{(6)}(0) = 720 \cdot \left(-\frac16\right) = -120$.« -/
theorem preveri_5 : (∀ x : ℝ, HasSum (fun k : ℕ => (-1) ^ k / (2 * k + 1)! * x ^ (4 * k + 2)) (sin (x ^ 2)) ∧
      ∑ k ∈ Finset.range 2, (-1) ^ k / ((2 * k + 1)! : ℝ) * x ^ (4 * k + 2) = x ^ 2 - x ^ 6 / 6) ∧
    tc (fun x => sin (x ^ 2)) 0 6 = -1 / 6 ∧ iteratedDeriv 6 (fun x => sin (x ^ 2)) 0 = 720 * (-1 / 6) ∧ (720 : ℝ) * (-1 / 6) = -120 := by
  refine ⟨fun x => ⟨vsk x, ?_⟩, preveri_5a.1, by rw [sk6]; norm_num, by norm_num⟩
  norm_num [Finset.sum_range_succ, Nat.factorial]; ring

end Evklid.Lekcije.UNI_ULFKKT_MAT.TaylorjevaVrsta
