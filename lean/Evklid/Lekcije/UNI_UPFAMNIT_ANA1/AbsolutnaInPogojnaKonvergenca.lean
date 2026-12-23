/-
vir: content/lessons/UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca.md
sha256: 1f654366baa405ffcd1acd137b92660955ac3f77696946c8857cbf7d3ec0be55
Model: `V1 a S` pomeni ∑_{n≥1} aₙ = S (delne vsote a₁ + … + aₙ gredo proti S), `K1 a` konvergenco, `¬ K1 a` divergenco; `V0`, `K0` enako od n = 0.
Absolutna konvergenca je `AK a` = K1 |aₙ|, pogojna `PK a` = K1 a ∧ ¬ AK a. ⁿ√aₙ je aₙ^(1/n), »pada« pomeni a_{n+1} ≤ aₙ za n ≥ 1. Preureditev
»dva plusa, en minus« je zaporedje členov a(pr j), kjer je pr dokazano bijekcija na {1, 2, …}. Enote (m) so izpuščene; »≈« je dokazan z mejo.
Ni v Leanu: Riemannov izrek (vsaka pogojno konvergentna vrsta se da preurediti do poljubne vsote ali divergence), njegova skica in vse vrstice, ki ga
navajajo; korak iz dokaza Dirichletovega izreka, da se delna vsota preureditve od S razlikuje za manj kot 2ε (izrek sam je dokazan z
neskončnimi vsotami iz Mathlib); povzročna razlaga Lukovega strežnika, analogija z vlečenjem vrvi, navodila in seznam za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_ANA1.AbsolutnaInPogojnaKonvergenca

open Filter Topology Real

/-- ∑_{n≥0} aₙ = S. -/
def V0 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a k) atTop (𝓝 S)

/-- ∑_{n≥1} aₙ = S. -/
def V1 (a : ℕ → ℝ) (S : ℝ) : Prop := Tendsto (fun n => ∑ k ∈ Finset.range n, a (k + 1)) atTop (𝓝 S)

/-- Vrsta ∑_{n≥0} aₙ konvergira. -/
def K0 (a : ℕ → ℝ) : Prop := ∃ S, V0 a S

/-- Vrsta ∑_{n≥1} aₙ konvergira. -/
def K1 (a : ℕ → ℝ) : Prop := ∃ S, V1 a S

/-- pomozno -/
theorem v0 {a : ℕ → ℝ} {S : ℝ} (h : HasSum a S) : V0 a S := h.tendsto_sum_nat

/-- pomozno -/
theorem v1 {a : ℕ → ℝ} {S : ℝ} (h : HasSum (fun n => a (n + 1)) S) : V1 a S := h.tendsto_sum_nat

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
theorem enolicna {a : ℕ → ℝ} {S T : ℝ} (h : V0 a S) (h' : V0 a T) : S = T := tendsto_nhds_unique h h'

/-- Potrebni pogoj.
pomozno -/
theorem pot {a : ℕ → ℝ} (h : K0 a) : Tendsto a atTop (𝓝 0) := by
  obtain ⟨S, h⟩ := h
  have h1 := (h.comp (tendsto_add_atTop_nat 1)).sub h
  rw [sub_self] at h1
  refine h1.congr fun n => ?_
  simp [Finset.sum_range_succ]

/-- Sprememba končno mnogo členov ne vpliva na konvergenco.
pomozno -/
theorem koncno {a b : ℕ → ℝ} (N : ℕ) (h : ∀ n ≥ N, a n = b n) (ha : K0 a) : K0 b := by
  obtain ⟨S, hS⟩ := ha
  refine ⟨S + (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k), ?_⟩
  refine (hS.add_const (∑ k ∈ Finset.range N, b k - ∑ k ∈ Finset.range N, a k)).congr' ?_
  filter_upwards [eventually_ge_atTop N] with n hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
  simp only [Finset.sum_range_add]
  rw [Finset.sum_congr rfl fun k _ => h (N + k) (Nat.le_add_right _ _)]
  ring

/-- Harmonična vrsta divergira.
pomozno -/
theorem harm : ¬ K1 fun n => 1 / (n : ℝ) := by
  rw [k1_sum fun n => by positivity]; exact Real.not_summable_one_div_natCast

/-- pomozno -/
theorem pser (p : ℝ) : (K1 fun n => 1 / (n : ℝ) ^ p) ↔ 1 < p := by
  rw [k1_sum fun n => by positivity]; exact Real.summable_one_div_nat_rpow

/-- pomozno -/
theorem pser2 : K1 fun n => 1 / (n : ℝ) ^ 2 := by
  rw [k1_sum fun n => by positivity]; exact Real.summable_one_div_nat_pow.mpr one_lt_two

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

/-- Primerjalni kriterij (od nekod naprej).
pomozno -/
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

/-- Kvocientni kriterij.
pomozno -/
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
theorem kvoc1 : Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) := by
    refine tendsto_natCast_div_add_atTop (1 : ℝ) |>.congr fun n => ?_
    push_cast
    rw [div_div_eq_mul_div, div_one, one_div, inv_mul_eq_div]
  refine ⟨h, ?_⟩
  have h2 := h.pow 2
  rw [one_pow] at h2
  exact h2.congr fun n => by rw [div_pow, div_pow, div_pow, one_pow]

/-- pomozno -/
theorem koren {a : ℕ → ℝ} {L : ℝ} (h0 : ∀ n ≥ 1, 0 ≤ a n) (h : Tendsto (fun n : ℕ => a n ^ (1 / (n : ℝ))) atTop (𝓝 L)) :
    (L < 1 → K1 a) ∧ (1 < L → ¬ K1 a) := by
  have e : ∀ n ≥ 1, (a n ^ (1 / (n : ℝ))) ^ n = a n := fun n hn => by
    rw [one_div]; exact Real.rpow_inv_natCast_pow (h0 n hn) (by omega)
  have hL0 : 0 ≤ L := ge_of_tendsto h (eventually_atTop.2 ⟨1, fun n hn => Real.rpow_nonneg (h0 n hn) _⟩)
  constructor
  · intro hL
    obtain ⟨q, hq1, hq2⟩ := exists_between hL
    refine k1_k0.mpr (prim (b := fun n => 1 * q ^ n) ?_
      ((geoK one_ne_zero q).mpr (by rw [abs_of_pos (hL0.trans_lt hq1)]; exact hq2)))
    filter_upwards [h.eventually_lt_const hq1, eventually_ge_atTop 1] with n h1 h2
    refine ⟨h0 n h2, ?_⟩
    rw [one_mul, ← e n h2]
    exact pow_le_pow_left₀ (Real.rpow_nonneg (h0 n h2) _) h1.le n
  · intro hL hk
    have h1 := pot (k1_k0.mp hk)
    obtain ⟨n, hn1, hn2, hn3⟩ := ((h.eventually_const_lt hL).and ((eventually_ge_atTop 1).and
      (h1.eventually_lt_const one_pos))).exists
    have := one_le_pow₀ (n := n) hn1.le
    rw [e n hn2] at this
    linarith

/-- Leibnizov kriterij za vrsto ∑_{n≥1} (−1)ⁿ⁺¹ bₙ (delna vsota z n členi).
pomozno -/
theorem leib {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) :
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

/-- 1/(1 + t) = ∑_{n<N} (−t)ⁿ + (−t)ᴺ/(1 + t), zato je ln 2 vsota alternirajoče harmonične vrste.
pomozno -/
theorem log2_ocena (N : ℕ) : |log 2 - ∑ k ∈ Finset.range N, (-1 : ℝ) ^ k / (k + 1)| ≤ 1 / (N + 1) := by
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

/-- Vrsta za ln(1 + u), −1 < u ≤ 1.
pomozno -/
theorem vlog {u : ℝ} (h1 : -1 < u) (h2 : u ≤ 1) : V1 (fun n => (-1) ^ (n + 1) * u ^ n / n) (log (1 + u)) := by
  rcases h2.lt_or_eq with h | rfl
  · have := (hasSum_pow_div_log_of_abs_lt_one (x := -u) (by rw [abs_neg, abs_lt]; exact ⟨h1, h⟩)).neg
    rw [neg_neg, sub_neg_eq_add] at this
    refine v1 (this.congr_fun fun n => ?_)
    rw [neg_pow u (n + 1), pow_succ (-1 : ℝ) (n + 1)]; push_cast; ring
  · unfold V1
    rw [show (1 : ℝ) + 1 = 2 by norm_num, tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun N => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
    have := log2_ocena N
    rw [abs_sub_comm] at this
    rw [Real.norm_eq_abs]
    refine le_trans (le_of_eq ?_) this
    congr 2
    refine Finset.sum_congr rfl fun k _ => ?_
    beta_reduce
    rw [one_pow, pow_succ, pow_succ]; push_cast; ring

/-- pomozno -/
theorem alth : V1 (fun n => (-1) ^ (n + 1) / (n : ℝ)) (log 2) := by
  have := vlog (u := 1) (by norm_num) le_rfl
  norm_num at this ⊢
  exact this

/-- pomozno -/
theorem pad (n : ℕ) (hn : n ≥ 1) : 1 / ((n + 1 : ℕ) : ℝ) ≤ 1 / (n : ℝ) :=
  one_div_le_one_div_of_le (by exact_mod_cast hn) (by push_cast; linarith)

/-- pomozno -/
theorem absk {a : ℕ → ℝ} (h : K1 fun n => |a n|) : K1 a :=
  k1_k0.mpr ⟨_, v0 ((k1_sum fun n => abs_nonneg (a n)).mp h).of_abs.hasSum⟩

/-- pomozno -/
theorem altabs : (fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ)|) = fun n : ℕ => 1 / (n : ℝ) := by
  ext n; rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, Nat.abs_cast]

/-- Absolutna konvergenca. -/
def AK (a : ℕ → ℝ) : Prop := K1 fun n => |a n|

/-- Pogojna konvergenca. -/
def PK (a : ℕ → ℝ) : Prop := K1 a ∧ ¬ K1 fun n => |a n|

/-- Člen alternirajoče harmonične vrste (−1)ⁿ⁺¹/n. -/
noncomputable def al (n : ℕ) : ℝ := (-1) ^ (n + 1) / (n : ℝ)

/-- Delna vsota Aₙ = 1 − 1/2 + … (n členov). -/
noncomputable def A (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, al (k + 1)

/-- Harmonično število Hₙ. -/
noncomputable def H (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, 1 / ((k + 1 : ℕ) : ℝ)

/-- Imenovalec j-tega člena preureditve: 1, 3, 2, 5, 7, 4, … -/
def pr (j : ℕ) : ℕ := if j % 3 = 0 then 4 * (j / 3) + 1 else if j % 3 = 1 then 4 * (j / 3) + 3 else 2 * (j / 3) + 2

/-- Delna vsota preureditve (n členov). -/
noncomputable def T (n : ℕ) : ℝ := ∑ j ∈ Finset.range n, al (pr j)

/-- pomozno -/
theorem pr3 (k : ℕ) : pr (3 * k) = 4 * k + 1 ∧ pr (3 * k + 1) = 4 * k + 3 ∧ pr (3 * k + 2) = 2 * k + 2 := by
  unfold pr; refine ⟨?_, ?_, ?_⟩ <;> split_ifs <;> omega

/-- pomozno -/
theorem pr_bij : (∀ j, 1 ≤ pr j) ∧ ∀ m ≥ 1, ∃! j, pr j = m := by
  refine ⟨fun j => by unfold pr; split_ifs <;> omega, fun m hm => ?_⟩
  have u : ∀ i j, pr i = pr j → i = j := fun i j h => by unfold pr at h; split_ifs at h <;> omega
  have e : ∃ j, pr j = m := by
    rcases Nat.even_or_odd' m with ⟨k, rfl | rfl⟩
    · exact ⟨3 * (k - 1) + 2, by rw [(pr3 _).2.2]; omega⟩
    · rcases Nat.even_or_odd' k with ⟨l, rfl | rfl⟩
      · exact ⟨3 * l, by rw [(pr3 _).1]; omega⟩
      · exact ⟨3 * l + 1, by rw [(pr3 _).2.1]; omega⟩
  obtain ⟨j, h⟩ := e
  exact ⟨j, h, fun i hi => u i j (hi.trans h.symm)⟩

/-- pomozno -/
theorem al_l (k : ℕ) : al (2 * k + 1) = 1 / (2 * k + 1) ∧ al (2 * k + 2) = -(1 / (2 * k + 2)) := by
  have p : (-1 : ℝ) ^ (2 * k + 1 + 1) = 1 := by rw [show 2 * k + 1 + 1 = 2 * (k + 1) by ring, pow_mul]; norm_num
  have q : (-1 : ℝ) ^ (2 * k + 2 + 1) = -1 := by rw [show 2 * k + 2 + 1 = 2 * (k + 1) + 1 by ring, pow_succ, pow_mul]; norm_num
  constructor
  · unfold al; rw [p]; push_cast; rfl
  · unfold al; rw [q]; push_cast; ring

/-- pomozno -/
theorem A_kor (m : ℕ) : A (2 * m + 1) = A (2 * m) + 1 / (2 * m + 1) ∧ A (2 * m + 2) = A (2 * m + 1) - 1 / (2 * m + 2) := by
  unfold A
  rw [Finset.sum_range_succ _ (2 * m + 1), Finset.sum_range_succ _ (2 * m), (al_l m).1, show 2 * m + 1 + 1 = 2 * m + 2 by ring, (al_l m).2]
  exact ⟨rfl, by ring⟩

/-- pomozno -/
theorem H_kor (m : ℕ) : H (m + 1) = H m + 1 / (m + 1) := by unfold H; rw [Finset.sum_range_succ]; push_cast; rfl

/-- pomozno -/
theorem A_H (m : ℕ) : A (2 * m) = H (2 * m) - H m := by
  induction m with
  | zero => simp [A, H]
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 * m + 2 by ring, (A_kor m).2, (A_kor m).1, ih, show 2 * m + 2 = 2 * m + 1 + 1 by ring, H_kor, H_kor, H_kor]
    push_cast; field_simp; ring

/-- pomozno -/
theorem T_kor (k : ℕ) : T (3 * k + 1) = T (3 * k) + 1 / (4 * k + 1) ∧ T (3 * k + 2) = T (3 * k + 1) + 1 / (4 * k + 3) ∧
    T (3 * k + 3) = T (3 * k + 2) - 1 / (2 * k + 2) := by
  have h1 := (al_l (2 * k)).1
  have h2 := (al_l (2 * k + 1)).1
  rw [show 2 * (2 * k) + 1 = 4 * k + 1 by ring] at h1
  rw [show 2 * (2 * k + 1) + 1 = 4 * k + 3 by ring] at h2
  push_cast at h1 h2
  unfold T
  rw [Finset.sum_range_succ _ (3 * k + 2), Finset.sum_range_succ _ (3 * k + 1), Finset.sum_range_succ _ (3 * k), (pr3 k).1, (pr3 k).2.1, (pr3 k).2.2,
    (al_l k).2, h1, h2]
  exact ⟨by ring, by ring, by ring⟩

/-- pomozno -/
theorem T_H (k : ℕ) : T (3 * k) = H (4 * k) - 1 / 2 * H (2 * k) - 1 / 2 * H k := by
  induction k with
  | zero => simp [T, H]
  | succ k ih =>
    rw [show 3 * (k + 1) = 3 * k + 3 by ring, (T_kor k).2.2, (T_kor k).2.1, (T_kor k).1, ih, show 4 * (k + 1) = 4 * k + 1 + 1 + 1 + 1 by ring,
      show 2 * (k + 1) = 2 * k + 1 + 1 by ring, H_kor, H_kor, H_kor, H_kor, H_kor, H_kor, H_kor]
    push_cast; field_simp; ring

/-- pomozno -/
theorem T_A (k : ℕ) : T (3 * k) = A (4 * k) + 1 / 2 * A (2 * k) := by
  rw [T_H, show 4 * k = 2 * (2 * k) by ring, A_H, A_H]; ring

/-- pomozno -/
theorem A_lim : Tendsto A atTop (𝓝 (log 2)) := alth

/-- pomozno -/
theorem mulT {c : ℕ} (h : 0 < c) : Tendsto (fun k : ℕ => c * k) atTop atTop := tendsto_id.const_mul_atTop' h

/-- pomozno -/
theorem T3_lim : Tendsto (fun k => T (3 * k)) atTop (𝓝 (3 / 2 * log 2)) := by
  have := (A_lim.comp (mulT (c := 4) (by norm_num))).add ((A_lim.comp (mulT (c := 2) (by norm_num))).const_mul (1 / 2))
  rw [show log 2 + 1 / 2 * log 2 = 3 / 2 * log 2 by ring] at this
  exact this.congr fun k => (T_A k).symm

/-- pomozno -/
theorem dod (c : ℕ) (h : 0 < c) : Tendsto (fun k : ℕ => 1 / (4 * (k : ℝ) + c)) atTop (𝓝 0) := by
  refine squeeze_zero (fun k => by positivity) (fun k => ?_) tendsto_one_div_add_atTop_nhds_zero_nat
  have : (1 : ℝ) ≤ c := by exact_mod_cast h
  have k0 : (0 : ℝ) ≤ k := k.cast_nonneg
  exact one_div_le_one_div_of_le (by linarith) (by linarith)

/-- pomozno -/
theorem T_lim : Tendsto (fun k => T (3 * k + 1)) atTop (𝓝 (3 / 2 * log 2)) ∧ Tendsto (fun k => T (3 * k + 2)) atTop (𝓝 (3 / 2 * log 2)) ∧
    Tendsto T atTop (𝓝 (3 / 2 * log 2)) := by
  have a : Tendsto (fun k => T (3 * k + 1)) atTop (𝓝 (3 / 2 * log 2)) := by
    have := T3_lim.add (dod 1 one_pos)
    rw [add_zero] at this
    exact this.congr fun k => by rw [(T_kor k).1]; norm_num
  have b : Tendsto (fun k => T (3 * k + 2)) atTop (𝓝 (3 / 2 * log 2)) := by
    have := a.add (dod 3 (by norm_num))
    rw [add_zero] at this
    exact this.congr fun k => by rw [(T_kor k).2.1]; norm_num
  refine ⟨a, b, ?_⟩
  rw [Metric.tendsto_atTop]
  intro ε he
  obtain ⟨N0, h0⟩ := Metric.tendsto_atTop.1 T3_lim ε he
  obtain ⟨N1, h1⟩ := Metric.tendsto_atTop.1 a ε he
  obtain ⟨N2, h2⟩ := Metric.tendsto_atTop.1 b ε he
  refine ⟨3 * (N0 + N1 + N2), fun n hn => ?_⟩
  have q : n / 3 ≥ N0 + N1 + N2 := by omega
  rcases (by omega : n = 3 * (n / 3) ∨ n = 3 * (n / 3) + 1 ∨ n = 3 * (n / 3) + 2) with e | e | e
  · rw [e]; exact h0 _ (by omega)
  · rw [e]; exact h1 _ (by omega)
  · rw [e]; exact h2 _ (by omega)

/-- pomozno -/
theorem lnb : 0.693147 < log 2 ∧ log 2 < 0.693148 := ⟨by linarith [Real.log_two_gt_d9], by linarith [Real.log_two_lt_d9]⟩

/-- pomozno -/
theorem Aq (n : ℕ) : A n = ((∑ k ∈ Finset.range n, (-1) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℚ) : ℚ) : ℝ) := by unfold A al; push_cast; rfl

/-- pomozno -/
theorem Hq (n : ℕ) : H n = ((∑ k ∈ Finset.range n, 1 / ((k + 1 : ℕ) : ℚ) : ℚ) : ℝ) := by unfold H; push_cast; rfl

/-- pomozno -/
theorem blizu {q : ℚ} {x : ℝ} (a b : ℚ) (h : x = q) (h1 : a < q) (h2 : q < b) : (a : ℝ) < x ∧ x < b := by
  rw [h]; exact ⟨by exact_mod_cast h1, by exact_mod_cast h2⟩

/-- pomozno -/
theorem A100 : 0.68815 < A 100 ∧ A 100 < 0.68825 := by
  have := blizu 0.68815 0.68825 (Aq 100) (by decide +kernel) (by decide +kernel)
  norm_num at this ⊢; exact this

/-- pomozno -/
theorem A99 : 0.69817 < A 99 ∧ A 99 < 0.69818 := by
  have := blizu 0.69817 0.69818 (Aq 99) (by decide +kernel) (by decide +kernel)
  norm_num at this ⊢; exact this

/-- pomozno -/
theorem H99 : 5.1765 < H 99 ∧ H 99 < 5.1775 := by
  have := blizu 5.1765 5.1775 (Hq 99) (by decide +kernel) (by decide +kernel)
  norm_num at this ⊢; exact this

/-- pomozno -/
theorem altK : K1 al ∧ ¬ K1 fun n => |al n| := ⟨⟨_, alth⟩, by unfold al; rw [altabs]; exact harm⟩

/-- pomozno -/
theorem leibn {b : ℕ → ℝ} (hb : ∀ n ≥ 1, b (n + 1) ≤ b n) (h0 : Tendsto b atTop (𝓝 0)) {S : ℝ} (hS : V1 (fun n => (-1) ^ (n + 1) * b n) S) (n : ℕ) :
    |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ b (n + 1) := by
  obtain ⟨S', h1, -, h2⟩ := leib hb h0
  rw [tendsto_nhds_unique hS h1]; exact h2 n

/-- pomozno -/
theorem alt1 : V1 (fun n => (-1) ^ (n + 1) * (1 / (n : ℝ))) (log 2) := by
  have := alth
  simpa only [div_eq_mul_one_div ((-1 : ℝ) ^ _)] using this

/-- pomozno -/
theorem A_oc (n : ℕ) : |log 2 - A n| ≤ 1 / (n + 1) := by
  have h := leibn pad lim1n (S := log 2) alt1 n
  unfold A al
  simp only [← div_eq_mul_one_div] at h
  push_cast at h ⊢; exact h

/-- Dirichletov izrek (preureditev a(σ(j)), σ bijekcija naravnih števil od 1 naprej).
pomozno -/
theorem dir {a : ℕ → ℝ} (h : AK a) {S : ℝ} (hS : V1 a S) (σ : ℕ ≃ ℕ) : V0 (fun j => a (σ j + 1)) S := by
  have s : Summable fun n => a (n + 1) :=
    ((summable_nat_add_iff 1).2 ((k1_sum fun n => abs_nonneg (a n)).1 h)).of_abs
  have e : S = ∑' n, a (n + 1) := tendsto_nhds_unique hS s.hasSum.tendsto_sum_nat
  rw [e]
  exact v0 ((Equiv.hasSum_iff σ).2 s.hasSum)

/-- pomozno -/
theorem sq_ln : V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) (π ^ 2 / 12) := by
  have z := hasSum_zeta_two
  have ev : HasSum (fun k : ℕ => (1 : ℝ) / ((2 * k : ℕ) : ℝ) ^ 2) (π ^ 2 / 24) := by
    have := z.mul_left (1 / 4)
    rw [show 1 / 4 * (π ^ 2 / 6) = π ^ 2 / 24 by ring] at this
    refine this.congr_fun fun k => ?_
    push_cast; rw [mul_pow, one_div_mul_one_div]; norm_num
  have so : Summable (fun k : ℕ => (1 : ℝ) / ((2 * k + 1 : ℕ) : ℝ) ^ 2) := z.summable.comp_injective (i := fun k : ℕ => 2 * k + 1) fun a b h => by
    simp only at h; omega
  have o := so.hasSum
  have e := (HasSum.even_add_odd (f := fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) ev o).unique z
  have g := HasSum.even_add_odd (f := fun n : ℕ => (-1) ^ (n + 1) / (n : ℝ) ^ 2)
    (ev.neg.congr_fun fun k => by rw [pow_succ, pow_mul]; norm_num [neg_div]) (o.congr_fun fun k => by
      rw [show 2 * k + 1 + 1 = 2 * (k + 1) by ring, pow_mul]; norm_num)
  have f := v0 g
  refine v1_v0.2 ?_
  convert f using 1
  rw [show ((-1 : ℝ) ^ (0 + 1) / ((0 : ℕ) : ℝ) ^ 2) = 0 by norm_num]; linarith

/-- pomozno -/
theorem pad2 (n : ℕ) (hn : n ≥ 1) : 1 / ((n + 1 : ℕ) : ℝ) ^ 2 ≤ 1 / (n : ℝ) ^ 2 := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ this.le (by push_cast; linarith) 2)

/-- pomozno -/
theorem lim2 : Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0) := by
  have := lim1n.pow 2
  rw [zero_pow two_ne_zero] at this
  exact this.congr fun n => by rw [div_pow, one_pow]

/-- pomozno -/
theorem S_oc {S : ℝ} (h : V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) S) (n : ℕ) :
    |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℝ) ^ 2| ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ 2 := by
  have h := leibn pad2 lim2 (S := S) (by simpa only [div_eq_mul_one_div ((-1 : ℝ) ^ _)] using h) n
  simp only [← div_eq_mul_one_div] at h
  exact h

/-- pomozno -/
theorem ab2 : (fun n : ℕ => |(-1) ^ (n + 1) / (n : ℝ) ^ 2|) = fun n : ℕ => 1 / (n : ℝ) ^ 2 := by
  ext n; rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (by positivity)]

/-- pomozno -/
theorem raz {a : ℕ → ℝ} {L : ℝ} (ha : ∀ᶠ n in atTop, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 L)) (hL : 1 < L) :
    (∃ N, ∀ n ≥ N, a n < a (n + 1)) ∧ ¬ Tendsto a atTop (𝓝 0) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha.and (h.eventually_const_lt hL))
  have m : ∀ n ≥ N, a n < a (n + 1) := fun n hn => by
    have := hN n hn
    have h2 := (lt_div_iff₀ this.1).mp this.2
    rwa [one_mul] at h2
  refine ⟨⟨N, m⟩, fun h0 => ?_⟩
  have k : ∀ n ≥ N, a N ≤ a n := fun n hn => by
    induction n, hn using Nat.le_induction with
    | base => exact le_rfl
    | succ n h ih => exact ih.trans (m n h).le
  exact absurd (hN N le_rfl).1 (not_lt.2 (ge_of_tendsto h0 (eventually_atTop.2 ⟨N, k⟩)))

/-- pomozno -/
theorem koren1 : Tendsto (fun n : ℕ => (1 / (n : ℝ) ^ 2) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ Tendsto (fun n : ℕ => (1 / (n : ℝ)) ^ (1 / (n : ℝ))) atTop (𝓝 1) := by
  have g := (tendsto_rpow_div.comp tendsto_natCast_atTop_atTop)
  have h := (g.pow 2).inv₀ (by norm_num)
  have h' := g.inv₀ (by norm_num)
  simp only [one_pow, inv_one] at h h'
  refine ⟨h.congr fun n => ?_, h'.congr fun n => ?_⟩
  · have hn : (0 : ℝ) ≤ n := n.cast_nonneg
    simp only [Function.comp]
    rw [one_div ((n : ℝ) ^ 2), Real.inv_rpow (by positivity), ← Real.rpow_natCast, ← Real.rpow_natCast,
      ← Real.rpow_mul hn, ← Real.rpow_mul hn, mul_comm]
  · simp only [Function.comp]
    rw [one_div (n : ℝ), Real.inv_rpow n.cast_nonneg]

/-! ## Razlaga -/

/-- Alternirajoča harmonična vrsta: prvi členi in konvergenca zapisane vsote.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#vrsta
besedilo: »$$1 - \frac12 + \frac13 - \frac14 + \cdots = \sum_{n=1}^{\infty} \frac{(-1)^{n+1}}{n}.$$« -/
theorem vrsta : al 1 = 1 ∧ al 2 = -(1 / 2) ∧ al 3 = 1 / 3 ∧ al 4 = -(1 / 4) ∧ ∃ S, V1 (fun n => (-1) ^ (n + 1) / (n : ℝ)) S := by
  refine ⟨?_, ?_, ?_, ?_, _, alth⟩ <;> norm_num [al]

/-- S₃.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#tabela-3
besedilo: »| $3$ | $0{,}8333$ |« -/
theorem tabela_3 : |A 3 - 0.8333| < 0.00005 := by norm_num [A, al, Finset.sum_range_succ, abs_lt]

/-- S₄.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#tabela-4
besedilo: »| $4$ | $0{,}5833$ |« -/
theorem tabela_4 : |A 4 - 0.5833| < 0.00005 := by norm_num [A, al, Finset.sum_range_succ, abs_lt]

/-- S₁₀.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#tabela-10
besedilo: »| $10$ | $0{,}6456$ |« -/
theorem tabela_10 : |A 10 - 0.6456| < 0.00005 := by norm_num [A, al, Finset.sum_range_succ, abs_lt]

/-- S₁₀₀.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#tabela-100
besedilo: »| $100$ | $0{,}6882$ |« -/
theorem tabela_100 : |A 100 - 0.6882| < 0.00005 := by rw [abs_lt]; constructor <;> linarith [A100.1, A100.2]

/-- pomozno -/
theorem pas (m : ℕ) : A (2 * m) ≤ log 2 ∧ log 2 ≤ A (2 * m + 1) := by
  obtain ⟨S, h1, h2, -⟩ := leib pad lim1n
  have e : S = log 2 := tendsto_nhds_unique h1 alt1
  have := h2 m
  rw [e] at this
  simp only [← div_eq_mul_one_div] at this
  exact this

/-- Sode delne vsote naraščajo, lihe padajo, ln 2 je vmes, pas se oži proti 0.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#delne-vsote
besedilo: »$S_2 < S_4 < \ldots$ se plazijo desno, $S_1 > S_3 > \ldots$ levo, vmes ostaja vse ožji pas okoli $\ln 2 \approx 0{,}6931$.« -/
theorem delne_vsote : (∀ m, A (2 * m) < A (2 * m + 2)) ∧ (∀ m, A (2 * m + 3) < A (2 * m + 1)) ∧ (∀ m, A (2 * m) ≤ log 2 ∧ log 2 ≤ A (2 * m + 1)) ∧
    (∀ m, A (2 * (m + 1) + 1) - A (2 * (m + 1)) < A (2 * m + 1) - A (2 * m)) ∧ Tendsto (fun m => A (2 * m + 1) - A (2 * m)) atTop (𝓝 0) ∧
    |log 2 - 0.6931| < 0.00005 := by
  refine ⟨fun m => ?_, fun m => ?_, pas, fun m => ?_, ?_, by rw [abs_lt]; constructor <;> linarith [lnb.1, lnb.2]⟩
  · rw [(A_kor m).2, (A_kor m).1]
    have : 1 / (2 * (m : ℝ) + 2) < 1 / (2 * m + 1) := one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  · have a := (A_kor (m + 1)).1
    rw [show 2 * (m + 1) = 2 * m + 2 by ring, (A_kor m).2] at a
    push_cast at a
    have : 1 / (2 * ((m : ℝ) + 1) + 1) < 1 / (2 * m + 2) := one_div_lt_one_div_of_lt (by positivity) (by linarith)
    rw [show 2 * m + 3 = 2 * m + 2 + 1 by ring, a]; linarith
  · rw [(A_kor (m + 1)).1, (A_kor m).1]; push_cast
    have : 1 / (2 * ((m : ℝ) + 1) + 1) < 1 / (2 * m + 1) := one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  · have := (A_lim.comp ((tendsto_add_atTop_nat 1).comp (mulT (c := 2) two_pos))).sub (A_lim.comp (mulT (c := 2) two_pos))
    rw [sub_self] at this; exact this

/-- pomozno -/
theorem T_st : |T 3 - 0.8333| < 0.00005 ∧ |T 6 - 0.9262| < 0.00005 ∧ |T 9 - 0.9615| < 0.00005 ∧ |T 30 - 1.0152| < 0.00005 ∧ |T 300000 - 1.0397| < 0.00005 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [show 3 = 3 * 1 by norm_num, T_A]; norm_num [A, al, Finset.sum_range_succ, abs_lt]
  · rw [show 6 = 3 * 2 by norm_num, T_A]; norm_num [A, al, Finset.sum_range_succ, abs_lt]
  · rw [show 9 = 3 * 3 by norm_num, T_A]; norm_num [A, al, Finset.sum_range_succ, abs_lt]
  · have a := blizu 0.6808 0.68081 (Aq 40) (by decide +kernel) (by decide +kernel)
    have b := blizu 0.66877 0.66878 (Aq 20) (by decide +kernel) (by decide +kernel)
    rw [show 30 = 3 * 10 by norm_num, T_A]
    norm_num at a b ⊢
    rw [abs_lt]; constructor <;> linarith [a.1, a.2, b.1, b.2]
  · rw [show 300000 = 3 * 100000 by norm_num, T_A]
    have a := abs_le.1 (A_oc (4 * 100000))
    have b := abs_le.1 (A_oc (2 * 100000))
    norm_num at a b ⊢
    rw [abs_lt]; constructor <;> linarith [lnb.1, lnb.2, a.1, a.2, b.1, b.2]

/-- Druga različica: delne vsote po trojicah in limita 3/2 ln 2.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#druga-razlicica
besedilo: »Po $1$, $2$, $3$ in $10$ trojicah dobi $0{,}8333$; $0{,}9262$; $0{,}9615$ in $1{,}0152$, po $100\,000$ trojicah pa $1{,}0397$. To je $\frac32 \ln 2$.« -/
theorem druga_razlicica : (|T 3 - 0.8333| < 0.00005 ∧ |T 6 - 0.9262| < 0.00005 ∧ |T 9 - 0.9615| < 0.00005 ∧ |T 30 - 1.0152| < 0.00005 ∧
    |T 300000 - 1.0397| < 0.00005) ∧ Tendsto T atTop (𝓝 (3 / 2 * log 2)) := ⟨T_st, T_lim.2.2⟩

/-- Harmonična vrsta divergira.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#harmonicna
besedilo: »Dobi harmonično vrsto $1 + \frac12 + \frac13 + \cdots$, ki divergira« -/
theorem harmonicna : (∀ n, |al n| = 1 / (n : ℝ)) ∧ ¬ K1 fun n => |al n| := ⟨fun n => congrFun altabs n, altK.2⟩

/-- Absolutna in pogojna konvergenca; Lukova vrsta.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#definiciji
besedilo: »Vrsta $\sum a_n$ **konvergira absolutno**, če konvergira $\sum |a_n|$. Vrsta **konvergira pogojno**, če $\sum a_n$ konvergira, $\sum |a_n|$ pa ne. Lukova vrsta je pogojno konvergentna.« -/
theorem definiciji : (∀ a, AK a ↔ K1 fun n => |a n|) ∧ (∀ a, PK a ↔ K1 a ∧ ¬ K1 fun n => |a n|) ∧ PK al := ⟨fun _ => Iff.rfl, fun _ => Iff.rfl, altK⟩

/-- pomozno -/
theorem trik (a : ℕ → ℝ) (n m : ℕ) : |∑ k ∈ Finset.Ioc n m, a k| ≤ ∑ k ∈ Finset.Ioc n m, |a k| := Finset.abs_sum_le_sum_abs _ _

/-- pomozno -/
theorem cau {a : ℕ → ℝ} (h : AK a) : ∀ ε > 0, ∃ N, ∀ m n, m > n → n ≥ N → ∑ k ∈ Finset.Ioc n m, |a k| < ε ∧ |∑ k ∈ Finset.Ioc n m, a k| < ε := by
  intro ε he
  obtain ⟨S, hS⟩ := h
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 (hS.cauchySeq) ε he
  have e : ∀ n, ∑ k ∈ Finset.range n, |a (k + 1)| = ∑ k ∈ Finset.Ioc 0 n, |a k| := fun n => by
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ, ih, Finset.sum_Ioc_succ_top (Nat.zero_le n)]
  refine ⟨N, fun m n h k => ?_⟩
  have := hN m (by omega) n k
  rw [e, e, Real.dist_eq, ← Finset.sum_Ioc_consecutive _ (Nat.zero_le n) h.le, add_sub_cancel_left] at this
  have h2 := (le_abs_self _).trans_lt this
  exact ⟨h2, (trik a n m).trans_lt h2⟩

/-- Absolutna konvergenca ⟹ konvergenca; Cauchyjev pogoj.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#absolutna
besedilo: »*iz nje sledi navadna konvergenca.* Razlog je Cauchyjev pogoj: $|a_{n+1} + \cdots + a_m| \le |a_{n+1}| + \cdots + |a_m|$, desna stran pa je poljubno majhna, ker $\sum |a_n|$ konvergira.« -/
theorem absolutna : (∀ a, AK a → K1 a) ∧ (∀ (a : ℕ → ℝ) (n m : ℕ), |∑ k ∈ Finset.Ioc n m, a k| ≤ ∑ k ∈ Finset.Ioc n m, |a k|) ∧
    ∀ a, AK a → ∀ ε > 0, ∃ N, ∀ m n, m > n → n ≥ N → ∑ k ∈ Finset.Ioc n m, |a k| < ε :=
  ⟨fun _ => absk, trik, fun _ h ε he => (cau h ε he).imp fun _ k m n p q => (k m n p q).1⟩

/-- pomozno -/
theorem ak2 : AK fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2 := by unfold AK; rw [ab2]; exact pser2

example := absolutna.1 _ ak2
example := absolutna.2.2 _ ak2 1 one_pos

/-- Protiprimer za obrat.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#obrat
besedilo: »Lukova vrsta je protiprimer: konvergira, absolutno pa ne.« -/
theorem obrat : K1 al ∧ ¬ AK al := altK

/-- Primerjalni kriterij (pogoj za n ≥ 1).
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#primerjalni
besedilo: »**Primerjalni.** Če je $0 \le a_n \le b_n$ in $\sum b_n$ konvergira, konvergira tudi $\sum a_n$. Če $\sum a_n$ divergira, divergira tudi $\sum b_n$.« -/
theorem primerjalni {a b : ℕ → ℝ} (h : ∀ n ≥ 1, 0 ≤ a n ∧ a n ≤ b n) : (K1 b → K1 a) ∧ (¬ K1 a → ¬ K1 b) := by
  have k : K1 b → K1 a := fun hb => k1_k0.2 (prim (eventually_atTop.2 ⟨1, h⟩) (k1_k0.1 hb))
  exact ⟨k, mt k⟩

example := (primerjalni (a := fun n => 1 / ((n : ℝ) ^ 2 + 1)) (b := fun n => 1 / (n : ℝ) ^ 2) fun n hn =>
  ⟨by positivity, one_div_le_one_div_of_le (by have : (0 : ℝ) < n := by exact_mod_cast hn
                                               positivity) (by linarith)⟩).1 pser2
example := (primerjalni (a := fun n => 1 / (n : ℝ)) (b := fun n => 2 / (n : ℝ)) fun n _ =>
  ⟨by positivity, by gcongr; norm_num⟩).2 harm

/-- pomozno -/
theorem kv {a : ℕ → ℝ} {q : ℝ} (h0 : ∀ n ≥ 1, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 q)) : (q < 1 → K1 a) ∧ (1 < q → ¬ K1 a) :=
  kvoc (eventually_atTop.2 ⟨1, h0⟩) h

/-- Kvocientni kriterij; q = 1 ne odloči.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kvocientni
besedilo: »**Kvocientni (d'Alembert).** Naj bo $q = \lim \frac{a_{n+1}}{a_n}$. Če je $q < 1$, vrsta konvergira; če je $q > 1$, divergira; pri $q = 1$ kriterij ne odloči.« -/
theorem kvocientni : (∀ (a : ℕ → ℝ) (q : ℝ), (∀ n ≥ 1, 0 < a n) → Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 q) → (q < 1 → K1 a) ∧ (1 < q → ¬ K1 a)) ∧
    (Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧ ¬ K1 fun n => 1 / (n : ℝ)) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 :=
  ⟨fun _ _ => kv, ⟨kvoc1.1, harm⟩, kvoc1.2, pser2⟩

/-- pomozno -/
theorem pot2 (c : ℝ) (h : 0 < c) : (∀ n ≥ 1, 0 < c ^ n) ∧ Tendsto (fun n : ℕ => c ^ (n + 1) / c ^ n) atTop (𝓝 c) :=
  ⟨fun n _ => by positivity, tendsto_const_nhds.congr fun n => by rw [pow_succ]; field_simp⟩

example := (kvocientni.1 _ _ (pot2 (1 / 2) (by norm_num)).1 (pot2 (1 / 2) (by norm_num)).2).1 (by norm_num)
example := (kvocientni.1 _ _ (pot2 2 (by norm_num)).1 (pot2 2 (by norm_num)).2).2 (by norm_num)

/-- Korenski kriterij za aₙ ≥ 0 (n ≥ 1); q = 1 ne odloči.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#korenski
besedilo: »**Korenski (Cauchy).** Naj bo $q = \lim \sqrt[n]{a_n}$. Enaki sklepi kot pri kvocientnem.« -/
theorem korenski : (∀ (a : ℕ → ℝ) (q : ℝ), (∀ n ≥ 1, 0 ≤ a n) → Tendsto (fun n : ℕ => a n ^ (1 / (n : ℝ))) atTop (𝓝 q) → (q < 1 → K1 a) ∧ (1 < q → ¬ K1 a)) ∧
    (Tendsto (fun n : ℕ => (1 / (n : ℝ)) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ ¬ K1 fun n => 1 / (n : ℝ)) ∧
    Tendsto (fun n : ℕ => (1 / (n : ℝ) ^ 2) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 :=
  ⟨fun _ _ => koren, ⟨koren1.2, harm⟩, koren1.1, pser2⟩

/-- pomozno -/
theorem kpot (c : ℝ) (h : 0 ≤ c) : Tendsto (fun n : ℕ => (c ^ n) ^ (1 / (n : ℝ))) atTop (𝓝 c) := by
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  rw [one_div]; exact (Real.pow_rpow_inv_natCast h (by omega)).symm

example := (korenski.1 _ _ (fun n _ => pow_nonneg (by norm_num) n) (kpot (1 / 2) (by norm_num))).1 (by norm_num)
example := (korenski.1 _ _ (fun n _ => pow_nonneg (by norm_num) n) (kpot 2 (by norm_num))).2 (by norm_num)

/-- pomozno -/
theorem kor_lim : Tendsto (fun n : ℕ => (n : ℝ) / (2 * n + 1)) atTop (𝓝 (1 / 2)) := by
  have h : Tendsto (fun n : ℕ => (2 + 1 / (n : ℝ))⁻¹) atTop (𝓝 (1 / 2)) := by
    have := (lim1n.const_add 2).inv₀ (by norm_num)
    rwa [add_zero, ← one_div (2 : ℝ)] at this
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn
  have : (0 : ℝ) < n := by exact_mod_cast hn
  field_simp

/-- Znane vrste in korenski kriterij za (n/(2n+1))ⁿ.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#znane
besedilo: »geometrijska $\sum q^n$ konvergira za $|q| < 1$; $\sum \frac{1}{n^p}$ konvergira za $p > 1$ in divergira za $p \le 1$. Primer za korenski kriterij: pri $\sum \left(\frac{n}{2n+1}\right)^n$ je $\sqrt[n]{a_n} = \frac{n}{2n+1} \to \frac12 < 1$, vrsta konvergira.« -/
theorem znane : (∀ q : ℝ, |q| < 1 → K0 fun n => q ^ n) ∧ (∀ p : ℝ, (1 < p → K1 fun n => 1 / (n : ℝ) ^ p) ∧ (p ≤ 1 → ¬ K1 fun n => 1 / (n : ℝ) ^ p)) ∧
    (∀ n : ℕ, 1 ≤ n → (((n : ℝ) / (2 * n + 1)) ^ n) ^ (1 / (n : ℝ)) = n / (2 * n + 1)) ∧
    Tendsto (fun n : ℕ => (n : ℝ) / (2 * n + 1)) atTop (𝓝 (1 / 2)) ∧ (1 / 2 : ℝ) < 1 ∧ K1 fun n => ((n : ℝ) / (2 * n + 1)) ^ n := by
  have e : ∀ n : ℕ, 1 ≤ n → (((n : ℝ) / (2 * n + 1)) ^ n) ^ (1 / (n : ℝ)) = n / (2 * n + 1) := fun n hn => by
    rw [one_div]; exact Real.pow_rpow_inv_natCast (by positivity) (by omega)
  refine ⟨fun q h => ⟨_, v0 (hasSum_geometric_of_abs_lt_one h)⟩, fun p => ⟨(pser p).2, fun h k => absurd ((pser p).1 k) (not_lt.2 h)⟩, e, kor_lim, by norm_num, ?_⟩
  refine (koren (fun n _ => by positivity) (kor_lim.congr' ?_)).1 (by norm_num)
  filter_upwards [eventually_ge_atTop 1] with n hn using (e n hn).symm

example := znane.1 (1 / 2) (by norm_num [abs_lt])
example := (znane.2.1 2).1 one_lt_two
example := (znane.2.1 1).2 le_rfl
example := znane.2.2.1 1 le_rfl

/-- pomozno -/
theorem lb {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : ∃ S, V1 (fun n => (-1) ^ (n + 1) * a n) S ∧
    ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * a (k + 1)| ≤ a (n + 1) := by
  obtain ⟨S, h1, -, h2⟩ := leib h h0; exact ⟨S, h1, h2⟩

/-- Leibnizov kriterij.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#leibniz
besedilo: »če $a_n$ *pada* proti $0$, vrsta $\sum (-1)^{n+1} a_n$ konvergira. Za« -/
theorem leibniz {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : K1 fun n => (-1) ^ (n + 1) * a n := (lb h h0).imp fun _ k => k.1

example := leibniz pad lim1n

/-- Ocena napake.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#leibniz-ocena
besedilo: »$$|S - S_n| \le a_{n+1}.$$« -/
theorem leibniz_ocena {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) {S : ℝ} (hS : V1 (fun n => (-1) ^ (n + 1) * a n) S) (n : ℕ) :
    |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * a (k + 1)| ≤ a (n + 1) := leibn h h0 hS n

example := leibniz_ocena pad lim1n (leibniz pad lim1n).choose_spec 3

/-- Po 100 krogih.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-100
besedilo: »Pri Luki je po $100$ krogih napaka največ $\frac{1}{101} \approx 0{,}0099$; res je $|0{,}6882 - 0{,}6931| \approx 0{,}005$.« -/
theorem napaka_100 : |log 2 - A 100| ≤ 1 / 101 ∧ |(1 : ℝ) / 101 - 0.0099| < 0.00005 ∧ |A 100 - 0.6882| < 0.00005 ∧ |log 2 - 0.6931| < 0.00005 ∧
    |(|0.6882 - 0.6931| : ℝ) - 0.005| < 0.0005 := by
  refine ⟨by have := A_oc 100; norm_num at this ⊢; exact this, by norm_num [abs_lt], tabela_100, delne_vsote.2.2.2.2.2, ?_⟩
  rw [show (0.6882 : ℝ) - 0.6931 = -0.0049 by norm_num, abs_neg]; norm_num [abs_lt]

/-- Preureditev absolutno konvergentne vrste.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#preureditev
besedilo: »Če $\sum a_n$ konvergira **absolutno**, ima vsaka preureditev isto vsoto.« -/
theorem preureditev {a : ℕ → ℝ} (h : AK a) {S : ℝ} (hS : V1 a S) (σ : ℕ ≃ ℕ) : V0 (fun j => a (σ j + 1)) S := dir h hS σ

example := preureditev ak2 sq_ln (Equiv.refl ℕ)

/-- pomozno -/
theorem poz {a : ℕ → ℝ} (h : K1 a) (hp : K1 fun n => max (a n) 0) : (K1 fun n => max (-a n) 0) ∧ AK a := by
  obtain ⟨S, hS⟩ := h
  obtain ⟨P, hP⟩ := hp
  have e : ∀ x : ℝ, max (-x) 0 = max x 0 - x ∧ |x| = 2 * max x 0 - x := fun x => by
    rcases le_total 0 x with h | h
    · rw [max_eq_left h, max_eq_right (by linarith), abs_of_nonneg h]; constructor <;> ring
    · rw [max_eq_right h, max_eq_left (by linarith), abs_of_nonpos h]; constructor <;> ring
  refine ⟨⟨P - S, (hP.sub hS).congr fun n => ?_⟩, ⟨2 * P - S, ((hP.const_mul 2).sub hS).congr fun n => ?_⟩⟩
  · rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun k _ => (e _).1.symm
  · rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun k _ => (e _).2.symm

/-- Končna vsota pozitivnih členov ⟹ končna vsota negativnih in absolutna konvergenca.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#pozitivni
besedilo: »Če bi bila vsota pozitivnih členov končna, bi bila končna tudi vsota negativnih (razlika dveh konvergentnih vrst), in potem bi konvergirala tudi $\sum |a_n|$, ki je njuna vsota absolutnih vrednosti. To bi pomenilo absolutno konvergenco.« -/
theorem pozitivni {a : ℕ → ℝ} (h : K1 a) (hp : K1 fun n => max (a n) 0) : (K1 fun n => max (-a n) 0) ∧ AK a := poz h hp

example := pozitivni (absolutna.1 _ ak2) ((primerjalni fun _ _ => ⟨le_max_right _ _, max_le (le_abs_self _) (abs_nonneg _)⟩).1 ak2)

/-! ## Primer 1 -/

/-- p-vrsta in Leibnizova ocena z |a_{n+1}|.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-formula
besedilo: »$\sum \frac{1}{n^p}$ konvergira za $p > 1$; Leibniz: $|S - S_n| \le |a_{n+1}|$« -/
theorem p1_formula : (∀ p : ℝ, 1 < p → K1 fun n => 1 / (n : ℝ) ^ p) ∧ ∀ (b : ℕ → ℝ) (S : ℝ), (∀ n ≥ 1, b (n + 1) ≤ b n) → Tendsto b atTop (𝓝 0) →
    V1 (fun n => (-1) ^ (n + 1) * b n) S → ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * b (k + 1)| ≤ |(-1) ^ (n + 1 + 1) * b (n + 1)| := by
  refine ⟨fun p => (pser p).2, fun b S h h0 hS n => ?_⟩
  rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  exact (leibn h h0 hS n).trans (le_abs_self _)

example := p1_formula.1 2 one_lt_two
example := p1_formula.2 _ _ pad lim1n (leibniz pad lim1n).choose_spec 3

/-- |aₙ| = 1/n².
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-abs
besedilo: »Absolutne vrednosti: $|a_n| = \frac{1}{n^2}$, to je vrsta s $p = 2 > 1$, ki konvergira.« -/
theorem p1_abs : (∀ n : ℕ, |(-1) ^ (n + 1) / (n : ℝ) ^ 2| = 1 / (n : ℝ) ^ 2) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 := ⟨fun n => congrFun ab2 n, pser2⟩

/-- Absolutna konvergenca in preureditve.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-absolutno
besedilo: »Torej vrsta konvergira absolutno, njeno vsoto lahko računamo v poljubnem vrstnem redu.« -/
theorem p1_absolutno : AK (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) ∧ ∀ S, V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) S → ∀ σ : ℕ ≃ ℕ,
    V0 (fun j => (-1) ^ (σ j + 1 + 1) / ((σ j + 1 : ℕ) : ℝ) ^ 2) S := ⟨ak2, fun _ h σ => dir ak2 h σ⟩

example := p1_absolutno.2 _ sq_ln (Equiv.refl ℕ)

/-- pomozno -/
theorem s4 : ∑ k ∈ Finset.range 4, (-1 : ℝ) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℝ) ^ 2 = 1 - 1 / 4 + 1 / 9 - 1 / 16 := by norm_num [Finset.sum_range_succ]

/-- S₄.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-s4
besedilo: »$S_4 = 1 - \frac14 + \frac19 - \frac{1}{16} \approx 0{,}7986$.« -/
theorem p1_s4 : ∑ k ∈ Finset.range 4, (-1 : ℝ) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℝ) ^ 2 = 1 - 1 / 4 + 1 / 9 - 1 / 16 ∧
    |(1 : ℝ) - 1 / 4 + 1 / 9 - 1 / 16 - 0.7986| < 0.00005 := ⟨s4, by norm_num [abs_lt]⟩

/-- Ocena napake.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-ocena
besedilo: »Ocena: $|S - S_4| \le \frac{1}{25} = 0{,}04$, ker $\frac{1}{n^2}$ pada proti $0$.« -/
theorem p1_ocena : (∀ S, V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) S → |S - (1 - 1 / 4 + 1 / 9 - 1 / 16)| ≤ 1 / 25) ∧ (1 : ℝ) / 25 = 0.04 ∧
    (∀ n ≥ 1, 1 / ((n + 1 : ℕ) : ℝ) ^ 2 ≤ 1 / (n : ℝ) ^ 2) ∧ Tendsto (fun n : ℕ => 1 / (n : ℝ) ^ 2) atTop (𝓝 0) :=
  ⟨fun S h => by have := S_oc h 4; rw [s4] at this; norm_num at this ⊢; exact this, by norm_num, pad2, lim2⟩

example := p1_ocena.1 _ sq_ln
example := p1_ocena.2.2.1 1 le_rfl

/-- Odgovor; S = π²/12.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p1-odgovor
besedilo: »Odgovor: vrsta konvergira absolutno; $S \approx 0{,}80$ z napako največ $0{,}04$ (točno je $S = \frac{\pi^2}{12} \approx 0{,}8225$).« -/
theorem p1_odgovor : AK (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) ∧ V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) (π ^ 2 / 12) ∧
    |π ^ 2 / 12 - 0.8225| < 0.00005 ∧ |π ^ 2 / 12 - 0.80| ≤ 0.04 := by
  have l := Real.pi_gt_d6
  have u := Real.pi_lt_d6
  refine ⟨ak2, sq_ln, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> nlinarith
  · rw [abs_le]; constructor <;> nlinarith

/-! ## Primer 2 -/

/-- pomozno -/
theorem p2q (n : ℕ) (hn : 1 ≤ n) : (((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1)) / ((n : ℝ) ^ 2 / 2 ^ n) = ((n : ℝ) + 1) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) ∧
    ((n : ℝ) + 1) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) = ((n : ℝ) + 1) ^ 2 / (2 * (n : ℝ) ^ 2) ∧
    ((n : ℝ) + 1) ^ 2 / (2 * (n : ℝ) ^ 2) = (1 + 1 / (n : ℝ)) ^ 2 * (1 / 2) := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨by push_cast; rw [pow_succ (2 : ℝ) n]; field_simp, by rw [pow_succ (2 : ℝ) n]; field_simp, by field_simp⟩

/-- pomozno -/
theorem p2l : Tendsto (fun n : ℕ => (1 + 1 / (n : ℝ)) ^ 2 * (1 / 2)) atTop (𝓝 (1 / 2)) := by
  have := ((lim1n.const_add 1).pow 2).mul_const (1 / 2)
  norm_num at this ⊢; exact this

/-- pomozno -/
theorem p2a : (fun n : ℕ => |(-1) ^ n * ((n : ℝ) ^ 2 / 2 ^ n)|) = fun n : ℕ => (n : ℝ) ^ 2 / 2 ^ n := by
  ext n; rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (by positivity)]

/-- pomozno -/
theorem p2k : K1 fun n : ℕ => (n : ℝ) ^ 2 / 2 ^ n := by
  refine (kv (q := 1 / 2) (fun n hn => ?_) (p2l.congr' ?_)).1 (by norm_num)
  · have : (0 : ℝ) < n := by exact_mod_cast hn
    positivity
  · filter_upwards [eventually_ge_atTop 1] with n hn
    obtain ⟨a, b, c⟩ := p2q n hn
    rw [a, b, c]

/-- Kvocientni kriterij za |aₙ|.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p2-formula
besedilo: »$q = \lim\limits_{n\to\infty} \dfrac{|a_{n+1}|}{|a_n|}$; $q < 1 \Rightarrow$ konvergira« -/
theorem p2_formula {a : ℕ → ℝ} {q : ℝ} (h0 : ∀ n ≥ 1, a n ≠ 0) (h : Tendsto (fun n => |a (n + 1)| / |a n|) atTop (𝓝 q)) (hq : q < 1) : K1 a :=
  absk ((kv (fun n hn => abs_pos.2 (h0 n hn)) h).1 hq)

example := p2_formula (a := fun n => (1 / 2 : ℝ) ^ n) (q := 1 / 2) (fun n _ => by positivity)
  ((pot2 (1 / 2) (by norm_num)).2.congr fun n => by rw [abs_of_pos (by positivity), abs_of_pos (by positivity)]) (by norm_num)

/-- |aₙ| = n²/2ⁿ ≥ 0.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p2-abs
besedilo: »Vzamemo absolutne vrednosti, da kriterij za nenegativne člene sploh smemo uporabiti: $|a_n| = \frac{n^2}{2^n}$.« -/
theorem p2_abs (n : ℕ) : |(-1) ^ n * ((n : ℝ) ^ 2 / 2 ^ n)| = (n : ℝ) ^ 2 / 2 ^ n ∧ 0 ≤ (n : ℝ) ^ 2 / 2 ^ n := ⟨congrFun p2a n, by positivity⟩

/-- Kvocient.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p2-kvocient
besedilo: »Kvocient: $\dfrac{|a_{n+1}|}{|a_n|} = \dfrac{(n+1)^2}{2^{n+1}} \cdot \dfrac{2^n}{n^2} = \dfrac{(n+1)^2}{2n^2}$.« -/
theorem p2_kvocient (n : ℕ) (hn : 1 ≤ n) : |(-1) ^ (n + 1) * (((n + 1 : ℕ) : ℝ) ^ 2 / 2 ^ (n + 1))| / |(-1) ^ n * ((n : ℝ) ^ 2 / 2 ^ n)| =
      ((n : ℝ) + 1) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) ∧
    ((n : ℝ) + 1) ^ 2 / 2 ^ (n + 1) * (2 ^ n / (n : ℝ) ^ 2) = ((n : ℝ) + 1) ^ 2 / (2 * (n : ℝ) ^ 2) := by
  rw [(p2_abs n).1, (p2_abs (n + 1)).1]; exact ⟨(p2q n hn).1, (p2q n hn).2.1⟩

example := p2_kvocient 1 le_rfl

/-- n = 10 in limita.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p2-limita
besedilo: »Pri $n = 10$ je to $\frac{121}{200} = 0{,}605$; v limiti $\left(1 + \frac1n\right)^2 \cdot \frac12 \to \frac12$.« -/
theorem p2_limita : ((10 : ℝ) + 1) ^ 2 / (2 * 10 ^ 2) = 121 / 200 ∧ (121 : ℝ) / 200 = 0.605 ∧
    (∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 2 / (2 * (n : ℝ) ^ 2) = (1 + 1 / (n : ℝ)) ^ 2 * (1 / 2)) ∧
    Tendsto (fun n : ℕ => (1 + 1 / (n : ℝ)) ^ 2 * (1 / 2)) atTop (𝓝 (1 / 2)) := ⟨by norm_num, by norm_num, fun n h => (p2q n h).2.2, p2l⟩

example := p2_limita.2.2.1 1 le_rfl

/-- q = 1/2 < 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p2-sklep
besedilo: »Ker je $q = \frac12 < 1$, $\sum |a_n|$ konvergira.« -/
theorem p2_sklep : (1 / 2 : ℝ) < 1 ∧ K1 fun n : ℕ => |(-1) ^ n * ((n : ℝ) ^ 2 / 2 ^ n)| := ⟨by norm_num, by rw [p2a]; exact p2k⟩

/-! ## Primer 3 -/

/-- Končna lega in Leibnizova ocena.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-formula
besedilo: »$S = 100\sum \frac{(-1)^{n+1}}{n} = 100 \ln 2$; Leibniz: $|S - S_n| \le \frac{100}{n+1}$« -/
theorem p3_formula : V1 (fun n => 100 * al n) (100 * log 2) ∧ ∀ n : ℕ, |100 * log 2 - 100 * A n| ≤ 100 / (n + 1) := by
  refine ⟨((A_lim.const_mul 100)).congr fun n => by unfold A; rw [Finset.mul_sum], fun n => ?_⟩
  rw [← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 100), div_eq_mul_one_div]
  exact mul_le_mul_of_nonneg_left (A_oc n) (by norm_num)

/-- S ≈ 69,3.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-lega
besedilo: »Lega po $n$ odsekih je $100$-kratnik delne vsote Lukove vrste, zato je $S = 100 \ln 2 \approx 69{,}3\,\mathrm{m}$ od starta.« -/
theorem p3_lega : (∀ n : ℕ, ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * (100 / ((k + 1 : ℕ) : ℝ)) = 100 * A n) ∧ V1 (fun n => 100 * al n) (100 * log 2) ∧
    |100 * log 2 - 69.3| < 0.05 := by
  refine ⟨fun n => ?_, p3_formula.1, by rw [abs_lt]; constructor <;> linarith [lnb.1, lnb.2]⟩
  unfold A al; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring

/-- n ≥ 99.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-stevilo
besedilo: »Leibniz: dovolj je $\frac{100}{n+1} \le 1$, torej $n + 1 \ge 100$, $n \ge 99$.« -/
theorem p3_stevilo (n : ℕ) : ((100 : ℝ) / (n + 1) ≤ 1 ↔ (n : ℝ) + 1 ≥ 100) ∧ ((n : ℝ) + 1 ≥ 100 ↔ n ≥ 99) := by
  refine ⟨div_le_one (by positivity), ?_⟩
  constructor
  · intro h; have : 100 ≤ n + 1 := by exact_mod_cast h
    omega
  · intro h; have : 100 ≤ n + 1 := by omega
    exact_mod_cast this

/-- Preverba.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-preverba
besedilo: »Preverba: po $99$ odsekih je lega $69{,}82\,\mathrm{m}$, odmik od $69{,}31\,\mathrm{m}$ je $0{,}50\,\mathrm{m}$.« -/
theorem p3_preverba : |100 * A 99 - 69.82| < 0.005 ∧ |100 * log 2 - 69.31| < 0.005 ∧ |(100 * A 99 - 100 * log 2) - 0.50| < 0.005 := by
  have := A99
  have e := A100
  have f : A 100 = A 99 - 1 / 100 := by have := (A_kor 49).2; norm_num at this ⊢; exact this
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [lnb.1, lnb.2]

/-- Skupna pot.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-pot
besedilo: »Skupna pot je $100 \sum \frac1n$, harmonična vrsta, ki divergira. Že po $99$ odsekih je $517{,}7\,\mathrm{m}$.« -/
theorem p3_pot : (∀ n : ℕ, ∑ k ∈ Finset.range n, 100 / ((k + 1 : ℕ) : ℝ) = 100 * H n) ∧ (¬ K1 fun n => 100 / (n : ℝ)) ∧ |100 * H 99 - 517.7| < 0.05 := by
  refine ⟨fun n => ?_, fun ⟨S, h⟩ => harm ⟨1 / 100 * S, (h.const_mul (1 / 100)).congr fun n => ?_⟩, by rw [abs_lt]; constructor <;> linarith [H99.1, H99.2]⟩
  · unfold H; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
  · rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring

/-- pomozno -/
theorem H_inf : Tendsto H atTop atTop := Real.tendsto_sum_range_one_div_nat_succ_atTop.congr fun n => by unfold H; push_cast; rfl

/-- Odgovor.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p3-odgovor
besedilo: »Odgovor: konča se približno $69{,}3\,\mathrm{m}$ od starta, po $99$ odsekih je manj kot $1\,\mathrm{m}$ od te točke, pretečena pot pa raste čez vse meje. Lega konvergira, pot ne: to je pogojna konvergenca.« -/
theorem p3_odgovor : |100 * log 2 - 69.3| < 0.05 ∧ |100 * log 2 - 100 * A 99| < 1 ∧ Tendsto (fun n => 100 * H n) atTop atTop ∧ PK fun n => 100 * al n := by
  refine ⟨p3_lega.2.2, ?_, H_inf.const_mul_atTop (by norm_num), ⟨_, p3_formula.1⟩, ?_⟩
  · have := abs_lt.1 p3_preverba.2.2
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]
  · have e : (fun n : ℕ => |100 * al n|) = fun n : ℕ => 100 / (n : ℝ) := by
      ext n; rw [abs_mul, harmonicna.1 n, abs_of_pos (by norm_num : (0 : ℝ) < 100)]; ring
    rw [e]; exact p3_pot.2.1

/-! ## Primer 4 -/

/-- pomozno -/
theorem spad (n : ℕ) (hn : n ≥ 1) : 1 / √((n + 1 : ℕ) : ℝ) ≤ 1 / √(n : ℝ) :=
  one_div_le_one_div_of_le (sqrt_pos.mpr (by exact_mod_cast hn)) (sqrt_le_sqrt (by push_cast; linarith))

/-- pomozno -/
theorem slim : Tendsto (fun n : ℕ => 1 / √(n : ℝ)) atTop (𝓝 0) := by
  simp only [one_div]
  exact tendsto_inv_atTop_zero.comp (tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)

/-- Konvergenca po Leibnizu.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p4-leibniz
besedilo: »$\frac{1}{\sqrt n}$ pada in gre proti $0$, zato po Leibnizu vrsta konvergira.« -/
theorem p4_leibniz : (∀ n ≥ 1, 1 / √((n + 1 : ℕ) : ℝ) ≤ 1 / √(n : ℝ)) ∧ Tendsto (fun n : ℕ => 1 / √(n : ℝ)) atTop (𝓝 0) ∧
    K1 fun n => (-1) ^ (n + 1) / √(n : ℝ) := by
  refine ⟨spad, slim, ?_⟩
  have := leibniz spad slim
  simpa only [← div_eq_mul_one_div] using this

example := p4_leibniz.1 1 le_rfl

/-- Pogojna konvergenca.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#p4-pogojno
besedilo: »Ker je $\frac{1}{\sqrt n} \ge \frac1n$ in $\sum \frac1n$ divergira, po primerjalnem kriteriju divergira tudi $\sum \frac{1}{\sqrt n}$ (to je $p = \frac12 \le 1$). Vrsta torej konvergira **pogojno**.« -/
theorem p4_pogojno : (∀ n : ℕ, 1 ≤ n → 1 / √(n : ℝ) ≥ 1 / (n : ℝ)) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧ (¬ K1 fun n => 1 / √(n : ℝ)) ∧
    (∀ n : ℕ, 1 / √(n : ℝ) = 1 / (n : ℝ) ^ (1 / 2 : ℝ)) ∧ (1 / 2 : ℝ) ≤ 1 ∧ PK fun n => (-1) ^ (n + 1) / √(n : ℝ) := by
  have e : ∀ n : ℕ, 1 / √(n : ℝ) = 1 / (n : ℝ) ^ (1 / 2 : ℝ) := fun n => by rw [Real.sqrt_eq_rpow]
  have d : ¬ K1 fun n => 1 / √(n : ℝ) := by rw [funext e, pser]; norm_num
  refine ⟨fun n hn => ?_, harm, d, e, by norm_num, p4_leibniz.2.2, ?_⟩
  · have h : (1 : ℝ) ≤ n := by exact_mod_cast hn
    refine one_div_le_one_div_of_le (sqrt_pos.2 (by linarith)) ?_
    rw [Real.sqrt_le_left (by linarith)]; nlinarith
  · have : (fun n : ℕ => |(-1) ^ (n + 1) / √(n : ℝ)|) = fun n : ℕ => 1 / √(n : ℝ) := by
      ext n; rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg (sqrt_nonneg _)]
    rw [this]; exact d

example := p4_pogojno.1 1 le_rfl

/-! ## Pogoste napake in povzetek -/

/-- Potrebni pogoj ne zadošča.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-clen
besedilo: »To je le potreben pogoj. Harmonična vrsta ima $\frac1n \to 0$, a divergira.« -/
theorem napaka_clen : (∀ a, K1 a → Tendsto a atTop (𝓝 0)) ∧ Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧ ¬ K1 fun n => 1 / (n : ℝ) :=
  ⟨fun _ h => pot (k1_k0.1 h), lim1n, harm⟩

example := napaka_clen.1 _ pser2

/-- Velja le obratno.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-obrat
besedilo: »Velja le obratno. Alternirajoča harmonična vrsta konvergira, $\sum \frac1n$ pa ne.« -/
theorem napaka_obrat : (∀ a, AK a → K1 a) ∧ K1 al ∧ ¬ K1 fun n => 1 / (n : ℝ) := ⟨fun _ => absk, altK.1, harm⟩

example := napaka_obrat.1 _ ak2

/-- pomozno -/
theorem hkv (n : ℕ) (h : 1 ≤ n) : (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ)) = n / (n + 1) ∧ (n : ℝ) / (n + 1) < 1 := by
  have : (0 : ℝ) < n := by exact_mod_cast h
  exact ⟨by push_cast; field_simp, by rw [div_lt_one (by linarith)]; linarith⟩

/-- pomozno -/
theorem hl : Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) := tendsto_natCast_div_add_atTop 1

/-- Kvocient manjši od 1, limita 1, divergenca.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-kvocient
besedilo: »Pri $\sum\frac1n$ je $\frac{n}{n+1} < 1$ za vsak $n$, a limita je $1$ in vrsta divergira« -/
theorem napaka_kvocient : (∀ n : ℕ, 1 ≤ n → (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ)) = n / (n + 1) ∧ (n : ℝ) / (n + 1) < 1) ∧
    Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) ∧ ¬ K1 fun n => 1 / (n : ℝ) := ⟨hkv, hl, harm⟩

example := napaka_kvocient.1 1 le_rfl

/-- Zadošča limita kvocienta q < 1 ali skupna meja r < 1 za vse dovolj velike n.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kvocient-r
besedilo: »Kriterij zahteva limito $q < 1$ (ali vsaj $\frac{a_{n+1}}{a_n} \le r$ za isti $r < 1$ pri vseh velikih $n$).« -/
theorem kvocient_r {a : ℕ → ℝ} (h0 : ∀ n ≥ 1, 0 < a n) : (∀ q < 1, Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 q) → K1 a) ∧
    ∀ r < 1, (∀ᶠ n in atTop, a (n + 1) / a n ≤ r) → K1 a := by
  refine ⟨fun q hq h => (kv h0 h).1 hq, fun r hr h => ?_⟩
  have s : Summable a := summable_of_ratio_norm_eventually_le (r := r) hr (by
    filter_upwards [h, eventually_ge_atTop 1] with n hn h1
    have p := h0 n h1
    rw [Real.norm_of_nonneg (h0 _ (by omega)).le, Real.norm_of_nonneg p.le]
    exact (div_le_iff₀ p).1 hn)
  exact ⟨_, ((summable_nat_add_iff 1).2 s).hasSum.tendsto_sum_nat⟩

example := (kvocient_r (a := fun n => (1 / 2 : ℝ) ^ n) fun n _ => by positivity).1 (1 / 2) (by norm_num) (pot2 (1 / 2) (by norm_num)).2
example := (kvocient_r (a := fun n => (1 / 2 : ℝ) ^ n) fun n _ => by positivity).2 (3 / 4) (by norm_num)
  (((pot2 (1 / 2) (by norm_num)).2.eventually_lt_const (by norm_num : (1 / 2 : ℝ) < 3 / 4)).mono fun _ h => h.le)

/-- q = 1 pri obeh vrstah.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-ena
besedilo: »Pri $q = 1$ kriterij molči: $\sum\frac1n$ divergira, $\sum\frac{1}{n^2}$ konvergira, obe imata $q = 1$.« -/
theorem napaka_ena : (¬ K1 fun n => 1 / (n : ℝ)) ∧ (K1 fun n => 1 / (n : ℝ) ^ 2) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1) := ⟨harm, pser2, kvoc1⟩

/-- pomozno -/
theorem T_pre : (∀ j, 1 ≤ pr j) ∧ (∀ m ≥ 1, ∃! j, pr j = m) ∧ V1 al (log 2) ∧ V0 (fun j => al (pr j)) (3 / 2 * log 2) ∧ 3 / 2 * log 2 ≠ log 2 :=
  ⟨pr_bij.1, pr_bij.2, alth, T_lim.2.2, fun h => by linarith [lnb.1]⟩

/-- Pri pogojni konvergenci lahko preureditev spremeni vsoto (Lukov primer).
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#napaka-preureditev
besedilo: »Pri pogojni lahko preureditev spremeni vsoto, kot pri Luki.« -/
theorem napaka_preureditev : PK al ∧ (∀ j, 1 ≤ pr j) ∧ (∀ m ≥ 1, ∃! j, pr j = m) ∧ V1 al (log 2) ∧ V0 (fun j => al (pr j)) (3 / 2 * log 2) ∧
    3 / 2 * log 2 ≠ log 2 := ⟨altK, T_pre⟩

example := napaka_preureditev.2.2.1 1 le_rfl

/-- Absolutna konvergenca.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#povz-absolutna
besedilo: »Absolutna konvergenca: $\sum |a_n|$ konvergira. Iz nje sledi konvergenca $\sum a_n$.« -/
theorem povz_absolutna {a : ℕ → ℝ} (h : K1 fun n => |a n|) : AK a ∧ K1 a := ⟨h, absk h⟩

example := povz_absolutna ak2

/-- Pogojna konvergenca.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#povz-pogojna
besedilo: »Pogojna konvergenca: $\sum a_n$ konvergira, $\sum |a_n|$ divergira (npr. $\sum \frac{(-1)^{n+1}}{n} = \ln 2$).« -/
theorem povz_pogojna : (∀ a, PK a ↔ K1 a ∧ ¬ K1 fun n => |a n|) ∧ PK al ∧ V1 al (log 2) := ⟨fun _ => Iff.rfl, altK, alth⟩

/-- Pri q = 1 kriterija ne odločita.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#povz-kriteriji
besedilo: »pri $q = 1$ kvocientni in korenski ne odločita.« -/
theorem povz_kriteriji : (¬ K1 fun n => 1 / (n : ℝ)) ∧ (K1 fun n => 1 / (n : ℝ) ^ 2) ∧
    (Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) / (1 / (n : ℝ))) atTop (𝓝 1) ∧
      Tendsto (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ) ^ 2) / (1 / (n : ℝ) ^ 2)) atTop (𝓝 1)) ∧
    Tendsto (fun n : ℕ => (1 / (n : ℝ) ^ 2) ^ (1 / (n : ℝ))) atTop (𝓝 1) ∧ Tendsto (fun n : ℕ => (1 / (n : ℝ)) ^ (1 / (n : ℝ))) atTop (𝓝 1) :=
  ⟨harm, pser2, kvoc1, koren1⟩

/-- Leibniz.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#povz-leibniz
besedilo: »Leibniz: $a_n \searrow 0 \Rightarrow \sum (-1)^{n+1} a_n$ konvergira in $|S - S_n| \le a_{n+1}$.« -/
theorem povz_leibniz {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : ∃ S, V1 (fun n => (-1) ^ (n + 1) * a n) S ∧
    ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * a (k + 1)| ≤ a (n + 1) := lb h h0

example := povz_leibniz pad lim1n

/-- Dirichlet.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#povz-preureditev
besedilo: »Absolutno konvergentno vrsto smemo preurediti brez spremembe vsote« -/
theorem povz_preureditev {a : ℕ → ℝ} (h : AK a) {S : ℝ} (hS : V1 a S) (σ : ℕ ≃ ℕ) : V0 (fun j => a (σ j + 1)) S := dir h hS σ

example := povz_preureditev ak2 sq_ln (Equiv.refl ℕ)

/-! ## Naloga 1 -/

/-- Člen (x − 2)ⁿ/(n·3ⁿ). -/
noncomputable def c (x : ℝ) (n : ℕ) : ℝ := (x - 2) ^ n / (n * 3 ^ n)

/-- pomozno -/
theorem cabs (x : ℝ) (n : ℕ) : |c x n| = |x - 2| ^ n / (n * 3 ^ n) := by
  unfold c; rw [abs_div, abs_pow, abs_of_nonneg (by positivity : (0 : ℝ) ≤ n * 3 ^ n)]

/-- pomozno -/
theorem c2 : AK (c 2) ∧ ∀ n ≥ 1, c 2 n = 0 := by
  have e : ∀ n ≥ 1, c 2 n = 0 := fun n hn => by unfold c; rw [sub_self, zero_pow (by omega), zero_div]
  refine ⟨⟨0, ?_⟩, e⟩
  unfold V1
  have : (fun n => ∑ k ∈ Finset.range n, |c 2 (k + 1)|) = fun _ => 0 := funext fun n => Finset.sum_eq_zero fun k _ => by rw [e _ (by omega), abs_zero]
  rw [this]; exact tendsto_const_nhds

/-- pomozno -/
theorem cq {x : ℝ} (h : x ≠ 2) : (∀ n ≥ 1, 0 < |c x n|) ∧ (∀ n ≥ 1, |c x (n + 1)| / |c x n| = |x - 2| / 3 * (n / (n + 1))) ∧
    Tendsto (fun n => |c x (n + 1)| / |c x n|) atTop (𝓝 (|x - 2| / 3)) := by
  have p : 0 < |x - 2| := abs_pos.2 (sub_ne_zero.2 h)
  have a : ∀ n ≥ 1, 0 < |c x n| := fun n hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [cabs]; positivity
  have b : ∀ n ≥ 1, |c x (n + 1)| / |c x n| = |x - 2| / 3 * (n / (n + 1)) := fun n hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [cabs, cabs, pow_succ, pow_succ]; push_cast; field_simp
  refine ⟨a, b, ?_⟩
  have := hl.const_mul (|x - 2| / 3)
  rw [mul_one] at this
  refine this.congr' ?_
  filter_upwards [eventually_ge_atTop 1] with n hn using (b n hn).symm

/-- pomozno -/
theorem cak {x : ℝ} (h : -1 < x ∧ x < 5) : AK (c x) := by
  by_cases e : x = 2
  · rw [e]; exact c2.1
  · refine (kv (cq e).1 (cq e).2.2).1 ?_
    rw [div_lt_one (by norm_num), abs_lt]; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem cdiv {x : ℝ} (h : x < -1 ∨ 5 < x) : 1 < |x - 2| / 3 ∧ (∃ N, ∀ n ≥ N, |c x n| < |c x (n + 1)|) ∧ ¬ Tendsto (c x) atTop (𝓝 0) ∧ ¬ K1 (c x) := by
  have q : 1 < |x - 2| / 3 := by
    rw [lt_div_iff₀ (by norm_num), one_mul, lt_abs]; rcases h with h | h
    · right; linarith
    · left; linarith
  have e : x ≠ 2 := by rintro rfl; rcases h with h | h <;> norm_num at h
  obtain ⟨m, k⟩ := raz (eventually_atTop.2 ⟨1, (cq e).1⟩) (cq e).2.2 q
  have l : ¬ Tendsto (c x) atTop (𝓝 0) := fun t => k (by simpa using t.abs)
  exact ⟨q, m, l, fun t => l (pot (k1_k0.1 t))⟩

/-- pomozno -/
theorem c5 : (∀ n : ℕ, c 5 n = 3 ^ n / (n * 3 ^ n) ∧ c 5 n = 1 / n) ∧ ¬ K1 (c 5) := by
  have e : ∀ n : ℕ, c 5 n = 3 ^ n / (n * 3 ^ n) ∧ c 5 n = 1 / n := fun n => by
    have : c 5 n = 3 ^ n / (n * 3 ^ n) := by unfold c; norm_num
    refine ⟨this, ?_⟩
    rw [this, div_mul_eq_div_div_swap, div_self (by positivity)]
  refine ⟨e, ?_⟩
  rw [show c 5 = fun n : ℕ => 1 / (n : ℝ) from funext fun n => (e n).2]; exact harm

/-- pomozno -/
theorem cm1 : (∀ n : ℕ, c (-1) n = (-3) ^ n / (n * 3 ^ n) ∧ c (-1) n = (-1) ^ n / n) ∧ K1 (c (-1)) ∧ (∀ n, |c (-1) n| = 1 / (n : ℝ)) ∧
    ¬ K1 fun n => |c (-1) n| := by
  have e : ∀ n : ℕ, c (-1) n = (-3) ^ n / (n * 3 ^ n) ∧ c (-1) n = (-1) ^ n / n := fun n => by
    have : c (-1) n = (-3) ^ n / (n * 3 ^ n) := by unfold c; norm_num
    refine ⟨this, ?_⟩
    rw [this, neg_pow, mul_comm (n : ℝ), mul_comm ((-1 : ℝ) ^ n), mul_div_mul_left _ _ (by positivity)]
  have a : ∀ n, |c (-1) n| = 1 / (n : ℝ) := fun n => by rw [(e n).2, abs_div, abs_pow, abs_neg, abs_one, one_pow, Nat.abs_cast]
  refine ⟨e, ⟨-log 2, (Tendsto.neg alth).congr fun n => ?_⟩, a, by rw [funext a]; exact harm⟩
  rw [← Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl fun k _ => by
    rw [(e _).2]; show -((-1 : ℝ) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℝ)) = _; rw [pow_succ (-1 : ℝ) (k + 1)]; ring

/-- Absolutne vrednosti; x = 2.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-abs
besedilo: »Absolutne vrednosti členov: $|a_n| = \dfrac{|x-2|^n}{n \cdot 3^n}$. Pri $x = 2$ so vsi členi $0$ in vrsta konvergira absolutno« -/
theorem n1_abs : (∀ x n, |c x n| = |x - 2| ^ n / (n * 3 ^ n)) ∧ (∀ n ≥ 1, c 2 n = 0) ∧ AK (c 2) := ⟨cabs, c2.2, c2.1⟩

example := n1_abs.2.1 1 le_rfl

/-- Kvocient.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-kvocient
besedilo: »Kvocientni kriterij: $\dfrac{|a_{n+1}|}{|a_n|} = \dfrac{|x-2|}{3} \cdot \dfrac{n}{n+1} \to \dfrac{|x-2|}{3} = q$.« -/
theorem n1_kvocient {x : ℝ} (h : x ≠ 2) : (∀ n ≥ 1, |c x (n + 1)| / |c x n| = |x - 2| / 3 * (n / (n + 1))) ∧
    Tendsto (fun n => |c x (n + 1)| / |c x n|) atTop (𝓝 (|x - 2| / 3)) := (cq h).2

example := n1_kvocient (x := 3) (by norm_num)

/-- q < 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-manj
besedilo: »$q < 1$ natanko za $|x - 2| < 3$, torej za $-1 < x < 5$: tam vrsta konvergira absolutno.« -/
theorem n1_manj (x : ℝ) : (|x - 2| / 3 < 1 ↔ |x - 2| < 3) ∧ (|x - 2| < 3 ↔ -1 < x ∧ x < 5) ∧ (-1 < x ∧ x < 5 → AK (c x)) := by
  refine ⟨div_lt_one (by norm_num), ?_, cak⟩
  rw [abs_lt]; constructor <;> intro h <;> constructor <;> linarith [h.1, h.2]

example := (n1_manj 0).2.2 (by norm_num)

/-- q > 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-vec
besedilo: »$q > 1$ za $x < -1$ ali $x > 5$: od nekega $n$ naprej $|a_n|$ narašča, zato členi ne gredo proti $0$ in vrsta divergira.« -/
theorem n1_vec {x : ℝ} (h : x < -1 ∨ 5 < x) : 1 < |x - 2| / 3 ∧ (∃ N, ∀ n ≥ N, |c x n| < |c x (n + 1)|) ∧ ¬ Tendsto (c x) atTop (𝓝 0) ∧ ¬ K1 (c x) := cdiv h

example := n1_vec (x := 6) (by norm_num)

/-- q = 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-ena
besedilo: »$q = 1$ pri $x = 5$ in $x = -1$« -/
theorem n1_ena (x : ℝ) : |x - 2| / 3 = 1 ↔ x = 5 ∨ x = -1 := by
  rw [div_eq_one_iff_eq (by norm_num), abs_eq (by norm_num)]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith

/-- x = 5.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-pet
besedilo: »$x = 5$: $a_n = \dfrac{3^n}{n \cdot 3^n} = \dfrac1n$, harmonična vrsta, divergira.« -/
theorem n1_pet : (∀ n : ℕ, c 5 n = 3 ^ n / (n * 3 ^ n) ∧ c 5 n = 1 / n) ∧ ¬ K1 (c 5) := c5

/-- x = −1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-minus
besedilo: »$x = -1$: $a_n = \dfrac{(-3)^n}{n \cdot 3^n} = \dfrac{(-1)^n}{n}$. Ker $\frac1n$ pada proti $0$, vrsta po Leibnizu konvergira; $\sum |a_n| = \sum \frac1n$ divergira, torej je konvergenca pogojna.« -/
theorem n1_minus : (∀ n : ℕ, c (-1) n = (-3) ^ n / (n * 3 ^ n) ∧ c (-1) n = (-1) ^ n / n) ∧ (∀ n ≥ 1, 1 / ((n + 1 : ℕ) : ℝ) ≤ 1 / (n : ℝ)) ∧
    Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) ∧ K1 (c (-1)) ∧ (∀ n, |c (-1) n| = 1 / (n : ℝ)) ∧ PK (c (-1)) :=
  ⟨cm1.1, pad, lim1n, cm1.2.1, cm1.2.2.1, cm1.2.1, cm1.2.2.2⟩

example := n1_minus.2.1 1 le_rfl

/-- bₙ = 1/(n·2ⁿ). -/
noncomputable def b (n : ℕ) : ℝ := 1 / (n * 2 ^ n)

/-- pomozno -/
theorem bpad (n : ℕ) (hn : n ≥ 1) : b (n + 1) ≤ b n := by
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  unfold b
  refine one_div_le_one_div_of_le (by positivity) ?_
  have : (2 : ℝ) ^ n ≤ 2 ^ (n + 1) := pow_le_pow_right₀ one_le_two (by omega)
  push_cast
  exact mul_le_mul (by linarith) this (by positivity) (by linarith)

/-- pomozno -/
theorem blim : Tendsto b atTop (𝓝 0) := by
  refine squeeze_zero (fun n => by unfold b; positivity) (fun n => ?_) lim1n
  unfold b
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  · have h : (0 : ℝ) < n := by exact_mod_cast hn
    exact one_div_le_one_div_of_le h (le_mul_of_one_le_right h.le (one_le_pow₀ one_le_two))

/-- pomozno -/
theorem cpol (n : ℕ) : c (1 / 2) n = (-1) ^ n / (n * 2 ^ n) ∧ c (1 / 2) n = -((-1) ^ (n + 1) * b n) := by
  have : c (1 / 2) n = (-1) ^ n / (n * 2 ^ n) := by
    unfold c
    rw [show (1 / 2 - 2 : ℝ) = -1 * (1 / 2) * 3 by norm_num, mul_pow, mul_pow, mul_div_mul_right _ _ (by positivity), div_pow, one_pow]
    rw [mul_one_div, div_div, mul_comm]
  exact ⟨this, by rw [this]; unfold b; rw [pow_succ]; ring⟩

/-- pomozno -/
theorem cS : V1 (c (1 / 2)) (-log (3 / 2)) ∧ ∀ S, V1 (c (1 / 2)) S → ∀ n, |S - ∑ k ∈ Finset.range n, c (1 / 2) (k + 1)| ≤ b (n + 1) := by
  refine ⟨?_, fun S h n => ?_⟩
  · have := vlog (u := 1 / 2) (by norm_num) (by norm_num)
    rw [show (1 : ℝ) + 1 / 2 = 3 / 2 by norm_num] at this
    refine (Tendsto.neg this).congr fun n => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [(cpol _).2]; unfold b; show -((-1 : ℝ) ^ (k + 1 + 1) * (1 / 2) ^ (k + 1) / ((k + 1 : ℕ) : ℝ)) = _; rw [div_pow, one_pow]; field_simp
  · have := leibn bpad blim (S := -S) ((Tendsto.neg h).congr fun n => by
      rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun k _ => by rw [(cpol _).2, neg_neg]) n
    rw [← abs_neg]
    refine le_trans (le_of_eq ?_) this
    congr 1
    rw [neg_sub, sub_eq_add_neg, add_comm, sub_eq_add_neg, ← Finset.sum_neg_distrib]
    congr 1
    exact Finset.sum_congr rfl fun k _ => by rw [(cpol _).2]

/-- x = 1/2.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-pol
besedilo: »Pri $x = \frac12$ je $x - 2 = -\frac32$ in $a_n = \dfrac{(-1)^n}{n \cdot 2^n}$. Zaporedje $b_n = \dfrac{1}{n \cdot 2^n}$ pada proti $0$, zato velja $|S - S_n| \le b_{n+1}$.« -/
theorem n1_pol : (1 / 2 : ℝ) - 2 = -(3 / 2) ∧ (∀ n, c (1 / 2) n = (-1) ^ n / (n * 2 ^ n)) ∧ (∀ n ≥ 1, b (n + 1) ≤ b n) ∧ Tendsto b atTop (𝓝 0) ∧
    ∀ S, V1 (c (1 / 2)) S → ∀ n, |S - ∑ k ∈ Finset.range n, c (1 / 2) (k + 1)| ≤ b (n + 1) := ⟨by norm_num, fun n => (cpol n).1, bpad, blim, cS.2⟩

example := n1_pol.2.2.1 1 le_rfl
example := n1_pol.2.2.2.2 _ cS.1 9

/-- pomozno -/
theorem bst : b 9 = 1 / 4608 ∧ b 10 = 1 / 10240 := by norm_num [b]

/-- Najmanjši n je 9.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-n
besedilo: »$b_9 = \dfrac{1}{9 \cdot 512} = \dfrac{1}{4608} \approx 2{,}17 \cdot 10^{-4}$ je preveč, $b_{10} = \dfrac{1}{10 \cdot 1024} = \dfrac{1}{10\,240} \approx 9{,}77 \cdot 10^{-5} \le 10^{-4}$. Potrebujemo $n + 1 = 10$, torej $n = 9$.« -/
theorem n1_n : (b 9 = 1 / (9 * 512) ∧ (1 : ℝ) / (9 * 512) = 1 / 4608 ∧ |(1 : ℝ) / 4608 - 2.17 * 10 ^ (-4 : ℤ)| < 0.000001 ∧ b 9 > 10 ^ (-4 : ℤ)) ∧
    (b 10 = 1 / (10 * 1024) ∧ (1 : ℝ) / (10 * 1024) = 1 / 10240 ∧ |(1 : ℝ) / 10240 - 9.77 * 10 ^ (-5 : ℤ)| < 0.0000001 ∧ b 10 ≤ 10 ^ (-4 : ℤ)) ∧
    IsLeast {n : ℕ | b (n + 1) ≤ 10 ^ (-4 : ℤ)} 9 := by
  have g : b 9 > 10 ^ (-4 : ℤ) := by rw [bst.1]; norm_num
  have l : b 10 ≤ 10 ^ (-4 : ℤ) := by rw [bst.2]; norm_num
  refine ⟨⟨by rw [bst.1]; norm_num, by norm_num, by norm_num [abs_lt], g⟩, ⟨by rw [bst.2]; norm_num, by norm_num, by norm_num [abs_lt], l⟩, l, fun n h => ?_⟩
  by_contra k
  have m : ∀ i, n + 1 + i ≤ 9 → b (n + 1 + i) ≤ b (n + 1) := fun i => by
    induction i with
    | zero => exact fun _ => le_rfl
    | succ i ih => exact fun hi => (bpad (n + 1 + i) (by omega)).trans (ih (by omega))
  have := m (8 - n) (by omega)
  rw [show n + 1 + (8 - n) = 9 by omega] at this
  have h : b (n + 1) ≤ 10 ^ (-4 : ℤ) := h
  linarith

/-- pomozno -/
theorem c9 : ∑ k ∈ Finset.range 9, c (1 / 2) (k + 1) = -(1 / 2) + 1 / 8 - 1 / 24 + 1 / 64 - 1 / 160 + 1 / 384 - 1 / 896 + 1 / 2048 - 1 / 4608 := by
  simp only [(cpol _).1]; norm_num [Finset.sum_range_succ]

/-- S₉.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-s9
besedilo: »$S_9 = -\frac12 + \frac18 - \frac1{24} + \frac1{64} - \frac1{160} + \frac1{384} - \frac1{896} + \frac1{2048} - \frac1{4608} \approx -0{,}4055$.« -/
theorem n1_s9 : ∑ k ∈ Finset.range 9, c (1 / 2) (k + 1) = -(1 / 2) + 1 / 8 - 1 / 24 + 1 / 64 - 1 / 160 + 1 / 384 - 1 / 896 + 1 / 2048 - 1 / 4608 ∧
    |(-(1 / 2) + 1 / 8 - 1 / 24 + 1 / 64 - 1 / 160 + 1 / 384 - 1 / 896 + 1 / 2048 - 1 / 4608 : ℝ) - (-0.4055)| < 0.00005 := ⟨c9, by norm_num [abs_lt]⟩

/-- Odgovor.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n1-odgovor
besedilo: »Odgovor: vrsta konvergira absolutno za $-1 < x < 5$, pogojno pri $x = -1$, divergira za $x < -1$ in $x \ge 5$. Pri $x = \frac12$ zadošča $9$ členov, $S \approx -0{,}4055$ z napako največ $10^{-4}$ (točno je $S = -\ln\frac32 \approx -0{,}40547$).« -/
theorem n1_odgovor : (∀ x, -1 < x → x < 5 → AK (c x)) ∧ PK (c (-1)) ∧ (∀ x, x < -1 ∨ 5 ≤ x → ¬ K1 (c x)) ∧
    (|(-log (3 / 2)) - ∑ k ∈ Finset.range 9, c (1 / 2) (k + 1)| ≤ 10 ^ (-4 : ℤ) ∧ |-log (3 / 2) - (-0.4055)| ≤ 10 ^ (-4 : ℤ)) ∧
    V1 (c (1 / 2)) (-log (3 / 2)) ∧ |-log (3 / 2) - (-0.40547)| < 0.00001 := by
  have h := cS.2 _ cS.1 16
  have e : ∑ k ∈ Finset.range 16, c (1 / 2) (k + 1) = ∑ k ∈ Finset.range 16, (-1 : ℝ) ^ (k + 1) / (((k + 1 : ℕ) : ℝ) * 2 ^ (k + 1)) :=
    Finset.sum_congr rfl fun k _ => (cpol _).1
  rw [e] at h
  norm_num [Finset.sum_range_succ, b] at h
  have h := abs_le.1 h
  refine ⟨fun x a d => cak ⟨a, d⟩, ⟨cm1.2.1, cm1.2.2.2⟩, fun x a => ?_, ⟨(cS.2 _ cS.1 9).trans n1_n.2.1.2.2.2, ?_⟩, cS.1, ?_⟩
  · rcases a with a | a
    · exact (cdiv (Or.inl a)).2.2.2
    · rcases a.lt_or_eq with a | rfl
      · exact (cdiv (Or.inr a)).2.2.2
      · exact c5.2
  · rw [abs_le]; norm_num; constructor <;> linarith [h.1, h.2]
  · rw [abs_lt]; constructor <;> linarith [h.1, h.2]

example := n1_odgovor.1 0 (by norm_num) (by norm_num)
example := n1_odgovor.2.2.1 5 (by norm_num)

/-! ## Naloga 2 -/

/-- A₂ₘ = H₂ₘ − Hₘ.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-a
besedilo: »$A_{2m} = H_{2m} - 2\left(\frac12 + \frac14 + \cdots + \frac1{2m}\right) = H_{2m} - H_m$.« -/
theorem n2_a (m : ℕ) : A (2 * m) = H (2 * m) - 2 * ∑ k ∈ Finset.range m, 1 / (2 * ((k + 1 : ℕ) : ℝ)) ∧
    H (2 * m) - 2 * ∑ k ∈ Finset.range m, 1 / (2 * ((k + 1 : ℕ) : ℝ)) = H (2 * m) - H m := by
  have : 2 * ∑ k ∈ Finset.range m, 1 / (2 * ((k + 1 : ℕ) : ℝ)) = H m := by
    unfold H; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by push_cast; field_simp
  rw [this]; exact ⟨A_H m, rfl⟩

/-- pomozno -/
theorem lih (k : ℕ) : ∑ j ∈ Finset.range k, 1 / (2 * (j : ℝ) + 1) = H (2 * k) - 1 / 2 * H k := by
  induction k with
  | zero => simp [H]
  | succ k ih => rw [Finset.sum_range_succ, ih, show 2 * (k + 1) = 2 * k + 1 + 1 by ring, H_kor, H_kor, H_kor]; push_cast; field_simp; ring

/-- pomozno -/
theorem sod (k : ℕ) : ∑ j ∈ Finset.range k, 1 / (2 * (j : ℝ) + 2) = 1 / 2 * H k := by
  unfold H; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by push_cast; field_simp

/-- Členi T₃ₖ: prvih 2k lihih in prvih k sodih imenovalcev.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-cleni
besedilo: »Po $k$ trojicah vsebuje $T_{3k}$ pozitivne člene $1, \frac13, \ldots, \frac{1}{4k-1}$ (prvih $2k$ lihih imenovalcev) in negativne $\frac12, \frac14, \ldots, \frac1{2k}$ (prvih $k$ sodih).« -/
theorem n2_cleni (k : ℕ) : T (3 * k) = ∑ j ∈ Finset.range (2 * k), 1 / (2 * (j : ℝ) + 1) - ∑ j ∈ Finset.range k, 1 / (2 * (j : ℝ) + 2) := by
  rw [lih, sod, T_H]; ring_nf

/-- Vsoti lihih in sodih.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-vsoti
besedilo: »Vsota lihih: $1 + \frac13 + \cdots + \frac1{4k-1} = H_{4k} - \frac12 H_{2k}$. Vsota sodih: $\frac12 + \cdots + \frac1{2k} = \frac12 H_k$.« -/
theorem n2_vsoti (k : ℕ) : ∑ j ∈ Finset.range (2 * k), 1 / (2 * (j : ℝ) + 1) = H (4 * k) - 1 / 2 * H (2 * k) ∧
    ∑ j ∈ Finset.range k, 1 / (2 * (j : ℝ) + 2) = 1 / 2 * H k := ⟨by rw [lih]; ring_nf, sod k⟩

/-- T₃ₖ.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-t
besedilo: »Torej $T_{3k} = H_{4k} - \frac12 H_{2k} - \frac12 H_k$.« -/
theorem n2_t (k : ℕ) : T (3 * k) = H (4 * k) - 1 / 2 * H (2 * k) - 1 / 2 * H k := T_H k

/-- Zveza.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-zveza
besedilo: »Po koraku 1 je $A_{4k} + \frac12 A_{2k} = (H_{4k} - H_{2k}) + \frac12 (H_{2k} - H_k) = H_{4k} - \frac12 H_{2k} - \frac12 H_k = T_{3k}$.« -/
theorem n2_zveza (k : ℕ) : A (4 * k) + 1 / 2 * A (2 * k) = (H (4 * k) - H (2 * k)) + 1 / 2 * (H (2 * k) - H k) ∧
    (H (4 * k) - H (2 * k)) + 1 / 2 * (H (2 * k) - H k) = H (4 * k) - 1 / 2 * H (2 * k) - 1 / 2 * H k ∧
    H (4 * k) - 1 / 2 * H (2 * k) - 1 / 2 * H k = T (3 * k) := by
  refine ⟨by rw [show 4 * k = 2 * (2 * k) by ring, A_H, A_H], by ring, (T_H k).symm⟩

/-- k = 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-preverba
besedilo: »Preverba pri $k = 1$: $T_3 = 1 + \frac13 - \frac12 = \frac56$ in $A_4 + \frac12 A_2 = \frac7{12} + \frac14 = \frac56$.« -/
theorem n2_preverba : T 3 = 1 + 1 / 3 - 1 / 2 ∧ (1 : ℝ) + 1 / 3 - 1 / 2 = 5 / 6 ∧ A 4 + 1 / 2 * A 2 = 7 / 12 + 1 / 4 ∧ (7 : ℝ) / 12 + 1 / 4 = 5 / 6 := by
  refine ⟨by norm_num [T, al, pr, Finset.sum_range_succ], by norm_num, by norm_num [A, al, Finset.sum_range_succ], by norm_num⟩

/-- Limita T₃ₖ.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-limita
besedilo: »Ker $A_n \to \ln 2$, gre $T_{3k} \to \ln 2 + \frac12 \ln 2 = \frac32 \ln 2 \approx 1{,}0397$.« -/
theorem n2_limita : Tendsto A atTop (𝓝 (log 2)) ∧ Tendsto (fun k => T (3 * k)) atTop (𝓝 (log 2 + 1 / 2 * log 2)) ∧ log 2 + 1 / 2 * log 2 = 3 / 2 * log 2 ∧
    |3 / 2 * log 2 - 1.0397| < 0.00005 := by
  have e : log 2 + 1 / 2 * log 2 = 3 / 2 * log 2 := by ring
  exact ⟨A_lim, by rw [e]; exact T3_lim, e, by rw [abs_lt]; constructor <;> linarith [lnb.1, lnb.2]⟩

/-- Preostale delne vsote.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-preostale
besedilo: »Preostale delne vsote: $T_{3k+1} = T_{3k} + \frac{1}{4k+1}$ in $T_{3k+2} = T_{3k+1} + \frac{1}{4k+3}$. Dodana člena gresta proti $0$, zato imajo vsa tri podzaporedja isto limito in $T_n \to \frac32 \ln 2$.« -/
theorem n2_preostale : (∀ k : ℕ, T (3 * k + 1) = T (3 * k) + 1 / (4 * k + 1) ∧ T (3 * k + 2) = T (3 * k + 1) + 1 / (4 * k + 3)) ∧
    (Tendsto (fun k : ℕ => 1 / (4 * (k : ℝ) + 1)) atTop (𝓝 0) ∧ Tendsto (fun k : ℕ => 1 / (4 * (k : ℝ) + 3)) atTop (𝓝 0)) ∧
    (Tendsto (fun k => T (3 * k)) atTop (𝓝 (3 / 2 * log 2)) ∧ Tendsto (fun k => T (3 * k + 1)) atTop (𝓝 (3 / 2 * log 2)) ∧
      Tendsto (fun k => T (3 * k + 2)) atTop (𝓝 (3 / 2 * log 2))) ∧ Tendsto T atTop (𝓝 (3 / 2 * log 2)) :=
  ⟨fun k => ⟨(T_kor k).1, (T_kor k).2.1⟩, ⟨by simpa using dod 1 one_pos, by simpa using dod 3 (by norm_num)⟩, ⟨T3_lim, T_lim.1, T_lim.2.1⟩, T_lim.2.2⟩

/-- Pogoj Dirichletovega izreka ni izpolnjen.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-dirichlet
besedilo: »Tu je $\sum \left|\frac{(-1)^{n+1}}{n}\right| = \sum \frac1n$ divergentna, vrsta konvergira le pogojno« -/
theorem n2_dirichlet : (∀ n, |al n| = 1 / (n : ℝ)) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧ PK al := ⟨harmonicna.1, harm, altK⟩

/-- Odgovor.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n2-odgovor
besedilo: »Odgovor: preureditev ima vsoto $\frac32 \ln 2$, za polovico več od prvotne vrste.« -/
theorem n2_odgovor : V0 (fun j => al (pr j)) (3 / 2 * log 2) ∧ V1 al (log 2) ∧ 3 / 2 * log 2 = log 2 + 1 / 2 * log 2 := ⟨T_lim.2.2, alth, by ring⟩

/-! ## Naloga 3 -/

/-- Leibnizov izrek.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-izrek
besedilo: »Izrek: če zaporedje $a_n \ge 0$ pada in je $\lim a_n = 0$, vrsta $\sum_{n=1}^{\infty} (-1)^{n+1} a_n$ konvergira; za njeno vsoto $S$ in delne vsote $S_n$ velja $|S - S_n| \le a_{n+1}$.« -/
theorem n3_izrek {a : ℕ → ℝ} (_hp : ∀ n ≥ 1, 0 ≤ a n) (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) :
    ∃ S, V1 (fun n => (-1) ^ (n + 1) * a n) S ∧ ∀ n : ℕ, |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * a (k + 1)| ≤ a (n + 1) := lb h h0

example := n3_izrek (a := fun n : ℕ => 1 / (n : ℝ)) (fun n _ => by positivity) pad lim1n

/-- Delna vsota Sₙ = a₁ − a₂ + … za Leibnizov dokaz. -/
noncomputable def D (a : ℕ → ℝ) (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) * a (k + 1)

/-- pomozno -/
theorem D_kor (a : ℕ → ℝ) (n : ℕ) : D a (2 * n + 1) = D a (2 * n) + a (2 * n + 1) ∧ D a (2 * n + 2) = D a (2 * n + 1) - a (2 * n + 2) := by
  unfold D
  rw [Finset.sum_range_succ _ (2 * n + 1), Finset.sum_range_succ _ (2 * n)]
  have p : (-1 : ℝ) ^ (2 * n + 1 + 1) = 1 := by rw [show 2 * n + 1 + 1 = 2 * (n + 1) by ring, pow_mul]; norm_num
  have q : (-1 : ℝ) ^ (2 * n + 1 + 1 + 1) = -1 := by rw [pow_succ, p]; norm_num
  exact ⟨by rw [p]; ring, by rw [p, q]; ring⟩

/-- pomozno -/
theorem leD {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : (∀ n ≥ 1, 0 ≤ a n) ∧ Monotone (fun n => D a (2 * n)) ∧
    Antitone (fun n => D a (2 * n + 1)) ∧ (∀ n, D a (2 * n) ≤ D a (2 * n) + a (2 * n + 1) ∧ D a (2 * n) + a (2 * n + 1) = D a (2 * n + 1) ∧ D a (2 * n + 1) ≤ D a 1) ∧
    ∃ S, Tendsto (fun n => D a (2 * n)) atTop (𝓝 S) ∧ Tendsto (fun n => D a (2 * n + 1)) atTop (𝓝 S) ∧ Tendsto (D a) atTop (𝓝 S) ∧
      (∀ n, D a (2 * n) ≤ S ∧ S ≤ D a (2 * n + 1)) ∧ ∀ n, |S - D a n| ≤ |D a (n + 1) - D a n| ∧ |D a (n + 1) - D a n| = a (n + 1) := by
  have nn : ∀ n ≥ 1, 0 ≤ a n := fun n hn => le_of_tendsto h0 (eventually_atTop.2 ⟨n, fun m hm => by
    induction m, hm using Nat.le_induction with
    | base => exact le_rfl
    | succ m k ih => exact (h m (by omega)).trans ih⟩)
  have an : Antitone fun n => D a (2 * n + 1) := antitone_nat_of_succ_le fun n => by
    have x := (D_kor a (n + 1)).1
    rw [show 2 * (n + 1) = 2 * n + 2 by ring, (D_kor a n).2] at x
    rw [show 2 * (n + 1) + 1 = 2 * n + 2 + 1 by ring, x]
    linarith [h (2 * n + 2) (by omega)]
  obtain ⟨S, h1, h2, h3⟩ := leib h h0
  have t : Tendsto (D a) atTop (𝓝 S) := h1
  refine ⟨nn, monotone_nat_of_le_succ fun n => ?_, an, fun n => ⟨by linarith [nn (2 * n + 1) (by omega)], (D_kor a n).1.symm, an (Nat.zero_le n)⟩,
    S, t.comp (mulT two_pos), t.comp ((tendsto_add_atTop_nat 1).comp (mulT two_pos)), t, h2, fun n => ?_⟩
  · rw [show 2 * (n + 1) = 2 * n + 2 by ring, (D_kor a n).2, (D_kor a n).1]; linarith [h (2 * n + 1) (by omega)]
  · have e : |D a (n + 1) - D a n| = a (n + 1) := by
      unfold D; rw [Finset.sum_range_succ, add_sub_cancel_left, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (nn _ (by omega))]
    exact ⟨by rw [e]; exact h3 n, e⟩

/-- Sode naraščajo.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-sode
besedilo: »Sode delne vsote naraščajo: $S_{2n+2} - S_{2n} = a_{2n+1} - a_{2n+2} \ge 0$, ker $a_n$ pada.« -/
theorem n3_sode {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (n : ℕ) : D a (2 * n + 2) - D a (2 * n) = a (2 * n + 1) - a (2 * n + 2) ∧
    a (2 * n + 1) - a (2 * n + 2) ≥ 0 := ⟨by rw [(D_kor a n).2, (D_kor a n).1]; ring, by linarith [h (2 * n + 1) (by omega)]⟩

example := n3_sode (a := fun n : ℕ => 1 / (n : ℝ)) pad 1

/-- Lihe padajo.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-lihe
besedilo: »Lihe delne vsote padajo: $S_{2n+1} - S_{2n-1} = -a_{2n} + a_{2n+1} \le 0$.« -/
theorem n3_lihe {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (n : ℕ) (hn : 1 ≤ n) : D a (2 * n + 1) - D a (2 * n - 1) = -a (2 * n) + a (2 * n + 1) ∧
    -a (2 * n) + a (2 * n + 1) ≤ 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  refine ⟨?_, by linarith [h (2 * (m + 1)) (by omega)]⟩
  rw [(D_kor a (m + 1)).1, show 2 * (m + 1) - 1 = 2 * m + 1 by omega, show 2 * (m + 1) = 2 * m + 2 by ring, (D_kor a m).2]; ring

example := n3_lihe (a := fun n : ℕ => 1 / (n : ℝ)) pad 1 le_rfl

/-- Omejenost in limita sodih.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-limita
besedilo: »Velja $S_{2n} \le S_{2n} + a_{2n+1} = S_{2n+1} \le S_1$. Zaporedje $S_{2n}$ je naraščajoče in navzgor omejeno, zato ima limito $S$.« -/
theorem n3_limita {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) :
    (∀ n, D a (2 * n) ≤ D a (2 * n) + a (2 * n + 1) ∧ D a (2 * n) + a (2 * n + 1) = D a (2 * n + 1) ∧ D a (2 * n + 1) ≤ D a 1) ∧
    Monotone (fun n => D a (2 * n)) ∧ (∀ n, D a (2 * n) ≤ D a 1) ∧ ∃ S, Tendsto (fun n => D a (2 * n)) atTop (𝓝 S) := by
  obtain ⟨-, m, -, k, S, s, -⟩ := leD h h0
  exact ⟨k, m, fun n => by obtain ⟨x, y, z⟩ := k n; linarith, S, s⟩

example := n3_limita pad lim1n

/-- Lihe imajo isto limito.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-ista
besedilo: »Ker je $S_{2n+1} = S_{2n} + a_{2n+1}$ in $a_{2n+1} \to 0$, gre tudi $S_{2n+1} \to S$. Sode in lihe delne vsote imajo isto limito, torej $S_n \to S$.« -/
theorem n3_ista {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : (∀ n, D a (2 * n + 1) = D a (2 * n) + a (2 * n + 1)) ∧
    Tendsto (fun n => a (2 * n + 1)) atTop (𝓝 0) ∧ ∃ S, Tendsto (fun n => D a (2 * n)) atTop (𝓝 S) ∧ Tendsto (fun n => D a (2 * n + 1)) atTop (𝓝 S) ∧
      Tendsto (D a) atTop (𝓝 S) := by
  obtain ⟨-, -, -, -, S, s, l, t, -⟩ := leD h h0
  exact ⟨fun n => (D_kor a n).1, h0.comp ((tendsto_add_atTop_nat 1).comp (mulT two_pos)), S, s, l, t⟩

example := n3_ista pad lim1n

/-- Ocena napake.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-ocena
besedilo: »Ocena napake: $S_{2n} \le S \le S_{2n+1}$ za vsak $n$, zato $S$ leži med poljubnima zaporednima delnima vsotama $S_n$ in $S_{n+1}$. Od tod $|S - S_n| \le |S_{n+1} - S_n| = a_{n+1}$.« -/
theorem n3_ocena {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) : ∃ S, Tendsto (D a) atTop (𝓝 S) ∧
    (∀ n, D a (2 * n) ≤ S ∧ S ≤ D a (2 * n + 1)) ∧ (∀ n, S ∈ Set.uIcc (D a n) (D a (n + 1))) ∧
    ∀ n, |S - D a n| ≤ |D a (n + 1) - D a n| ∧ |D a (n + 1) - D a n| = a (n + 1) := by
  obtain ⟨-, m, -, -, S, -, -, t, p, o⟩ := leD h h0
  refine ⟨S, t, p, fun n => ?_, o⟩
  rw [Set.mem_uIcc]
  rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
  · exact Or.inl (p k)
  · exact Or.inr ⟨by have := (p (k + 1)).1; rwa [show 2 * (k + 1) = 2 * k + 1 + 1 by ring] at this, (p k).2⟩

example := n3_ocena pad lim1n

/-- Protiprimer: a_{2k−1} = 1/k, a_{2k} = 1/k². -/
noncomputable def e (n : ℕ) : ℝ := if Even n then 1 / (((n + 1) / 2 : ℕ) : ℝ) ^ 2 else 1 / (((n + 1) / 2 : ℕ) : ℝ)

/-- pomozno -/
theorem e_v (k : ℕ) : e (2 * k + 1) = 1 / ((k : ℝ) + 1) ∧ e (2 * k + 2) = 1 / ((k : ℝ) + 1) ^ 2 := by
  unfold e
  rw [ite_eq_right (by rw [Nat.not_even_iff_odd]; exact ⟨k, rfl⟩), ite_eq_left ⟨k + 1, by ring⟩, show (2 * k + 1 + 1) / 2 = k + 1 by omega,
    show (2 * k + 2 + 1) / 2 = k + 1 by omega]
  push_cast; exact ⟨rfl, rfl⟩

/-- pomozno -/
theorem e_p (n : ℕ) (hn : 1 ≤ n) : 0 < e n ∧ e n ≤ 2 * (1 / (n : ℝ)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  obtain ⟨k, rfl | rfl⟩ : ∃ k, n = 2 * k + 1 ∨ n = 2 * k + 2 := ⟨(n - 1) / 2, by omega⟩
  · rw [(e_v k).1]; refine ⟨by positivity, ?_⟩
    push_cast; rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]; linarith
  · rw [(e_v k).2]; refine ⟨by positivity, ?_⟩
    push_cast; rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]; nlinarith [(k.cast_nonneg : (0 : ℝ) ≤ k)]

/-- pomozno -/
theorem e_0 : Tendsto e atTop (𝓝 0) := by
  have := lim1n.const_mul 2
  rw [mul_zero] at this
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds this ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn using (e_p n hn).1.le
  · filter_upwards [eventually_ge_atTop 1] with n hn using (e_p n hn).2

/-- pomozno -/
theorem e_D (k : ℕ) : D e (2 * k) = ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) - ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) ^ 2 := by
  induction k with
  | zero => simp [D]
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 2 by ring, (D_kor e k).2, (D_kor e k).1, ih, (e_v k).1, (e_v k).2, Finset.sum_range_succ, Finset.sum_range_succ]; ring

/-- pomozno -/
theorem e_inf : Tendsto (fun k => D e (2 * k)) atTop atTop ∧ ¬ K1 fun n => (-1) ^ (n + 1) * e n := by
  obtain ⟨S, hS⟩ := pser2
  have s : Tendsto (fun k => -∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) ^ 2) atTop (𝓝 (-S)) := (Tendsto.neg hS).congr fun n => by push_cast; rfl
  have t : Tendsto (fun k => D e (2 * k)) atTop atTop :=
    (Real.tendsto_sum_range_one_div_nat_succ_atTop.atTop_add s).congr fun k => by rw [e_D]; ring
  exact ⟨t, fun ⟨L, h⟩ => not_tendsto_nhds_of_tendsto_atTop t L ((show Tendsto (D e) atTop (𝓝 L) from h).comp (mulT two_pos))⟩

/-- Protiprimer.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-protiprimer
besedilo: »naj bo $a_{2k-1} = \frac1k$ in $a_{2k} = \frac{1}{k^2}$, torej vrsta $1 - 1 + \frac12 - \frac14 + \frac13 - \frac19 + \cdots$. Členi so pozitivni in gredo proti $0$, zaporedje pa ne pada (na primer $a_4 = \frac14 < a_5 = \frac13$).« -/
theorem n3_protiprimer : (∀ k : ℕ, 1 ≤ k → e (2 * k - 1) = 1 / k ∧ e (2 * k) = 1 / (k : ℝ) ^ 2) ∧ D e 6 = 1 - 1 + 1 / 2 - 1 / 4 + 1 / 3 - 1 / 9 ∧
    (∀ n ≥ 1, 0 < e n) ∧ Tendsto e atTop (𝓝 0) ∧ e 4 = 1 / 4 ∧ (1 : ℝ) / 4 < 1 / 3 ∧ e 5 = 1 / 3 ∧ ¬ ∀ n ≥ 1, e (n + 1) ≤ e n := by
  have e4 : e 4 = 1 / 4 := by have := (e_v 1).2; norm_num at this ⊢; exact this
  have e5 : e 5 = 1 / 3 := by have := (e_v 2).1; norm_num at this ⊢; exact this
  refine ⟨fun k hk => ?_, ?_, fun n hn => (e_p n hn).1, e_0, e4, by norm_num, e5, fun h => ?_⟩
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hk
    rw [show 2 * (m + 1) - 1 = 2 * m + 1 by omega, show 2 * (m + 1) = 2 * m + 2 by ring, (e_v m).1, (e_v m).2]; push_cast; exact ⟨rfl, rfl⟩
  · rw [show 6 = 2 * 3 by norm_num, e_D]; norm_num [Finset.sum_range_succ]
  · have := h 4 (by norm_num); rw [e4, e5] at this; norm_num at this

example := n3_protiprimer.1 1 le_rfl
example := n3_protiprimer.2.2.1 1 le_rfl

/-- S₂ₖ → ∞.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-divergenca
besedilo: »Njena $2k$-ta delna vsota je $S_{2k} = \sum_{j=1}^{k} \frac1j - \sum_{j=1}^{k} \frac1{j^2}$. Prva vsota raste čez vse meje (harmonična vrsta), druga je omejena, ker $\sum \frac1{j^2}$ konvergira. Zato $S_{2k} \to +\infty$ in vrsta divergira.« -/
theorem n3_divergenca : (∀ k, D e (2 * k) = ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) - ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) ^ 2) ∧
    Tendsto (fun k => ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1)) atTop atTop ∧ (∃ M : ℝ, ∀ k, ∑ j ∈ Finset.range k, 1 / ((j : ℝ) + 1) ^ 2 ≤ M) ∧
    (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ Tendsto (fun k => D e (2 * k)) atTop atTop ∧ ¬ K1 fun n => (-1) ^ (n + 1) * e n := by
  refine ⟨e_D, Real.tendsto_sum_range_one_div_nat_succ_atTop, ?_, pser2, e_inf⟩
  have s : Summable fun j : ℕ => 1 / ((j : ℝ) + 1) ^ 2 := by
    have := (summable_nat_add_iff 1).2 ((k1_sum fun n => by positivity).1 pser2); push_cast at this; exact this
  exact ⟨_, fun k => s.sum_le_tsum _ fun j _ => by positivity⟩

/-- Pogoja aₙ > 0 in aₙ → 0 ne zadoščata.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#n3-sklep
besedilo: »sama pogoja $a_n > 0$ in $a_n \to 0$ ne zadoščata« -/
theorem n3_sklep : ∃ a : ℕ → ℝ, (∀ n ≥ 1, 0 < a n) ∧ Tendsto a atTop (𝓝 0) ∧ ¬ K1 fun n => (-1) ^ (n + 1) * a n :=
  ⟨e, fun n hn => (e_p n hn).1, e_0, e_inf.2⟩

/-! ## Bolj natančno -/

/-- Cauchyjev pogoj.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#bolj-cauchy
besedilo: »Naj bo $\varepsilon > 0$. Ker $\sum|a_n|$ konvergira, po Cauchyjevem pogoju obstaja $N$, da je $\sum_{k=n+1}^{m} |a_k| < \varepsilon$ za $m > n \ge N$. Po trikotniški neenakosti je $\left|\sum_{k=n+1}^{m} a_k\right| < \varepsilon$, torej $\sum a_n$ izpolni Cauchyjev pogoj.« -/
theorem bolj_cauchy {a : ℕ → ℝ} (h : AK a) : (∀ ε > 0, ∃ N, ∀ m n, m > n → n ≥ N → ∑ k ∈ Finset.Ioc n m, |a k| < ε ∧ |∑ k ∈ Finset.Ioc n m, a k| < ε) ∧ K1 a :=
  ⟨cau h, absk h⟩

example := bolj_cauchy ak2

/-- Dokaz Leibnizovega kriterija.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#bolj-leibniz
besedilo: »Naj $a_n$ pada proti $0$. Potem je $S_{2n+2} - S_{2n} = a_{2n+1} - a_{2n+2} \ge 0$, sode delne vsote naraščajo; podobno lihe padajo. Velja $S_{2n} \le S_{2n+1} \le S_1$, zato sode vsote naraščajo in so omejene, torej imajo limito $S$. Ker je $S_{2n+1} - S_{2n} = a_{2n+1} \to 0$, imajo lihe isto limito. $S$ leži med $S_n$ in $S_{n+1}$, od koder $|S - S_n| \le a_{n+1}$.« -/
theorem bolj_leibniz {a : ℕ → ℝ} (h : ∀ n ≥ 1, a (n + 1) ≤ a n) (h0 : Tendsto a atTop (𝓝 0)) :
    (∀ n, D a (2 * n + 2) - D a (2 * n) = a (2 * n + 1) - a (2 * n + 2) ∧ a (2 * n + 1) - a (2 * n + 2) ≥ 0) ∧ Monotone (fun n => D a (2 * n)) ∧
    Antitone (fun n => D a (2 * n + 1)) ∧ (∀ n, D a (2 * n) ≤ D a (2 * n + 1) ∧ D a (2 * n + 1) ≤ D a 1) ∧
    (∀ n, D a (2 * n + 1) - D a (2 * n) = a (2 * n + 1)) ∧ Tendsto (fun n => a (2 * n + 1)) atTop (𝓝 0) ∧
    ∃ S, Tendsto (fun n => D a (2 * n)) atTop (𝓝 S) ∧ Tendsto (fun n => D a (2 * n + 1)) atTop (𝓝 S) ∧ (∀ n, S ∈ Set.uIcc (D a n) (D a (n + 1))) ∧
      ∀ n, |S - D a n| ≤ a (n + 1) := by
  obtain ⟨-, m, an, k, S, s, l, t, -, o⟩ := leD h h0
  obtain ⟨S', t', -, u, -⟩ := n3_ocena h h0
  obtain rfl := tendsto_nhds_unique t t'
  exact ⟨n3_sode h, m, an, fun n => ⟨by rw [← (k n).2.1]; exact (k n).1, (k n).2.2⟩, fun n => by rw [(D_kor a n).1]; ring, (n3_ista h h0).2.1,
    S, s, l, u, fun n => (o n).1.trans (o n).2.le⟩

example := bolj_leibniz pad lim1n

/-- Dokaz kvocientnega kriterija.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#bolj-kvocientni
besedilo: »Če je $\frac{a_{n+1}}{a_n} \to q < 1$, izberi $r$ s $q < r < 1$. Za $n \ge N$ je $a_{n+1} \le r\,a_n$, torej $a_n \le a_N r^{n-N}$; primerjava z geometrijsko vrsto da konvergenco.« -/
theorem bolj_kvocientni {a : ℕ → ℝ} {q : ℝ} (h0 : ∀ n ≥ 1, 0 < a n) (h : Tendsto (fun n => a (n + 1) / a n) atTop (𝓝 q)) (hq : q < 1) :
    (∃ r, q < r ∧ r < 1) ∧ (∀ r, q < r → r < 1 → ∃ N, (∀ n ≥ N, a (n + 1) ≤ r * a n) ∧ ∀ n ≥ N, a n ≤ a N * r ^ (n - N)) ∧ K1 a := by
  have q0 : 0 ≤ q := ge_of_tendsto h (eventually_atTop.2 ⟨1, fun n hn => (div_pos (h0 _ (by omega)) (h0 n hn)).le⟩)
  refine ⟨exists_between hq, fun r h1 _ => ?_, (kv h0 h).1 hq⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 ((eventually_ge_atTop 1).and (h.eventually_lt_const h1))
  have s : ∀ n ≥ N, a (n + 1) ≤ r * a n := fun n hn => by
    have := (div_lt_iff₀ (h0 n (hN n hn).1)).1 (hN n hn).2; exact this.le
  refine ⟨N, s, fun n hn => ?_⟩
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n k ih =>
    rw [show n + 1 - N = n - N + 1 by omega, pow_succ]
    have := mul_le_mul_of_nonneg_left ih (q0.trans h1.le)
    linarith [s n k]

example := (bolj_kvocientni (h0 := (pot2 (1 / 2) (by norm_num)).1) (h := (pot2 (1 / 2) (by norm_num)).2) (hq := by norm_num)).2.1 (3 / 4) (by norm_num) (by norm_num)

/-- Dirichletov izrek.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#bolj-dirichlet
besedilo: »Če $\sum a_n$ konvergira absolutno, ima vsaka preureditev isto vsoto.« -/
theorem bolj_dirichlet {a : ℕ → ℝ} (h : AK a) : ∃ S, V1 a S ∧ ∀ σ : ℕ ≃ ℕ, V0 (fun j => a (σ j + 1)) S := by
  obtain ⟨S, hS⟩ := absk h
  exact ⟨S, hS, dir h hS⟩

example := bolj_dirichlet ak2

/-! ## Preveri se -/

/-- pomozno -/
theorem abz (n : ℕ) (x : ℝ) (h : 0 ≤ x) : |(-1) ^ n / x| = 1 / x := by rw [abs_div, abs_pow, abs_neg, abs_one, one_pow, abs_of_nonneg h]

/-- pomozno -/
theorem kgeo : AK fun n => (-1) ^ n / (2 : ℝ) ^ n := by
  unfold AK
  rw [show (fun n : ℕ => |(-1) ^ n / (2 : ℝ) ^ n|) = fun n : ℕ => (1 / 2 : ℝ) ^ n from funext fun n => by rw [abz _ _ (by positivity), div_pow, one_pow]]
  exact (kv (pot2 (1 / 2) (by norm_num)).1 (pot2 (1 / 2) (by norm_num)).2).1 (by norm_num)

/-- pomozno -/
theorem kfak : Tendsto (fun n : ℕ => (1 / ((n + 1).factorial : ℝ)) / (1 / (n.factorial : ℝ))) atTop (𝓝 0) ∧ AK fun n => (-1) ^ n / (n.factorial : ℝ) := by
  have t : Tendsto (fun n : ℕ => (1 / ((n + 1).factorial : ℝ)) / (1 / (n.factorial : ℝ))) atTop (𝓝 0) := by
    refine tendsto_one_div_add_atTop_nhds_zero_nat.congr fun n => ?_
    rw [Nat.factorial_succ]; push_cast
    have : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    field_simp
  refine ⟨t, ?_⟩
  unfold AK
  rw [show (fun n : ℕ => |(-1) ^ n / (n.factorial : ℝ)|) = fun n : ℕ => 1 / (n.factorial : ℝ) from funext fun n => abz _ _ (by positivity)]
  exact (kv (fun n _ => by positivity) t).1 one_pos

/-- pomozno -/
theorem kkv : AK fun n => (-1) ^ n / (n : ℝ) ^ 2 := by
  unfold AK
  rw [show (fun n : ℕ => |(-1) ^ n / (n : ℝ) ^ 2|) = fun n : ℕ => 1 / (n : ℝ) ^ 2 from funext fun n => abz _ _ (by positivity)]
  exact pser2

/-- pomozno -/
theorem kalt : PK fun n => (-1) ^ n / (n : ℝ) := by
  have e : (fun n : ℕ => (-1) ^ n / (n : ℝ)) = c (-1) := funext fun n => ((cm1.1 n).2).symm
  rw [e]; exact ⟨cm1.2.1, cm1.2.2.2⟩

/-- ∑ (−1)ⁿ/n².
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-kvadrat
besedilo: »$\sum \frac{1}{n^2}$ konvergira ($p = 2 > 1$), zato ta vrsta konvergira absolutno, kot še dve izmed ostalih.« -/
theorem kviz_kvadrat : (K1 fun n => 1 / (n : ℝ) ^ 2) ∧ AK (fun n => (-1) ^ n / (n : ℝ) ^ 2) ∧ AK (fun n => (-1) ^ n / (2 : ℝ) ^ n) ∧
    AK fun n => (-1) ^ n / (n.factorial : ℝ) := ⟨pser2, kkv, kgeo, kfak.2⟩

/-- ∑ (−1)ⁿ/2ⁿ.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-geo
besedilo: »Geometrijska vrsta s $|q| = \frac12$ konvergira absolutno.« -/
theorem kviz_geo : (∀ n : ℕ, (-1) ^ n / (2 : ℝ) ^ n = (-(1 / 2)) ^ n) ∧ |(-(1 / 2) : ℝ)| = 1 / 2 ∧ AK fun n => (-1) ^ n / (2 : ℝ) ^ n :=
  ⟨fun n => by rw [← div_pow]; norm_num, by norm_num [abs_of_pos], kgeo⟩

/-- ∑ (−1)ⁿ/n!.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-fakulteta
besedilo: »Kvocientni kriterij da $q = 0$, zato vrsta konvergira absolutno.« -/
theorem kviz_fakulteta : Tendsto (fun n : ℕ => (1 / ((n + 1).factorial : ℝ)) / (1 / (n.factorial : ℝ))) atTop (𝓝 0) ∧ AK fun n => (-1) ^ n / (n.factorial : ℝ) := kfak

/-- Edina pogojno konvergentna.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-vsiljivec
besedilo: »Edina konvergira le pogojno: $\sum \frac1n$ divergira, Leibniz pa zagotovi konvergenco.« -/
theorem kviz_vsiljivec : PK (fun n => (-1) ^ n / (n : ℝ)) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧ AK (fun n => (-1) ^ n / (n : ℝ) ^ 2) ∧
    AK (fun n => (-1) ^ n / (2 : ℝ) ^ n) ∧ AK fun n => (-1) ^ n / (n.factorial : ℝ) := ⟨kalt, harm, kkv, kgeo, kfak.2⟩

/-- pomozno -/
theorem kn (n : ℕ) : ((1 : ℝ) / (n + 1) ^ 2 ≤ 0.01 ↔ n + 1 ≥ 10) ∧ (n + 1 ≥ 10 ↔ n ≥ 9) := by
  refine ⟨?_, by omega⟩
  rw [div_le_iff₀ (by positivity)]
  constructor
  · intro h; by_contra k
    have : (n : ℝ) + 1 ≤ 9 := by exact_mod_cast (show n + 1 ≤ 9 by omega)
    nlinarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]
  · intro h
    have : (10 : ℝ) ≤ n + 1 := by exact_mod_cast h
    nlinarith

/-- Pri členih 1/n bi bilo 99; 1/n² pada hitreje.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-n-99
besedilo: »Tako bi bilo pri členih $\frac1n$. Tu so členi $\frac{1}{n^2}$, ki padajo hitreje.« -/
theorem kviz_n_99 : IsLeast {n : ℕ | (1 : ℝ) / (n + 1) ≤ 0.01} 99 ∧ IsLeast {n : ℕ | (1 : ℝ) / (n + 1) ^ 2 ≤ 0.01} 9 ∧
    ∀ n : ℕ, 2 ≤ n → 1 / (n : ℝ) ^ 2 < 1 / n := by
  refine ⟨⟨by norm_num, fun n h => ?_⟩, ⟨by norm_num, fun n h => (kn n).2.1 ((kn n).1.1 h)⟩, fun n h => ?_⟩
  · have h : (1 : ℝ) / (n + 1) ≤ 0.01 := h
    rw [div_le_iff₀ (by positivity)] at h
    have : (99 : ℝ) ≤ n := by linarith
    exact_mod_cast this
  · have : (2 : ℝ) ≤ n := by exact_mod_cast h
    exact one_div_lt_one_div_of_lt (by linarith) (by nlinarith)

example := kviz_n_99.2.2 2 le_rfl

/-- n ≥ 9.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-n
besedilo: »Leibniz: $|S - S_n| \le \frac{1}{(n+1)^2} \le 0{,}01$, torej $n + 1 \ge 10$ in $n \ge 9$.« -/
theorem kviz_n : (∀ S, V1 (fun n => (-1) ^ (n + 1) / (n : ℝ) ^ 2) S → ∀ n : ℕ,
      |S - ∑ k ∈ Finset.range n, (-1 : ℝ) ^ (k + 1 + 1) / ((k + 1 : ℕ) : ℝ) ^ 2| ≤ 1 / ((n + 1 : ℕ) : ℝ) ^ 2) ∧
    ∀ n : ℕ, ((1 : ℝ) / (n + 1) ^ 2 ≤ 0.01 ↔ n + 1 ≥ 10) ∧ (n + 1 ≥ 10 ↔ n ≥ 9) := ⟨fun _ => S_oc, kn⟩

example := kviz_n.1 _ sq_ln 9

/-- Konvergentni pozitivni del da absolutno konvergenco.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-pozitivni
besedilo: »Če bi pozitivni del konvergiral, bi konvergiral tudi negativni in s tem $\sum|a_n|$; to bi bila absolutna konvergenca.« -/
theorem kviz_pozitivni {a : ℕ → ℝ} (h : K1 a) (hp : K1 fun n => max (a n) 0) : (K1 fun n => max (-a n) 0) ∧ K1 fun n => |a n| := poz h hp

example := kviz_pozitivni (absolutna.1 _ ak2) ((primerjalni fun _ _ => ⟨le_max_right _ _, max_le (le_abs_self _) (abs_nonneg _)⟩).1 ak2)

/-- pomozno -/
theorem nesk {f : ℕ → ℝ} (h0 : ∀ n, 0 ≤ f n) (h : ¬ K1 f) : Tendsto (fun n => ∑ k ∈ Finset.range n, f (k + 1)) atTop atTop := by
  have m : Monotone fun n => ∑ k ∈ Finset.range n, f (k + 1) := fun a b k =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono k) fun i _ _ => h0 _
  rcases tendsto_atTop_of_monotone m with t | t
  · exact t
  · exact absurd t h

/-- pomozno -/
theorem neskp {a : ℕ → ℝ} (h : PK a) : Tendsto (fun n => ∑ k ∈ Finset.range n, max (a (k + 1)) 0) atTop atTop ∧
    Tendsto (fun n => ∑ k ∈ Finset.range n, max (-a (k + 1)) 0) atTop atTop := by
  refine ⟨nesk (f := fun n => max (a n) 0) (fun n => le_max_right _ _) fun k => h.2 (poz h.1 k).2,
    nesk (f := fun n => max (-a n) 0) (fun n => le_max_right _ _) fun k => h.2 ?_⟩
  obtain ⟨S, hS⟩ := h.1
  have := (poz (a := fun n => -a n) ⟨-S, (Tendsto.neg hS).congr fun n => by rw [← Finset.sum_neg_distrib]⟩ k).2
  unfold AK at this
  simpa only [abs_neg] using this

/-- Oba dela sta neskončna.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-polovica
besedilo: »pozitivni in negativni del sta oba neskončna.« -/
theorem kviz_polovica {a : ℕ → ℝ} (h : PK a) : Tendsto (fun n => ∑ k ∈ Finset.range n, max (a (k + 1)) 0) atTop atTop ∧
    Tendsto (fun n => ∑ k ∈ Finset.range n, max (-a (k + 1)) 0) atTop atTop := neskp h

example := kviz_polovica altK

/-- Vsoti pozitivnih in negativnih členov sta neskončni.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-neskoncni
besedilo: »Pri pogojni konvergenci sta vsoti pozitivnih in negativnih členov obe neskončni« -/
theorem kviz_neskoncni {a : ℕ → ℝ} (h : PK a) : Tendsto (fun n => ∑ k ∈ Finset.range n, max (a (k + 1)) 0) atTop atTop ∧
    Tendsto (fun n => ∑ k ∈ Finset.range n, max (-a (k + 1)) 0) atTop atTop := neskp h

example := kviz_neskoncni altK

/-- Kvocient harmonične vrste.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-kvocient
besedilo: »Kvocient je pravilno izračunan: $\frac{1/(n+1)}{1/n} = \frac{n}{n+1}$.« -/
theorem kviz_kvocient (n : ℕ) (h : 1 ≤ n) : (1 / ((n : ℝ) + 1)) / (1 / (n : ℝ)) = n / (n + 1) := by have := (hkv n h).1; push_cast at this; exact this

example := kviz_kvocient 1 le_rfl

/-- n/(n+1) < 1.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-manj
besedilo: »Neenakost $\frac{n}{n+1} < 1$ res velja za vsak $n$.« -/
theorem kviz_manj (n : ℕ) : (n : ℝ) / (n + 1) < 1 := by rw [div_lt_one (by positivity)]; linarith

/-- q = 1, harmonična vrsta divergira.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-limita
besedilo: »tu je $q = \lim \frac{n}{n+1} = 1$, kriterij ne odloči, harmonična vrsta pa divergira.« -/
theorem kviz_limita : Tendsto (fun n : ℕ => (n : ℝ) / (n + 1)) atTop (𝓝 1) ∧ (¬ K1 fun n => 1 / (n : ℝ)) ∧ K1 fun n => 1 / (n : ℝ) ^ 2 := ⟨hl, harm, pser2⟩

/-- pomozno -/
theorem deset : V1 (fun n => 10 / (2 : ℝ) ^ n) 10 := by
  refine v1 ?_
  have := (hasSum_geometric_of_abs_lt_one (r := (1 / 2 : ℝ)) (by norm_num [abs_of_pos])).mul_left 5
  norm_num at this
  refine this.congr_fun fun n => ?_
  rw [pow_succ, div_pow, one_pow]; field_simp; norm_num

/-- ∑ 10/2ⁿ = 10.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-igra-vedno
besedilo: »Tu je $\sum \frac{10}{2^n} = 10$ končna.« -/
theorem kviz_igra_vedno : V1 (fun n => 10 / (2 : ℝ) ^ n) 10 := deset

/-- Vsaka izbira predznakov: absolutna konvergenca, vsaka preureditev ima isto vsoto.
trditev: UNI-UPFAMNIT-ANA1/absolutna-in-pogojna-konvergenca#kviz-igra
besedilo: »$\sum |a_n| = \sum \frac{10}{2^n} = 10$ konvergira, zato ima vsaka preureditev isto vsoto (Dirichlet).« -/
theorem kviz_igra {a : ℕ → ℝ} (h : ∀ n ≥ 1, |a n| = 10 / (2 : ℝ) ^ n) : V1 (fun n => |a n|) 10 ∧ AK a ∧ ∃ S, V1 a S ∧ ∀ σ : ℕ ≃ ℕ, V0 (fun j => a (σ j + 1)) S := by
  have k : V1 (fun n => |a n|) 10 := deset.congr fun m => Finset.sum_congr rfl fun j _ => (h _ (by omega)).symm
  exact ⟨k, ⟨10, k⟩, bolj_dirichlet ⟨10, k⟩⟩

example := kviz_igra (a := fun n => (-1) ^ n * (10 / (2 : ℝ) ^ n)) fun n _ => by
  rw [abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, abs_of_nonneg (by positivity)]

end Evklid.Lekcije.UNI_UPFAMNIT_ANA1.AbsolutnaInPogojnaKonvergenca
