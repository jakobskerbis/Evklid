/-
vir: content/lessons/UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb.md
sha256: 76c1d72b959beea2abb6960b61fc6a2ea1132470810f0798a9680610f251696e
Model: `bis f a b n` je par (aₙ, bₙ) po n korakih bisekcije, `sre f a b n` njegova sredina cₙ. Če je f(c) = 0, obdržimo levo polovico (ničla je
njeno krajišče), zato izrek velja tudi, ko ničlo zadenemo natanko. `nw f g x₀ n` je Newtonov približek xₙ za funkcijo f z odvodom g (v Leanu je
deljenje z 0 enako 0; kjer lekcija deli, je pogoj f'(xₙ) ≠ 0 zapisan). f'' je `iteratedDeriv 2 f`, »dvakrat zvezno odvedljiva v okolici r« je
`ContDiffAt ℝ 2 f r`. `Red p x r` je red konvergence iz lekcije. Napake so |xₙ − r|; limita eₙ₊₁/eₙ² je kot v lekciji dokazana pri pogoju xₙ ≠ r za vse n. `F`, `D` sta funkcija škatle in njen odvod, `G` opaž, `H` naloga 1. Prava ničla škatle je 10 − 5√3. Enote so izpuščene.
Ni v Leanu: zgodbe in nastanek škatle iz pločevine, trditev, da za x = cos x ni formule, pravila za ustavitev in izbiro metode, linearna konvergenca
pri splošni večkratni ničli (dokazan je zgled (x − 1)²), da se približki iz x₀ = 6 vrnejo po natanko sedmih korakih (dokazana je konvergenca), »eksponent
napake se podvoji«, učinek napačnega predznaka v predpisu, primerjava 20 korakov bisekcije s 4 Newtonovimi v kvizu, preglednica, izpeljave kot navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_NUMVAR.ResevanjeNelinearnihEnacb

open Real Filter Topology Set
open scoped Nat

/-- Taylorjev koeficient. -/
noncomputable def tc (f : ℝ → ℝ) (a : ℝ) (n : ℕ) : ℝ := iteratedDeriv n f a / n !

/-- Taylorjev polinom stopnje n. -/
noncomputable def T (f : ℝ → ℝ) (a : ℝ) (n : ℕ) (x : ℝ) : ℝ := ∑ k ∈ Finset.range (n + 1), tc f a k * (x - a) ^ k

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

/-- Vrednost funkcije škatle: f(x) = x(30 − 2x)² − 1000. -/
noncomputable def F (x : ℝ) : ℝ := x * (30 - 2 * x) ^ 2 - 1000

/-- Odvod funkcije škatle. -/
noncomputable def D (x : ℝ) : ℝ := (30 - 2 * x) * (30 - 6 * x)

/-- Funkcija opaža. -/
noncomputable def G (x : ℝ) : ℝ := x ^ 3 - 20

/-- Funkcija iz naloge 1. -/
noncomputable def H (x : ℝ) : ℝ := x ^ 3 - 2 * x - 5

/-- Korak bisekcije: [a; c], če f(a)f(c) ≤ 0, sicer [c; b]. -/
noncomputable def kor (f : ℝ → ℝ) (J : ℝ × ℝ) : ℝ × ℝ := if f J.1 * f ((J.1 + J.2) / 2) ≤ 0 then (J.1, (J.1 + J.2) / 2) else ((J.1 + J.2) / 2, J.2)

/-- Interval [aₙ; bₙ] po n korakih bisekcije. -/
noncomputable def bis (f : ℝ → ℝ) (a b : ℝ) : ℕ → ℝ × ℝ
  | 0 => (a, b)
  | n + 1 => kor f (bis f a b n)

/-- Sredina cₙ intervala po n korakih. -/
noncomputable def sre (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : ℝ := ((bis f a b n).1 + (bis f a b n).2) / 2

/-- Newtonov približek xₙ za f z odvodom g. -/
noncomputable def nw (f g : ℝ → ℝ) (x₀ : ℝ) : ℕ → ℝ
  | 0 => x₀
  | n + 1 => nw f g x₀ n - f (nw f g x₀ n) / g (nw f g x₀ n)

/-- Zaporedje x konvergira k r z redom p. -/
def Red (p : ℕ) (x : ℕ → ℝ) (r : ℝ) : Prop := Tendsto x atTop (𝓝 r) ∧ ∃ C > 0, (p = 1 → C < 1) ∧ Tendsto (fun n => |x (n + 1) - r| / |x n - r| ^ p) atTop (𝓝 C)

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem s3 : 1.73205080756887 < √3 ∧ √3 < 1.73205080756888 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem s2 : 1.4142135623730 < √2 ∧ √2 < 1.4142135623731 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem dF (x : ℝ) : HasDerivAt F (D x) x := by
  have := ((hasDerivAt_id x).mul ((((hasDerivAt_id x).const_mul 2).const_sub 30).pow 2)).sub_const 1000
  refine this.congr_deriv ?_
  unfold D; simp only [id]; norm_num; ring

/-- pomozno -/
theorem dG (x : ℝ) : HasDerivAt G (3 * x ^ 2) x := by
  refine ((hasDerivAt_pow 3 x).sub_const 20).congr_deriv ?_
  norm_num

/-- pomozno -/
theorem dH (x : ℝ) : HasDerivAt H (3 * x ^ 2 - 2) x := by
  refine (((hasDerivAt_pow 3 x).sub ((hasDerivAt_id x).const_mul 2)).sub_const 5).congr_deriv ?_
  norm_num

/-- pomozno -/
theorem dsq (c x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2 - c) (2 * x) x := by
  refine ((hasDerivAt_pow 2 x).sub_const c).congr_deriv ?_
  norm_num

/-- pomozno -/
theorem Ff (x : ℝ) : F x = 4 * ((x - (10 - 5 * √3)) * ((x - 10) * (x - (10 + 5 * √3)))) := by
  have h : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  unfold F; linear_combination 100 * (x - 10) * h

/-- pomozno -/
theorem F0 (x : ℝ) : F x = 0 ↔ x = 10 - 5 * √3 ∨ x = 10 ∨ x = 10 + 5 * √3 := by
  rw [Ff]; simp [sub_eq_zero]

/-- Bolzano.
pomozno -/
theorem bol {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) : ∃ r ∈ Ioo a b, f r = 0 := by
  rcases mul_neg_iff.mp h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · obtain ⟨r, hr, h0⟩ := intermediate_value_Ioo' hab.le hf (show (0 : ℝ) ∈ Ioo (f b) (f a) from ⟨h2, h1⟩)
    exact ⟨r, hr, h0⟩
  · obtain ⟨r, hr, h0⟩ := intermediate_value_Ioo hab.le hf (show (0 : ℝ) ∈ Ioo (f a) (f b) from ⟨h1, h2⟩)
    exact ⟨r, hr, h0⟩

/-- pomozno -/
theorem bl (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n := by
  induction n with
  | zero => simp [bis]
  | succ n ih =>
    simp only [bis, kor]
    split_ifs <;> simp only <;> rw [pow_succ, ← div_div, ← ih] <;> ring

/-- pomozno -/
theorem bm {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (n : ℕ) : (bis f a b n).1 ≤ (bis f a b (n + 1)).1 ∧ (bis f a b (n + 1)).2 ≤ (bis f a b n).2 ∧
    (bis f a b n).1 < (bis f a b n).2 := by
  have h : (bis f a b n).1 < (bis f a b n).2 := by
    have := bl f a b n
    have h2 : 0 < (b - a) / 2 ^ n := div_pos (by linarith) (by positivity)
    linarith
  refine ⟨?_, ?_, h⟩ <;> simp only [bis, kor] <;> split_ifs <;> simp only <;> linarith

/-- pomozno -/
theorem bz {f : ℝ → ℝ} {a b : ℝ} (h : f a * f b < 0) (n : ℕ) : f (bis f a b n).1 * f (bis f a b n).2 ≤ 0 := by
  induction n with
  | zero => exact h.le
  | succ n ih =>
    simp only [bis, kor]
    split_ifs with h1
    · exact h1
    · push Not at h1
      by_contra h2
      push Not at h2
      nlinarith [mul_pos h1 h2, mul_nonneg (sq_nonneg (f (((bis f a b n).1 + (bis f a b n).2) / 2))) (neg_nonneg.mpr ih)]

/-- pomozno -/
theorem bzs {f : ℝ → ℝ} {a b : ℝ} (h : f a * f b < 0) (hc : ∀ n, f (sre f a b n) ≠ 0) (n : ℕ) : f (bis f a b n).1 * f (bis f a b n).2 < 0 := by
  induction n with
  | zero => exact h
  | succ n ih =>
    have h0 := hc n
    unfold sre at h0
    have ha : f (bis f a b n).1 ≠ 0 := left_ne_zero_of_mul ih.ne
    simp only [bis, kor]
    split_ifs with h1
    · exact lt_of_le_of_ne h1 (mul_ne_zero ha h0)
    · push Not at h1
      by_contra h2
      push Not at h2
      have := mul_nonneg h1.le h2
      have h3 := sq_pos_of_ne_zero h0
      nlinarith [mul_pos h3 (neg_pos.mpr ih)]

/-- Konvergenca bisekcije.
pomozno -/
theorem bk {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) :
    ∃ r ∈ Icc a b, f r = 0 ∧ (∀ n, (bis f a b n).1 ≤ r ∧ r ≤ (bis f a b n).2) ∧ Tendsto (fun n => (bis f a b n).1) atTop (𝓝 r) ∧
      Tendsto (fun n => (bis f a b n).2) atTop (𝓝 r) ∧ Tendsto (sre f a b) atTop (𝓝 r) ∧ ∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ (n + 1) := by
  have m1 : Monotone fun n => (bis f a b n).1 := monotone_nat_of_le_succ fun n => (bm hab n).1
  have m2 : Antitone fun n => (bis f a b n).2 := antitone_nat_of_succ_le fun n => (bm hab n).2.1
  have le : ∀ m n, (bis f a b m).1 ≤ (bis f a b n).2 := fun m n =>
    (m1 (le_max_left m n)).trans ((bm hab _).2.2.le.trans (m2 (le_max_right m n)))
  have bd : BddAbove (range fun n => (bis f a b n).1) := ⟨b, by rintro _ ⟨n, rfl⟩; exact le n 0⟩
  obtain ⟨r, hr⟩ : ∃ r, r = ⨆ n, (bis f a b n).1 := ⟨_, rfl⟩
  have r1 : ∀ n, (bis f a b n).1 ≤ r := fun n => hr ▸ le_ciSup bd n
  have r2 : ∀ n, r ≤ (bis f a b n).2 := fun n => hr ▸ ciSup_le fun m => le m n
  have l0 : Tendsto (fun n : ℕ => (b - a) / 2 ^ n) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_mul (b - a)
    rw [mul_zero] at this
    exact this.congr fun n => by rw [one_div, inv_pow, div_eq_mul_inv]
  have t1 : Tendsto (fun n => (bis f a b n).1) atTop (𝓝 r) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _) (fun n => ?_) l0)
    rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith [bl f a b n, r1 n, r2 n]
  have t2 : Tendsto (fun n => (bis f a b n).2) atTop (𝓝 r) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _) (fun n => ?_) l0)
    rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith [bl f a b n, r1 n, r2 n]
  have sa : ∀ n, a ≤ (bis f a b n).1 := fun n => m1 (Nat.zero_le n)
  have sb : ∀ n, (bis f a b n).2 ≤ b := fun n => m2 (Nat.zero_le n)
  have hrI : r ∈ Icc a b := ⟨r1 0, r2 0⟩
  have c := hf r hrI
  have f1 : Tendsto (fun n => f (bis f a b n).1) atTop (𝓝 (f r)) :=
    c.tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨t1, Eventually.of_forall fun n => ⟨sa n, (bm hab n).2.2.le.trans (sb n)⟩⟩)
  have f2 : Tendsto (fun n => f (bis f a b n).2) atTop (𝓝 (f r)) :=
    c.tendsto.comp (tendsto_nhdsWithin_iff.mpr ⟨t2, Eventually.of_forall fun n => ⟨(sa n).trans (bm hab n).2.2.le, sb n⟩⟩)
  have z : f r * f r ≤ 0 := le_of_tendsto' (f1.mul f2) (bz h)
  have t3 : Tendsto (sre f a b) atTop (𝓝 r) := by
    have := (t1.add t2).div_const 2
    rwa [add_self_div_two] at this
  refine ⟨r, hrI, by nlinarith [mul_self_nonneg (f r)], fun n => ⟨r1 n, r2 n⟩, t1, t2, t3, fun n => ?_⟩
  have := bl f a b n
  rw [pow_succ, ← div_div, ← this]
  unfold sre; rw [abs_le]; constructor <;> linarith [r1 n, r2 n]

/-- pomozno -/
theorem tay {f : ℝ → ℝ} {r x : ℝ} (h : ∀ t ∈ uIcc x r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) :
    ∃ ξ ∈ uIcc x r, 0 = f x + deriv f x * (r - x) + 1 / 2 * iteratedDeriv 2 f ξ * (r - x) ^ 2 := by
  obtain ⟨ξ, h1, h2⟩ := lagr (f := f) (a := x) (x := r) (n := 1) fun t ht => by
    rw [Nat.cast_one, one_add_one_eq_two]; exact h t ht
  refine ⟨ξ, h1, ?_⟩
  rw [h0] at h2
  unfold T tc at h2
  norm_num [Finset.sum_range_succ, iteratedDeriv_one] at h2
  linear_combination h2

/-- pomozno -/
theorem enk {f : ℝ → ℝ} {r x : ℝ} (h : ∀ t ∈ uIcc x r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) (h1 : deriv f x ≠ 0) :
    ∃ ξ ∈ uIcc x r, x - f x / deriv f x - r = iteratedDeriv 2 f ξ / (2 * deriv f x) * (x - r) ^ 2 := by
  obtain ⟨ξ, a, b⟩ := tay h h0
  refine ⟨ξ, a, ?_⟩
  field_simp
  linear_combination 2 * b

/-- pomozno -/
theorem cdd {f : ℝ → ℝ} {r : ℝ} (h : ContDiffAt ℝ 2 f r) : ContinuousAt (deriv f) r ∧ ContinuousAt (iteratedDeriv 2 f) r := by
  have a : ContDiffAt ℝ 1 (deriv f) r := h.derivWithin (by rw [one_add_one_eq_two])
  have b : ContDiffAt ℝ 0 (deriv (deriv f)) r := a.derivWithin (by rw [zero_add])
  exact ⟨a.continuousAt, by rw [iteratedDeriv_succ, iteratedDeriv_one]; exact b.continuousAt⟩

/-- pomozno -/
theorem lok {f : ℝ → ℝ} {r : ℝ} (h : ContDiffAt ℝ 2 f r) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∃ m > 0, ∃ M ≥ 0, M / (2 * m) * δ < 1 ∧
    ∀ t ∈ Icc (r - δ) (r + δ), ContDiffAt ℝ 2 f t ∧ m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M := by
  obtain ⟨c1, c2⟩ := cdd h
  have p := abs_pos.mpr h1
  have e1 := h.eventually (by simp)
  have e2 := c1.abs.eventually_const_lt (half_lt_self p)
  have e3 := c2.abs.eventually_lt_const (lt_add_one |iteratedDeriv 2 f r|)
  obtain ⟨ε, he, H⟩ := Metric.eventually_nhds_iff.mp (e1.and (e2.and e3))
  obtain ⟨K, hK⟩ : ∃ K, K = (|iteratedDeriv 2 f r| + 1) / (2 * (|deriv f r| / 2)) := ⟨_, rfl⟩
  have k0 : 0 ≤ K := hK ▸ by positivity
  refine ⟨min (ε / 2) (1 / (2 * (K + 1))), by positivity, |deriv f r| / 2, by positivity, |iteratedDeriv 2 f r| + 1, by positivity, ?_, fun t ht => ?_⟩
  · rw [← hK]
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left (min_le_right _ _) k0) ?_
    rw [mul_one_div, div_lt_one (by positivity)]; linarith
  · have : dist t r < ε := by
      rw [Real.dist_eq]
      have := min_le_left (ε / 2) (1 / (2 * (K + 1)))
      refine lt_of_le_of_lt (abs_le.mpr ⟨?_, ?_⟩) (half_lt_self he) <;> linarith [ht.1, ht.2]
    obtain ⟨a, b, c⟩ := H this
    exact ⟨a, b.le, c.le⟩

/-- pomozno -/
theorem kr {f : ℝ → ℝ} {r δ m M : ℝ} (hd : 0 < δ) (hm : 0 < m) (h0 : f r = 0)
    (H : ∀ t ∈ Icc (r - δ) (r + δ), ContDiffAt ℝ 2 f t ∧ m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M) {x : ℝ} (hx : x ∈ Icc (r - δ) (r + δ)) :
    (∃ ξ ∈ uIcc x r, x - f x / deriv f x - r = iteratedDeriv 2 f ξ / (2 * deriv f x) * (x - r) ^ 2) ∧
      |x - f x / deriv f x - r| ≤ M / (2 * m) * |x - r| ^ 2 ∧ |x - f x / deriv f x - r| ≤ M / (2 * m) * δ * |x - r| := by
  have hr : r ∈ Icc (r - δ) (r + δ) := ⟨by linarith, by linarith⟩
  have hs : uIcc x r ⊆ Icc (r - δ) (r + δ) := ordConnected_Icc.uIcc_subset hx hr
  have hne : deriv f x ≠ 0 := abs_pos.mp (hm.trans_le (H x hx).2.1)
  obtain ⟨ξ, h1, h2⟩ := enk (fun t ht => (H t (hs ht)).1) h0 hne
  have hM : 0 ≤ M := (abs_nonneg _).trans (H r hr).2.2
  have q : |x - f x / deriv f x - r| ≤ M / (2 * m) * |x - r| ^ 2 := by
    rw [h2, abs_mul, abs_div, abs_mul, abs_two, abs_pow]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact div_le_div₀ hM (H ξ (hs h1)).2.2 (by positivity) (by linarith [(H x hx).2.1])
  refine ⟨⟨ξ, h1, h2⟩, q, q.trans ?_⟩
  have : |x - r| ≤ δ := abs_le.mpr ⟨by linarith [hx.1], by linarith [hx.2]⟩
  rw [pow_two, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left this (by positivity)) (abs_nonneg _)

/-- pomozno -/
theorem zap {f : ℝ → ℝ} {r δ m M : ℝ} (hd : 0 < δ) (hm : 0 < m) (hK : M / (2 * m) * δ < 1) (h0 : f r = 0)
    (H : ∀ t ∈ Icc (r - δ) (r + δ), ContDiffAt ℝ 2 f t ∧ m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M) {x : ℝ} (hx : x ∈ Icc (r - δ) (r + δ)) (n : ℕ) :
    nw f (deriv f) x n ∈ Icc (r - δ) (r + δ) ∧ |nw f (deriv f) x n - r| ≤ (M / (2 * m) * δ) ^ n * |x - r| := by
  have hr : r ∈ Icc (r - δ) (r + δ) := ⟨by linarith, by linarith⟩
  have hM : 0 ≤ M := (abs_nonneg _).trans (H r hr).2.2
  induction n with
  | zero => exact ⟨hx, by simp [nw]⟩
  | succ n ih =>
    have k := (kr hd hm h0 H ih.1).2.2
    have a : |nw f (deriv f) x n - r| ≤ δ := abs_le.mpr ⟨by linarith [ih.1.1], by linarith [ih.1.2]⟩
    have b : |nw f (deriv f) x (n + 1) - r| ≤ δ := k.trans ((mul_le_of_le_one_left (abs_nonneg _) hK.le).trans a)
    refine ⟨⟨by linarith [(abs_le.mp b).1], by linarith [(abs_le.mp b).2]⟩, k.trans ?_⟩
    exact (mul_le_mul_of_nonneg_left ih.2 (show 0 ≤ M / (2 * m) * δ by positivity)).trans_eq (by ring)

/-- Lokalna kvadratična konvergenca.
pomozno -/
theorem nwk {f : ℝ → ℝ} {r : ℝ} (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧ ((∀ n, nw f (deriv f) x₀ n ≠ r) →
      Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := by
  obtain ⟨δ, hd, m, hm, M, hM, hK, H⟩ := lok h h1
  refine ⟨δ, hd, fun x hx => ?_⟩
  have hx' : x ∈ Icc (r - δ) (r + δ) := ⟨by linarith [(abs_lt.mp hx).1], by linarith [(abs_lt.mp hx).2]⟩
  have z := zap hd hm hK h0 H hx'
  have t : Tendsto (nw f (deriv f) x) atTop (𝓝 r) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _) (fun n => (z n).2) ?_)
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hK).mul_const |x - r|
  refine ⟨t, fun hne => ?_⟩
  choose ξ h2 h3 using fun n => (kr hd hm h0 H (z n).1).1
  have tx : Tendsto ξ atTop (𝓝 r) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _) (fun n => ?_) (tendsto_iff_norm_sub_tendsto_zero.mp t))
    have := h2 n
    rw [uIcc_comm] at this
    exact abs_sub_left_of_mem_uIcc this
  obtain ⟨c1, c2⟩ := cdd h
  have l := ((c2.tendsto.comp tx).div ((c1.tendsto.comp t).const_mul 2) (mul_ne_zero two_ne_zero h1)).abs
  refine l.congr fun n => ?_
  have p : |nw f (deriv f) x n - r| ^ 2 ≠ 0 := pow_ne_zero 2 (abs_ne_zero.mpr (sub_ne_zero.mpr (hne n)))
  have e : nw f (deriv f) x (n + 1) - r = _ := h3 n
  rw [e, abs_mul, abs_pow, mul_div_cancel_right₀ _ p]; rfl

/-- Newton za škatlo levo od ničle narašča proti r = 10 − 5√3.
pomozno -/
theorem lev {x : ℝ} (hx : x < 10 - 5 * √3) : x < x - F x / D x ∧ x - F x / D x ≤ 10 - 5 * √3 ∧ 0 < D x := by
  have hs := s3
  have hD : 0 < D x := by unfold D; exact mul_pos (by linarith) (by linarith)
  have hF : F x < 0 := by
    rw [Ff]
    have := mul_pos_of_neg_of_neg (show x - 10 < 0 by linarith) (show x - (10 + 5 * √3) < 0 by linarith)
    nlinarith
  have q : F x / D x < 0 := div_neg_of_neg_of_pos hF hD
  refine ⟨by linarith, ?_, hD⟩
  have : (x - (10 - 5 * √3)) ≤ F x / D x := by
    rw [le_div_iff₀ hD, Ff]
    have h : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    have e : (x - (10 - 5 * √3)) * D x = 4 * ((x - (10 - 5 * √3)) * ((x - 10) * (x - (10 + 5 * √3)))) + 4 * ((x - (10 - 5 * √3)) ^ 2 * (2 * x - 20 - 5 * √3)) := by
      unfold D; linear_combination 100 * (x - (10 - 5 * √3)) * h
    rw [e]
    nlinarith [mul_nonneg (sq_nonneg (x - (10 - 5 * √3))) (show 0 ≤ -(2 * x - 20 - 5 * √3) by linarith)]
  linarith

/-- pomozno -/
theorem levk {x : ℕ → ℝ} (h0 : x 0 < 10 - 5 * √3) (h : ∀ n, x (n + 1) = x n - F (x n) / D (x n)) : Tendsto x atTop (𝓝 (10 - 5 * √3)) := by
  have hs := s3
  have le : ∀ n, x n ≤ 10 - 5 * √3 := fun n => by
    induction n with
    | zero => exact h0.le
    | succ n ih =>
      rw [h]
      rcases ih.eq_or_lt with e | e
      · rw [e, (F0 _).mpr (Or.inl rfl)]; simp
      · exact (lev e).2.1
  have mo : Monotone x := monotone_nat_of_le_succ fun n => by
    rw [h]
    rcases (le n).eq_or_lt with e | e
    · rw [e, (F0 _).mpr (Or.inl rfl)]; simp
    · exact (lev e).1.le
  have t := tendsto_atTop_ciSup mo ⟨_, by rintro _ ⟨n, rfl⟩; exact le n⟩
  obtain ⟨L, hL⟩ : ∃ L, L = ⨆ n, x n := ⟨_, rfl⟩
  rw [← hL] at t
  have lL : L ≤ 10 - 5 * √3 := le_of_tendsto' t le
  have dL : 0 < D L := by unfold D; exact mul_pos (by linarith) (by linarith)
  have cF : Continuous F := by unfold F; fun_prop
  have cD : Continuous D := by unfold D; fun_prop
  have t2 := t.sub (((cF.tendsto L).comp t).div ((cD.tendsto L).comp t) dL.ne')
  have t3 := (tendsto_add_atTop_iff_nat 1).mpr t
  have e := tendsto_nhds_unique t3 (t2.congr fun n => (h n).symm)
  have q : F L / D L = 0 := by linarith
  have FL := (div_eq_zero_iff.mp q).resolve_right dL.ne'
  have : L = 10 - 5 * √3 := by
    rcases (F0 L).mp FL with e | e | e
    · exact e
    · exfalso; linarith
    · exfalso; linarith
  rwa [this] at t

/-- pomozno -/
theorem korL {f : ℝ → ℝ} {a b c : ℝ} (hc : (a + b) / 2 = c) (h : f a * f c ≤ 0) : kor f (a, b) = (a, c) := by
  unfold kor; simp only [hc]; rw [ite_eq_left h]

/-- pomozno -/
theorem korR {f : ℝ → ℝ} {a b c : ℝ} (hc : (a + b) / 2 = c) (h : 0 < f a * f c) : kor f (a, b) = (c, b) := by
  unfold kor; simp only [hc]; rw [ite_eq_right (not_le.mpr h)]

/-- pomozno -/
theorem stk {L ε : ℝ} (hL : 0 < L) (he : 0 < ε) (n : ℕ) : (L / 2 ^ n < ε ↔ L / ε < 2 ^ n) ∧ (L / ε < 2 ^ n ↔ Real.logb 2 (L / ε) < n) := by
  constructor
  · rw [div_lt_iff₀ (by positivity), div_lt_iff₀ he, mul_comm]
  · rw [Real.logb_lt_iff_lt_rpow one_lt_two (by positivity), Real.rpow_natCast]

/-- pomozno -/
theorem nwt (f : ℝ → ℝ) (f' x y : ℝ) (hf : f' ≠ 0) : f x + f' * (y - x) = 0 ↔ y = x - f x / f' := by
  constructor
  · intro h; field_simp; linear_combination h
  · rintro rfl; field_simp; ring

/-- pomozno -/
theorem vb1 : nw F D 1 1 = 37 / 28 := by norm_num [nw, F, D]

/-- pomozno -/
theorem vb2 : nw F D 1 2 = 739891 / 552286 := by rw [show nw F D 1 2 = nw F D 1 1 - F (nw F D 1 1) / D (nw F D 1 1) from rfl, vb1]; norm_num [F, D]

/-- pomozno -/
theorem vb3 : nw F D 1 3 = 5642392173035960827 / 4211538855020674723 := by rw [show nw F D 1 3 = nw F D 1 2 - F (nw F D 1 2) / D (nw F D 1 2) from rfl, vb2]; norm_num [F, D]

/-- pomozno -/
theorem vc1 : nw F D 1.5625 1 = 5035 / 3784 := by norm_num [nw, F, D]

/-- pomozno -/
theorem vc2 : nw F D 1.5625 2 = 14563819133 / 10870699796 := by rw [show nw F D 1.5625 2 = nw F D 1.5625 1 - F (nw F D 1.5625 1) / D (nw F D 1.5625 1) from rfl, vc1]; norm_num [F, D]

/-- pomozno -/
theorem vc3 : nw F D 1.5625 3 = 43026611584153344851596868628659 / 32115500102784685610888264486042 := by rw [show nw F D 1.5625 3 = nw F D 1.5625 2 - F (nw F D 1.5625 2) / D (nw F D 1.5625 2) from rfl, vc2]; norm_num [F, D]

/-- pomozno -/
theorem abp {u c e : ℝ} (h : 0 < u) (h1 : c - e < u) (h2 : u < c + e) : |(|u| - c)| < e := by
  rw [abs_of_pos h, abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem abn {u c e : ℝ} (h : u < 0) (h1 : c - e < -u) (h2 : -u < c + e) : |(|u| - c)| < e := by
  rw [abs_of_neg h, abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem ts (x : ℝ) (hx : x ≠ 0) : x - (x ^ 2 - 2) / (2 * x) = 1 / 2 * (x + 2 / x) := by field_simp; ring

/-- pomozno -/
theorem t1 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1 = 1.5 := by norm_num [nw]

/-- pomozno -/
theorem t2 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 = 17 / 12 := by
  rw [show nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 = nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1 - ((nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1) ^ 2 - 2) / (2 * nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1) from rfl, t1]
  norm_num

/-- pomozno -/
theorem t3 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 = 577 / 408 := by
  rw [show nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 = nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 - ((nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2) ^ 2 - 2) / (2 * nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2) from rfl, t2]
  norm_num

/-- pomozno -/
theorem t4 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 4 = 665857 / 470832 := by
  rw [show nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 4 = nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 - ((nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3) ^ 2 - 2) / (2 * nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3) from rfl, t3]
  norm_num

/-! ## Uvod in razlaga -/

/-- Enačba škatle in vse njene realne rešitve.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#skatla
besedilo: »$$V(x) = x(30-2x)^2 = 1000$$« -/
theorem skatla (x : ℝ) : (30 - 2 * x) * (30 - 2 * x) * x = x * (30 - 2 * x) ^ 2 ∧ (x * (30 - 2 * x) ^ 2 = 1000 ↔ x = 10 - 5 * √3 ∨ x = 10 ∨ x = 10 + 5 * √3) := by
  refine ⟨by ring, ?_⟩
  rw [← F0, F, sub_eq_zero]

/-- Enačba kot ničla.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#nicla
besedilo: »Za škatlo je $f(x) = x(30-2x)^2 - 1000$« -/
theorem nicla (r : ℝ) : F r = r * (30 - 2 * r) ^ 2 - 1000 ∧ (F r = 0 ↔ r * (30 - 2 * r) ^ 2 = 1000) := ⟨rfl, by rw [F, sub_eq_zero]⟩

/-- Ploščica: predznaki in ničla.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#ploscica
besedilo: »Velja $f(1) = -1 < 0$ in $f(2) = 2 > 0$. Zvezna funkcija, ki zamenja predznak, mora vmes preseči nič, zato je ničla v $[1;\ 2]$. Vzamemo sredino $1{,}5$: $f(1{,}5) = 0{,}25 > 0$. Predznak se zdaj zamenja med $1$ in $1{,}5$, zato obdržimo levo polovico« -/
theorem ploscica : (1 : ℝ) ^ 2 - 2 = -1 ∧ (2 : ℝ) ^ 2 - 2 = 2 ∧ (∃ r ∈ Icc (1 : ℝ) 2, r ^ 2 - 2 = 0) ∧ ((1 : ℝ) + 2) / 2 = 1.5 ∧ (1.5 : ℝ) ^ 2 - 2 = 0.25 ∧
    (∃ r ∈ Icc (1 : ℝ) 1.5, r ^ 2 - 2 = 0) ∧ bis (fun x => x ^ 2 - 2) 1 2 1 = (1, 1.5) := by
  have h := s2
  have q : √2 ^ 2 - 2 = 0 := by rw [Real.sq_sqrt (by norm_num)]; norm_num
  exact ⟨by norm_num, by norm_num, ⟨√2, ⟨by linarith, by linarith⟩, q⟩, by norm_num, by norm_num, ⟨√2, ⟨by linarith, by linarith⟩, q⟩,
    korL (by norm_num) (by norm_num)⟩

/-- pomozno -/
theorem tb : bis (fun x => x ^ 2 - 2) 1 2 1 = (1, 1.5) ∧ bis (fun x => x ^ 2 - 2) 1 2 2 = (1.25, 1.5) ∧ bis (fun x => x ^ 2 - 2) 1 2 3 = (1.375, 1.5) ∧
    bis (fun x => x ^ 2 - 2) 1 2 4 = (1.375, 1.4375) := by
  have a := ploscica.2.2.2.2.2.2
  have b : bis (fun x => x ^ 2 - 2) 1 2 2 = (1.25, 1.5) := by
    rw [show bis (fun x => x ^ 2 - 2) 1 2 2 = kor _ (bis (fun x => x ^ 2 - 2) 1 2 1) from rfl, a]; exact korR (by norm_num) (by norm_num)
  have c : bis (fun x => x ^ 2 - 2) 1 2 3 = (1.375, 1.5) := by
    rw [show bis (fun x => x ^ 2 - 2) 1 2 3 = kor _ (bis (fun x => x ^ 2 - 2) 1 2 2) from rfl, b]; exact korR (by norm_num) (by norm_num)
  refine ⟨a, b, c, ?_⟩
  rw [show bis (fun x => x ^ 2 - 2) 1 2 4 = kor _ (bis (fun x => x ^ 2 - 2) 1 2 3) from rfl, c]; exact korL (by norm_num) (by norm_num)

/-- Tabela bisekcije, 2. korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#tabela-2
besedilo: »| 2 | $[1;\ 1{,}5]$ | $1{,}25$ | $-$ |« -/
theorem tabela_2 : bis (fun x => x ^ 2 - 2) 1 2 1 = (1, 1.5) ∧ ((1 : ℝ) + 1.5) / 2 = 1.25 ∧ (1.25 : ℝ) ^ 2 - 2 < 0 := ⟨tb.1, by norm_num, by norm_num⟩

/-- Tabela bisekcije, 3. korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#tabela-3
besedilo: »| 3 | $[1{,}25;\ 1{,}5]$ | $1{,}375$ | $-$ |« -/
theorem tabela_3 : bis (fun x => x ^ 2 - 2) 1 2 2 = (1.25, 1.5) ∧ ((1.25 : ℝ) + 1.5) / 2 = 1.375 ∧ (1.375 : ℝ) ^ 2 - 2 < 0 := ⟨tb.2.1, by norm_num, by norm_num⟩

/-- Tabela bisekcije, 4. korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#tabela-4
besedilo: »| 4 | $[1{,}375;\ 1{,}5]$ | $1{,}4375$ | $+$ |« -/
theorem tabela_4 : bis (fun x => x ^ 2 - 2) 1 2 3 = (1.375, 1.5) ∧ ((1.375 : ℝ) + 1.5) / 2 = 1.4375 ∧ 0 < (1.4375 : ℝ) ^ 2 - 2 := ⟨tb.2.2.1, by norm_num, by norm_num⟩

/-- Dolžine intervalov.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#dolzine
besedilo: »Dolžine intervalov si sledijo $1$; $0{,}5$; $0{,}25$; $0{,}125$, po četrtem koraku pa $0{,}0625$. Vsaka je polovica prejšnje.« -/
theorem dolzine : (2 - 1 : ℝ) / 2 ^ 0 = 1 ∧ (2 - 1 : ℝ) / 2 ^ 1 = 0.5 ∧ (2 - 1 : ℝ) / 2 ^ 2 = 0.25 ∧ (2 - 1 : ℝ) / 2 ^ 3 = 0.125 ∧
    (bis (fun x => x ^ 2 - 2) 1 2 4).2 - (bis (fun x => x ^ 2 - 2) 1 2 4).1 = 0.0625 ∧
    ∀ (f : ℝ → ℝ) (a b : ℝ) (n : ℕ), (bis f a b (n + 1)).2 - (bis f a b (n + 1)).1 = ((bis f a b n).2 - (bis f a b n).1) / 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [bl]; norm_num, fun f a b n => ?_⟩
  rw [bl, bl, pow_succ, div_div]

/-- Bolzanov izrek.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#bolzano
besedilo: »**Izrek (Bolzano).** Naj bo $f$ zvezna na zaprtem intervalu $[a;\ b]$ in naj velja $f(a)\,f(b) < 0$. Potem obstaja $r \in (a;\ b)$, da je $f(r) = 0$.« -/
theorem bolzano (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) : ∃ r ∈ Ioo a b, f r = 0 := bol hab hf h

example := bolzano id (-1) 1 (by norm_num) continuousOn_id (by norm_num)

/-- pomozno -/
theorem pp : (∀ x : ℝ, (if x = 0 then 1 else 1 / x) ≠ 0) ∧ ((if (-1 : ℝ) = 0 then 1 else 1 / (-1 : ℝ)) * (if (1 : ℝ) = 0 then 1 else 1 / (1 : ℝ)) < 0) ∧
    ¬ ContinuousAt (fun x : ℝ => if x = 0 then 1 else 1 / x) 0 := by
  have a : ∀ x : ℝ, (if x = 0 then 1 else 1 / x) ≠ 0 := fun x => by split_ifs with h <;> simp [h]
  refine ⟨a, by norm_num, fun hc => ?_⟩
  have c : ContinuousOn (fun x : ℝ => if x = 0 then 1 else 1 / x) (Icc (-1) 1) := fun x _ => by
    by_cases hx : x = 0
    · rw [hx]; exact hc.continuousWithinAt
    · refine ContinuousAt.continuousWithinAt (ContinuousAt.congr (f := fun x : ℝ => 1 / x) (by fun_prop (disch := assumption)) ?_)
      filter_upwards [isOpen_ne.mem_nhds hx] with y hy
      exact (ite_eq_right hy).symm
  obtain ⟨r, -, hr⟩ := bol (by norm_num) c (by norm_num)
  exact a r hr

/-- Pogoja sta potrebna: protiprimera.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#bolzano-pogoja
besedilo: »Brez zveznosti sklep ne velja: funkcija $1/x$ (v $0$ dodefinirana z vrednostjo $1$) na $[-1;\ 1]$ zamenja predznak, a ničle nima, ker v $0$ ni zvezna. Brez menjave predznaka izrek ne pove ničesar: $x^2 + 1$ na $[-1;\ 1]$ ničle nima.« -/
theorem bolzano_pogoja : ((∀ x : ℝ, (if x = 0 then 1 else 1 / x) ≠ 0) ∧ ((if (-1 : ℝ) = 0 then 1 else 1 / (-1 : ℝ)) * (if (1 : ℝ) = 0 then 1 else 1 / (1 : ℝ)) < 0) ∧
      ¬ ContinuousAt (fun x : ℝ => if x = 0 then 1 else 1 / x) 0) ∧ (0 < ((-1 : ℝ) ^ 2 + 1) * (1 ^ 2 + 1)) ∧ ContinuousOn (fun x : ℝ => x ^ 2 + 1) (Icc (-1) 1) ∧
    ∀ x : ℝ, x ^ 2 + 1 ≠ 0 := ⟨pp, by norm_num, by fun_prop, fun x => by positivity⟩

/-- Sredina intervala je enako oddaljena od krajišč.
besedilo-kratko: formula za sredino je cela vrstica
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#sredina
besedilo: »$$c = \frac{a+b}{2}$$« -/
theorem sredina (a b c : ℝ) : c = (a + b) / 2 ↔ c - a = b - c := by constructor <;> intro h <;> linarith

/-- Dolžina intervala po n korakih.
besedilo-kratko: formula za dolžino je cela vrstica
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#dolzina
besedilo: »$$L_n = \frac{b-a}{2^n}$$« -/
theorem dolzina (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n := bl f a b n

/-- Izrek o konvergenci bisekcije.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#bisekcija-izrek
besedilo: »**Izrek (konvergenca bisekcije).** Naj bo $f$ zvezna na $[a;\ b]$ in $f(a)\,f(b) < 0$. Označimo z $[a_n;\ b_n]$ interval po $n$ korakih ($a_0 = a$, $b_0 = b$) in s $c_n$ njegovo sredino. Potem $c_n$ konvergira k ničli $r$ funkcije $f$ in velja $|c_n - r| \le \frac{b-a}{2^{n+1}}$.« -/
theorem bisekcija_izrek (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) : bis f a b 0 = (a, b) ∧
    ∃ r ∈ Icc a b, f r = 0 ∧ Tendsto (sre f a b) atTop (𝓝 r) ∧ ∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ (n + 1) := by
  obtain ⟨r, h1, h2, -, -, -, h3, h4⟩ := bk hab hf h
  exact ⟨rfl, r, h1, h2, h3, h4⟩

example := bisekcija_izrek id (-1) 1 (by norm_num) continuousOn_id (by norm_num)

/-- Dokaz konvergence bisekcije.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#bisekcija-dokaz
besedilo: »Sicer ima po pravilu 3 $f$ v krajiščih vsakega $[a_n;\ b_n]$ različna predznaka, dolžina pa je $L_n$. Zaporedje $a_n$ narašča, $b_n$ pada, obe sta omejeni, zato konvergirata; ker gre $b_n - a_n$ proti $0$, imata isto limito $r$ in velja $a_n \le r \le b_n$. Iz $f(a_n)\,f(b_n) < 0$ in zveznosti sledi $f(r)^2 \le 0$, torej je $r$ ničla. Sredina $c_n$ in $r$ ležita v istem intervalu dolžine $L_n$, zato je razdalja med njima največ $\frac{L_n}{2}$« -/
theorem bisekcija_dokaz (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) :
    ((∀ n, f (sre f a b n) ≠ 0) → ∀ n, f (bis f a b n).1 * f (bis f a b n).2 < 0) ∧ (∀ n, (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n) ∧
    (Monotone fun n => (bis f a b n).1) ∧ (Antitone fun n => (bis f a b n).2) ∧ (∀ n, a ≤ (bis f a b n).1 ∧ (bis f a b n).2 ≤ b) ∧
    ∃ r, Tendsto (fun n => (bis f a b n).1) atTop (𝓝 r) ∧ Tendsto (fun n => (bis f a b n).2) atTop (𝓝 r) ∧ (∀ n, (bis f a b n).1 ≤ r ∧ r ≤ (bis f a b n).2) ∧
      f r ^ 2 ≤ 0 ∧ f r = 0 ∧ ∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ n / 2 := by
  obtain ⟨r, h1, h2, h3, h4, h5, h6, h7⟩ := bk hab hf h
  have m1 : Monotone fun n => (bis f a b n).1 := monotone_nat_of_le_succ fun n => (bm hab n).1
  have m2 : Antitone fun n => (bis f a b n).2 := antitone_nat_of_succ_le fun n => (bm hab n).2.1
  exact ⟨bzs h, bl f a b, m1, m2, fun n => ⟨m1 (Nat.zero_le n), m2 (Nat.zero_le n)⟩, r, h4, h5, h3, by rw [h2]; norm_num, h2,
    fun n => by rw [div_div, ← pow_succ]; exact h7 n⟩

example := bisekcija_dokaz id (-1) 1 (by norm_num) continuousOn_id (by norm_num)
example := (bisekcija_dokaz (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)).2.1 0

/-- Število korakov.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#stevilo-korakov
besedilo: »Pogoj $L_n < \varepsilon$ je isto kot $2^n > \frac{b-a}{\varepsilon}$« -/
theorem stevilo_korakov (a b ε : ℝ) (hab : a < b) (he : 0 < ε) (n : ℕ) : ((b - a) / 2 ^ n < ε ↔ 2 ^ n > (b - a) / ε) ∧ (2 ^ n > (b - a) / ε ↔ n > Real.logb 2 ((b - a) / ε)) :=
  stk (by linarith) he n

example := stevilo_korakov 0 1 1 one_pos one_pos 0

/-- Deset korakov.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#premisli-deset
besedilo: »$10$ korakov. Ker je $2^{10} = 1024$, je $L_{10} = \frac{1}{1024} \approx 0{,}00098$. Po $9$ korakih je $L_9 = \frac{1}{512} \approx 0{,}002$, kar še ni dovolj.« -/
theorem premisli_deset : (2 : ℝ) ^ 10 = 1024 ∧ |1 / 1024 - (0.00098 : ℝ)| < 0.000005 ∧ (1 : ℝ) / 2 ^ 9 = 1 / 512 ∧ |1 / 512 - (0.002 : ℝ)| < 0.0005 ∧
    ∀ n : ℕ, (2 - 1 : ℝ) / 2 ^ n < 0.001 ↔ 10 ≤ n := by
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num, by norm_num [abs_lt], fun n => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra h1
    have : (2 : ℝ) ^ n ≤ 2 ^ 9 := pow_le_pow_right₀ (by norm_num) (by omega)
    rw [div_lt_iff₀ (by positivity)] at h; norm_num at this h; linarith
  · have : (2 : ℝ) ^ 10 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    rw [div_lt_iff₀ (by positivity)]; norm_num at this ⊢; linarith

/-- Tangenta in njena ničla.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#tangenta
besedilo: »Tangenta je $y = f(x_n) + f'(x_n)(x - x_n)$; ko vstavimo $y = 0$, sledi« -/
theorem tangenta (f : ℝ → ℝ) (f' x : ℝ) (hf : f' ≠ 0) (y : ℝ) : 0 = f x + f' * (y - x) ↔ y = x - f x / f' := by rw [eq_comm]; exact nwt f f' x y hf

example := tangenta id 1 0 one_ne_zero 0

/-- Newtonov predpis: xₙ₊₁ je edina ničla tangente v xₙ.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton
besedilo: »$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$$« -/
theorem newton (f f' : ℝ → ℝ) (x₀ : ℝ) (n : ℕ) : nw f f' x₀ (n + 1) = nw f f' x₀ n - f (nw f f' x₀ n) / f' (nw f f' x₀ n) ∧
    (f' (nw f f' x₀ n) ≠ 0 → f (nw f f' x₀ n) + f' (nw f f' x₀ n) * (nw f f' x₀ (n + 1) - nw f f' x₀ n) = 0) := ⟨rfl, fun h => (nwt f _ _ _ h).mpr rfl⟩

example := (newton id (fun _ => 1) 0 0).2 one_ne_zero

/-- Predpis za ploščico.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-ploscica
besedilo: »Za ploščico je $f'(x) = 2x$, zato se predpis poenostavi v $x_{n+1} = \frac{1}{2}\left(x_n + \frac{2}{x_n}\right)$« -/
theorem newton_ploscica : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 2) (2 * x) x) ∧ ∀ x : ℝ, x ≠ 0 → x - (x ^ 2 - 2) / (2 * x) = 1 / 2 * (x + 2 / x) :=
  ⟨dsq 2, ts⟩

example := newton_ploscica.2 1 one_ne_zero

/-- Newton za ploščico, x₁.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-tabela-1
besedilo: »| 1 | $1{,}5$ | $0{,}086$ |« -/
theorem newton_tabela_1 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1 = 1.5 ∧ |(|1.5 - √2| - 0.086)| < 0.0005 := by
  have h := s2
  refine ⟨t1, ?_⟩
  exact abp (by linarith) (by linarith) (by linarith)

/-- Newton za ploščico, x₂.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-tabela-2
besedilo: »| 2 | $1{,}41667$ | $0{,}0025$ |« -/
theorem newton_tabela_2 : |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 - 1.41667| < 0.000005 ∧ |(|nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 - √2| - 0.0025)| < 0.00005 := by
  have h := s2
  rw [t2]
  refine ⟨by norm_num [abs_lt], ?_⟩
  exact abp (by linarith) (by linarith) (by linarith)

/-- Newton za ploščico, x₃.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-tabela-3
besedilo: »| 3 | $1{,}4142157$ | $2{,}1 \cdot 10^{-6}$ |« -/
theorem newton_tabela_3 : |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 - 1.4142157| < 0.00000005 ∧
    |(|nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 - √2| - 2.1 * 10⁻¹ ^ 6)| < 0.05 * 10⁻¹ ^ 6 := by
  have h := s2
  rw [t3]
  refine ⟨by norm_num [abs_lt], ?_⟩
  exact abp (by linarith) (by linarith) (by linarith)

/-- Newton za ploščico, x₄.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-tabela-4
besedilo: »| 4 | $1{,}41421356237$ | $1{,}6 \cdot 10^{-12}$ |« -/
theorem newton_tabela_4 : |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 4 - 1.41421356237| < 0.000000000005 ∧
    |(|nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 4 - √2| - 1.6 * 10⁻¹ ^ 12)| < 0.1 * 10⁻¹ ^ 12 := by
  have h := s2
  rw [t4]
  refine ⟨by norm_num [abs_lt], ?_⟩
  exact abp (by linarith) (by linarith) (by linarith)

/-- Bisekcija: meja napake se razpolovi.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#linearna
besedilo: »pri bisekciji se meja napake vsak korak razpolovi, torej $q = \frac{1}{2}$« -/
theorem linearna (a b : ℝ) (n : ℕ) : (b - a) / 2 ^ (n + 1 + 1) = 1 / 2 * ((b - a) / 2 ^ (n + 1)) := by rw [pow_succ _ (n + 1)]; field_simp

/-- Kvadratična konvergenca Newtonove metode (noben približek ni natanko r): pri f''(r) ≠ 0 je red 2 (eₙ₊₁/eₙ² → C > 0), pri
f''(r) = 0 gre eₙ₊₁/eₙ² proti 0, kar je hitreje.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kvadraticna
besedilo: »kvadratična konvergenca: $e_{n+1} \approx C\, e_n^2$; to ima Newtonova metoda blizu ničle, če je $f'(r) \ne 0$ (pri $f''(r) = 0$ je $C = 0$ in je še hitrejša)« -/
theorem kvadraticna (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) :
    ∃ δ > 0, ∀ x₀, |x₀ - r| < δ → (∀ n, nw f (deriv f) x₀ n ≠ r) → (iteratedDeriv 2 f r ≠ 0 → Red 2 (nw f (deriv f) x₀) r) ∧
      (iteratedDeriv 2 f r = 0 → Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧
        Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 0)) := by
  obtain ⟨δ, hd, H⟩ := nwk h h0 h1
  refine ⟨δ, hd, fun x hx hn => ⟨fun h2 => ⟨(H x hx).1, _, abs_pos.mpr (div_ne_zero h2 (mul_ne_zero two_ne_zero h1)), by norm_num, (H x hx).2 hn⟩,
    fun h2 => ⟨(H x hx).1, ?_⟩⟩⟩
  have := (H x hx).2 hn
  rwa [h2, zero_div, abs_zero] at this

/-- pomozno -/
theorem d2F (x : ℝ) : iteratedDeriv 2 F x = 24 * x - 240 := by
  rw [iteratedDeriv_succ, iteratedDeriv_one, show deriv F = D from funext fun x => (dF x).deriv]
  have := (((hasDerivAt_id x).const_mul 2).const_sub 30).mul (((hasDerivAt_id x).const_mul 6).const_sub 30)
  refine (this.congr_deriv ?_).deriv
  simp only [id]; ring

/-- pomozno -/
theorem cF2 (x : ℝ) : ContDiffAt ℝ 2 F x := by
  have : ContDiff ℝ 2 F := by unfold F; fun_prop
  exact this.contDiffAt

example := kvadraticna F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])
example := kvadraticna F (10 - 5 * √3) (cF2 _) ((F0 _).mpr (Or.inl rfl)) (by rw [(dF _).deriv]; exact ne_of_gt (by have := s3; unfold D; exact mul_pos (by linarith) (by linarith)))

/-- pomozno -/
theorem d2s (c x : ℝ) : iteratedDeriv 2 (fun x : ℝ => x ^ 2 - c) x = 2 := by
  rw [iteratedDeriv_succ, iteratedDeriv_one, show deriv (fun x : ℝ => x ^ 2 - c) = fun x => 2 * x from funext fun x => (dsq c x).deriv]
  exact (((hasDerivAt_id x).const_mul 2).congr_deriv (mul_one 2)).deriv

/-- Pomožno: racionalni začetni približki za √2 nikoli ne zadenejo √2 (priča za pogoj xₙ ≠ r).
pomozno -/
theorem priR (d : ℝ) (hd : 0 < d) : ∃ x₀, |x₀ - √2| < d ∧ ∀ n, nw (fun x : ℝ => x ^ 2 - 2) (deriv fun x : ℝ => x ^ 2 - 2) x₀ n ≠ √2 := by
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show √2 < √2 + d by linarith)
  refine ⟨q, by rw [abs_lt]; constructor <;> linarith, fun n => ?_⟩
  have k : ∃ p : ℚ, nw (fun x : ℝ => x ^ 2 - 2) (deriv fun x : ℝ => x ^ 2 - 2) q n = p := by
    induction n with
    | zero => exact ⟨q, rfl⟩
    | succ n ih =>
      obtain ⟨p, hp⟩ := ih
      refine ⟨p - (p ^ 2 - 2) / (2 * p), ?_⟩
      simp only [nw]
      rw [hp, (dsq 2 _).deriv]; push_cast; rfl
  obtain ⟨p, hp⟩ := k
  rw [hp]
  exact fun e => irrational_sqrt_two ⟨p, e⟩

/-- Pomožno: x² − 2 je dvakrat zvezno odvedljiva.
pomozno -/
theorem cs2 : ContDiffAt ℝ 2 (fun x : ℝ => x ^ 2 - 2) √2 := by fun_prop

example : ∃ x₀, Red 2 (nw (fun x : ℝ => x ^ 2 - 2) (deriv fun x : ℝ => x ^ 2 - 2) x₀) √2 := by
  obtain ⟨d, hd, H⟩ := kvadraticna (fun x : ℝ => x ^ 2 - 2) √2 cs2 (by norm_num) (by rw [(dsq 2 _).deriv]; positivity)
  obtain ⟨x, a, b⟩ := priR d hd
  exact ⟨x, (H x a b).1 (by rw [d2s]; norm_num)⟩

/-- Konstanta C za ploščico.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#konstanta
besedilo: »za ploščico $C = \frac{1}{2\sqrt{2}} \approx 0{,}35$« -/
theorem konstanta : |iteratedDeriv 2 (fun x : ℝ => x ^ 2 - 2) √2 / (2 * deriv (fun x : ℝ => x ^ 2 - 2) √2)| = 1 / (2 * √2) ∧ |1 / (2 * √2) - 0.35| < 0.005 := by
  have h := s2
  constructor
  · rw [d2s, (dsq 2 _).deriv, abs_of_pos (by positivity)]; field_simp
  · have e : 1 / (2 * √2) = √2 / 4 := by
      have : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
      field_simp; linear_combination -2 * this
    rw [e, abs_lt]; constructor <;> linarith

/-- Izrek o lokalni kvadratični konvergenci (kvocient napak je smiseln, dokler noben približek ni natanko r).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-izrek
besedilo: »**Izrek (lokalna kvadratična konvergenca Newtonove metode).** Naj bo $f$ dvakrat zvezno odvedljiva v okolici ničle $r$ in naj bo $f'(r) \ne 0$. Potem obstaja $\delta > 0$, da za vsak začetni približek z $|x_0 - r| < \delta$ Newtonovo zaporedje konvergira k $r$; če noben približek ni enak $r$, gre $\frac{e_{n+1}}{e_n^2}$ proti $C$.« -/
theorem newton_izrek (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧ ((∀ n, nw f (deriv f) x₀ n ≠ r) →
      Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := nwk h h0 h1

example := newton_izrek F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])

/-- Taylorjeva formula v dokazu.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-taylor
besedilo: »Taylorjeva formula okoli $x_n$, izračunana v $r$, da $0 = f(r) = f(x_n) + f'(x_n)(r - x_n) + \frac{1}{2}f''(\xi_n)(r - x_n)^2$, kjer je $\xi_n$ med $x_n$ in $r$.« -/
theorem newton_taylor (f : ℝ → ℝ) (r x : ℝ) (h : ∀ t ∈ uIcc x r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) :
    ∃ ξ ∈ uIcc x r, 0 = f r ∧ f r = f x + deriv f x * (r - x) + 1 / 2 * iteratedDeriv 2 f ξ * (r - x) ^ 2 := by
  obtain ⟨ξ, a, b⟩ := tay h h0
  exact ⟨ξ, a, h0.symm, h0.trans b⟩

example := newton_taylor F 10 9 (fun t _ => cF2 t) (by norm_num [F])

/-- Enačba za napako.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-napaka
besedilo: »$$x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}(x_n - r)^2$$« -/
theorem newton_napaka (f : ℝ → ℝ) (r x₀ : ℝ) (n : ℕ) (h : ∀ t ∈ uIcc (nw f (deriv f) x₀ n) r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) (h1 : deriv f (nw f (deriv f) x₀ n) ≠ 0) :
    ∃ ξ ∈ uIcc (nw f (deriv f) x₀ n) r, nw f (deriv f) x₀ (n + 1) - r = iteratedDeriv 2 f ξ / (2 * deriv f (nw f (deriv f) x₀ n)) * (nw f (deriv f) x₀ n - r) ^ 2 := enk h h0 h1

example := newton_napaka F 10 9 0 (fun t _ => cF2 t) (by norm_num [F]) (by rw [(dF _).deriv]; norm_num [D, nw])

/-- pomozno -/
theorem ocI {f : ℝ → ℝ} {r : ℝ} (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∃ m > 0, ∃ M ≥ 0, M / (2 * m) * δ < 1 ∧
    (∀ t ∈ Icc (r - δ) (r + δ), m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M) ∧
    (∀ x ∈ Icc (r - δ) (r + δ), |x - f x / deriv f x - r| ≤ M / (2 * m) * |x - r| ^ 2 ∧ |x - f x / deriv f x - r| ≤ M / (2 * m) * δ * |x - r| ∧
      (x ≠ r → |x - f x / deriv f x - r| < |x - r|) ∧ x - f x / deriv f x ∈ Icc (r - δ) (r + δ)) ∧
    ∀ x₀ ∈ Icc (r - δ) (r + δ), ∀ n, |nw f (deriv f) x₀ n - r| ≤ (M / (2 * m) * δ) ^ n * |x₀ - r| := by
  obtain ⟨δ, hd, m, hm, M, hM, hK, H⟩ := lok h h1
  refine ⟨δ, hd, m, hm, M, hM, hK, fun t ht => (H t ht).2, fun x hx => ?_, fun x hx n => (zap hd hm hK h0 H hx n).2⟩
  have k := (kr hd hm h0 H hx).2
  exact ⟨k.1, k.2, fun hne => k.2.trans_lt (mul_lt_of_lt_one_left (abs_pos.mpr (sub_ne_zero.mpr hne)) hK), (zap hd hm hK h0 H hx 1).1⟩

/-- Ocene na intervalu I in geometrijsko padanje napak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#newton-ocena
besedilo: »Ker sta $f'$ in $f''$ zvezni in $f'(r) \ne 0$, obstaja interval $I = [r - \delta;\ r + \delta]$, na katerem je $|f'| \ge m_1 > 0$ in $|f''| \le M_2$. Za $x_n \in I$ je zato $e_{n+1} \le K e_n^2$ s $K = \frac{M_2}{2 m_1}$. Če $\delta$ izberemo tako, da je $K\delta < 1$, je $e_{n+1} \le K\delta \cdot e_n < e_n$: naslednji približek ostane v $I$ in napake padajo vsaj geometrijsko proti $0$.« -/
theorem newton_ocena (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∃ m > 0, ∃ M ≥ 0, M / (2 * m) * δ < 1 ∧
    (∀ t ∈ Icc (r - δ) (r + δ), m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M) ∧
    (∀ x ∈ Icc (r - δ) (r + δ), |x - f x / deriv f x - r| ≤ M / (2 * m) * |x - r| ^ 2 ∧ |x - f x / deriv f x - r| ≤ M / (2 * m) * δ * |x - r| ∧
      (x ≠ r → |x - f x / deriv f x - r| < |x - r|) ∧ x - f x / deriv f x ∈ Icc (r - δ) (r + δ)) ∧
    ∀ x₀ ∈ Icc (r - δ) (r + δ), ∀ n, |nw f (deriv f) x₀ n - r| ≤ (M / (2 * m) * δ) ^ n * |x₀ - r| := ocI h h0 h1

example := newton_ocena F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])

/-- Vodoravna tangenta ne seka osi x.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#premisli-vodoravna
besedilo: »Tangenta je vodoravna in osi $x$ sploh ne seka; v predpisu bi delili z nič.« -/
theorem premisli_vodoravna (f : ℝ → ℝ) (x : ℝ) (h : f x ≠ 0) : ¬ ∃ y, f x + 0 * (y - x) = 0 := by
  rintro ⟨y, hy⟩; rw [zero_mul, add_zero] at hy; exact h hy

example := premisli_vodoravna (fun _ => 1) 0 one_ne_zero

/-! ## Primeri 1 in 2 -/

/-- pomozno -/
theorem gb : bis G 2 3 1 = (2.5, 3) ∧ bis G 2 3 2 = (2.5, 2.75) ∧ bis G 2 3 3 = (2.625, 2.75) ∧ bis G 2 3 4 = (2.6875, 2.75) := by
  have a : bis G 2 3 1 = (2.5, 3) := korR (by norm_num) (by norm_num [G])
  have b : bis G 2 3 2 = (2.5, 2.75) := by
    rw [show bis G 2 3 2 = kor _ (bis G 2 3 1) from rfl, a]; exact korL (by norm_num) (by norm_num [G])
  have c : bis G 2 3 3 = (2.625, 2.75) := by
    rw [show bis G 2 3 3 = kor _ (bis G 2 3 2) from rfl, b]; exact korR (by norm_num) (by norm_num [G])
  refine ⟨a, b, c, ?_⟩
  rw [show bis G 2 3 4 = kor _ (bis G 2 3 3) from rfl, c]; exact korR (by norm_num) (by norm_num [G])

/-- pomozno -/
theorem cG : Continuous G := by unfold G; fun_prop

/-- pomozno -/
theorem Gz {r : ℝ} (h : G r = 0) : 2.7144176 < r ∧ r < 2.7144177 := by
  unfold G at h
  constructor <;> by_contra hc <;> push Not at hc
  · rcases le_or_gt r 0 with h1 | h1
    · nlinarith [Odd.pow_nonpos (⟨1, rfl⟩ : Odd 3) h1]
    · have := pow_le_pow_left₀ h1.le hc 3; norm_num at this; linarith
  · have := pow_le_pow_left₀ (by norm_num) hc 3; norm_num at this; linarith

/-- Formula primera 1.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#formula-1
besedilo: »$c = \dfrac{a+b}{2}$; obdrži polovico, na kateri $f$ zamenja predznak; $L_n = \dfrac{b-a}{2^n}$« -/
theorem formula_1 (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : sre f a b 0 = (a + b) / 2 ∧ (f a * f b < 0 → f (bis f a b n).1 * f (bis f a b n).2 ≤ 0) ∧
    (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n := ⟨rfl, fun h => bz h n, bl f a b n⟩

example := (formula_1 id (-1) 1 0).2.1 (by norm_num)

/-- Primer 1, začetek.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-1
besedilo: »Začetek: $f(2) = -12 < 0$ in $f(3) = 7 > 0$, zato je ničla v $[2;\ 3]$.« -/
theorem primer_1_1 : G 2 = -12 ∧ G 3 = 7 ∧ ∃ r ∈ Icc (2 : ℝ) 3, G r = 0 := by
  refine ⟨by norm_num [G], by norm_num [G], ?_⟩
  obtain ⟨r, h, h0⟩ := bol (f := G) (a := 2) (b := 3) (by norm_num) cG.continuousOn (by norm_num [G])
  exact ⟨r, ⟨h.1.le, h.2.le⟩, h0⟩

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-2
besedilo: »$c = 2{,}5$: $2{,}5^3 = 15{,}625$, zato $f(2{,}5) = -4{,}375 < 0$. Predznak se zamenja desno, novi interval je $[2{,}5;\ 3]$.« -/
theorem primer_1_2 : ((2 : ℝ) + 3) / 2 = 2.5 ∧ (2.5 : ℝ) ^ 3 = 15.625 ∧ G 2.5 = -4.375 ∧ bis G 2 3 1 = (2.5, 3) := ⟨by norm_num, by norm_num, by norm_num [G], gb.1⟩

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-3
besedilo: »$c = 2{,}75$: $2{,}75^3 = 20{,}796875$, $f > 0$. Novi interval je $[2{,}5;\ 2{,}75]$.« -/
theorem primer_1_3 : ((2.5 : ℝ) + 3) / 2 = 2.75 ∧ (2.75 : ℝ) ^ 3 = 20.796875 ∧ 0 < G 2.75 ∧ bis G 2 3 2 = (2.5, 2.75) := ⟨by norm_num, by norm_num, by norm_num [G], gb.2.1⟩

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-4
besedilo: »$c = 2{,}625$: $2{,}625^3 = 18{,}087890625$, $f < 0$. Novi interval je $[2{,}625;\ 2{,}75]$.« -/
theorem primer_1_4 : ((2.5 : ℝ) + 2.75) / 2 = 2.625 ∧ (2.625 : ℝ) ^ 3 = 18.087890625 ∧ G 2.625 < 0 ∧ bis G 2 3 3 = (2.625, 2.75) :=
  ⟨by norm_num, by norm_num, by norm_num [G], gb.2.2.1⟩

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-5
besedilo: »$c = 2{,}6875$: $2{,}6875^3 \approx 19{,}41$, $f < 0$. Novi interval je $[2{,}6875;\ 2{,}75]$.« -/
theorem primer_1_5 : ((2.625 : ℝ) + 2.75) / 2 = 2.6875 ∧ |(2.6875 : ℝ) ^ 3 - 19.41| < 0.005 ∧ G 2.6875 < 0 ∧ bis G 2 3 4 = (2.6875, 2.75) :=
  ⟨by norm_num, by norm_num [abs_lt], by norm_num [G], gb.2.2.2⟩

/-- Primer 1, dolžina.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-6
besedilo: »Dolžina: $L_4 = \frac{1}{16} = 0{,}0625\,\mathrm{dm}$, kar se ujema s štirimi razpolovitvami.« -/
theorem primer_1_6 : (3 - 2 : ℝ) / 2 ^ 4 = 1 / 16 ∧ (1 / 16 : ℝ) = 0.0625 ∧ (bis G 2 3 4).2 - (bis G 2 3 4).1 = 0.0625 := by
  refine ⟨by norm_num, by norm_num, by rw [bl]; norm_num⟩

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-1-7
besedilo: »Odgovor: stranica opaža je med $2{,}6875\,\mathrm{dm}$ in $2{,}75\,\mathrm{dm}$. Sredina $2{,}71875\,\mathrm{dm}$ se od prave vrednosti razlikuje za največ $0{,}03125\,\mathrm{dm}$, torej za približno $3\,\mathrm{mm}$.« -/
theorem primer_1_7 (r : ℝ) (h : G r = 0) : 2.6875 < r ∧ r < 2.75 ∧ ((2.6875 : ℝ) + 2.75) / 2 = 2.71875 ∧ |2.71875 - r| ≤ 0.03125 ∧ |0.03125 * 100 - (3 : ℝ)| < 0.5 := by
  obtain ⟨a, b⟩ := Gz h
  refine ⟨by linarith, by linarith, by norm_num, ?_, by norm_num [abs_lt]⟩
  rw [abs_le]; constructor <;> linarith

example := primer_1_7 (primer_1_1.2.2.choose) primer_1_1.2.2.choose_spec.2

/-- Formula primera 2.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#formula-2
besedilo: »$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$, kjer je po pravilu za odvod produkta $f'(x) = (30-2x)^2 - 4x(30-2x) = (30-2x)(30-6x)$« -/
theorem formula_2 (x₀ : ℝ) (n : ℕ) : nw F D x₀ (n + 1) = nw F D x₀ n - F (nw F D x₀ n) / D (nw F D x₀ n) ∧
    ∀ x, HasDerivAt F ((30 - 2 * x) ^ 2 - 4 * x * (30 - 2 * x)) x ∧ (30 - 2 * x) ^ 2 - 4 * x * (30 - 2 * x) = (30 - 2 * x) * (30 - 6 * x) := by
  have e : ∀ x : ℝ, (30 - 2 * x) ^ 2 - 4 * x * (30 - 2 * x) = (30 - 2 * x) * (30 - 6 * x) := fun x => by ring
  exact ⟨rfl, fun x => ⟨by rw [e]; exact dF x, e x⟩⟩

/-- Primer 2, začetek.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-1
besedilo: »$f(1) = 1 \cdot 28^2 - 1000 = -216$ in $f'(1) = 28 \cdot 24 = 672$.« -/
theorem primer_2_1 : F 1 = 1 * 28 ^ 2 - 1000 ∧ F 1 = -216 ∧ D 1 = 28 * 24 ∧ D 1 = 672 := by norm_num [F, D]

/-- pomozno -/
theorem Fmon {x : ℝ} (h : x < 5) : 0 < D x := by unfold D; exact mul_pos (by linarith) (by linarith)

/-- Primer 2, prvi korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-2
besedilo: »$x_1 = 1 - \frac{-216}{672} \approx 1{,}3214$. Približek se je premaknil desno, ker je $f$ tam negativna in narašča.« -/
theorem primer_2_2 : nw F D 1 1 = 1 - -216 / 672 ∧ |nw F D 1 1 - 1.3214| < 0.00005 ∧ 1 < nw F D 1 1 ∧ F 1 < 0 ∧ 0 < D 1 := by
  rw [vb1]; norm_num [abs_lt, F, D]

/-- Primer 2, drugi korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-3
besedilo: »$f(x_1) \approx -11{,}03$ in $f'(x_1) \approx 603{,}8$, zato $x_2 \approx 1{,}3214 + 0{,}0183 = 1{,}3397$. Razlika $|x_2 - x_1| \approx 0{,}018$ je še prevelika.« -/
theorem primer_2_3 : |F (nw F D 1 1) - -11.03| < 0.005 ∧ |D (nw F D 1 1) - 603.8| < 0.05 ∧ |nw F D 1 2 - nw F D 1 1 - 0.0183| < 0.00005 ∧ (1.3214 + 0.0183 : ℝ) = 1.3397 ∧
    |nw F D 1 2 - 1.3397| < 0.00005 ∧ |(|nw F D 1 2 - nw F D 1 1| - 0.018)| < 0.0005 ∧ 0.001 < |nw F D 1 2 - nw F D 1 1| := by
  rw [vb1, vb2]; norm_num [abs_lt, F, D, abs_of_pos]

/-- Primer 2, tretji korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-4
besedilo: »$f(x_2) \approx -0{,}035$, zato $x_3 \approx 1{,}339746$. Razlika $|x_3 - x_2| \approx 0{,}00006 < 0{,}001$, ustavimo se.« -/
theorem primer_2_4 : |F (nw F D 1 2) - -0.035| < 0.0005 ∧ |nw F D 1 3 - 1.339746| < 0.0000005 ∧ |(|nw F D 1 3 - nw F D 1 2| - 0.00006)| < 0.000005 ∧ |nw F D 1 3 - nw F D 1 2| < 0.001 := by
  rw [vb2, vb3]; norm_num [abs_lt, F, abs_of_pos]

/-- Primer 2, preizkus.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-5
besedilo: »Preizkus: dno ima stranico $30 - 2 \cdot 1{,}34 = 27{,}32\,\mathrm{cm}$, prostornina je $1{,}34 \cdot 27{,}32^2 \approx 1000{,}2\,\mathrm{cm^3}$.« -/
theorem primer_2_5 : (30 - 2 * 1.34 : ℝ) = 27.32 ∧ |1.34 * 27.32 ^ 2 - (1000.2 : ℝ)| < 0.05 := by norm_num [abs_lt]

/-- Primer 2, odgovor (visoka škatla je druga rešitev z 0 < x < 15).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-2-6
besedilo: »Odgovor: kvadratke s stranico približno $1{,}34\,\mathrm{cm}$ izrežemo za plitvo škatlo. Enačba ima še rešitev $x = 10\,\mathrm{cm}$ (visoka ozka škatla, $10 \cdot 10^2 = 1000$); Newton jo najde, če začneš blizu nje.« -/
theorem primer_2_6 : (∀ x : ℝ, 0 < x → x < 15 → (F x = 0 ↔ x = 10 - 5 * √3 ∨ x = 10)) ∧ |10 - 5 * √3 - 1.34| < 0.005 ∧ (10 * 10 ^ 2 : ℝ) = 1000 ∧ F 10 = 0 ∧
    ∃ δ > 0, ∀ x₀, |x₀ - 10| < δ → Tendsto (nw F (deriv F) x₀) atTop (𝓝 10) := by
  have hs := s3
  refine ⟨fun x h0 h1 => ?_, by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num [F], ?_⟩
  · rw [F0]
    refine ⟨fun h => ?_, fun h => h.elim Or.inl fun h => Or.inr (Or.inl h)⟩
    rcases h with h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exfalso; linarith
  · obtain ⟨δ, hd, H⟩ := nwk (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])
    exact ⟨δ, hd, fun x hx => (H x hx).1⟩

example := primer_2_6.1 10 (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, x₀ = 5; tam je prostornina med 0 in 15 cm največja.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-1
besedilo: »Pri $x_0 = 5$: $f'(5) = 20 \cdot 0 = 0$. Delimo z nič, metoda se ustavi takoj. Tu ima škatla največjo prostornino ($2000\,\mathrm{cm^3}$), zato je tangenta vodoravna.« -/
theorem primer_3_1 : D 5 = 20 * 0 ∧ D 5 = 0 ∧ (5 * (30 - 2 * 5) ^ 2 : ℝ) = 2000 ∧ ∀ x : ℝ, 0 ≤ x → x ≤ 15 → x * (30 - 2 * x) ^ 2 ≤ 2000 := by
  refine ⟨by norm_num [D], by norm_num [D], by norm_num, fun x _ h1 => ?_⟩
  nlinarith [mul_nonneg (sq_nonneg (x - 5)) (show 0 ≤ 20 - x by linarith)]

example := primer_3_1.2.2.2 0 le_rfl (by norm_num)

/-- pomozno -/
theorem v61 : nw F D 6 1 = 398 / 27 := by norm_num [nw, F, D]

/-- pomozno -/
theorem v62 : |nw F D 6 2 - -18.1| < 0.05 := by
  rw [show nw F D 6 2 = nw F D 6 1 - F (nw F D 6 1) / D (nw F D 6 1) from rfl, v61]; norm_num [F, D, abs_lt]

/-- Primer 3, x₀ = 6.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-2
besedilo: »Pri $x_0 = 6$: $f(6) = 6 \cdot 18^2 - 1000 = 944$ in $f'(6) = 18 \cdot (-6) = -108$. Dobimo $x_1 = 6 + \frac{944}{108} \approx 14{,}74$, kar je skoraj na robu pločevine. Naslednji korak da $x_2 \approx -18{,}1$« -/
theorem primer_3_2 : F 6 = 6 * 18 ^ 2 - 1000 ∧ F 6 = 944 ∧ D 6 = 18 * (-6) ∧ D 6 = -108 ∧ nw F D 6 1 = 6 + 944 / 108 ∧ |nw F D 6 1 - 14.74| < 0.005 ∧ nw F D 6 1 < 15 ∧
    |nw F D 6 2 - -18.1| < 0.05 := by
  refine ⟨by norm_num [F], by norm_num [F], by norm_num [D], by norm_num [D], by rw [v61]; norm_num, by rw [v61]; norm_num [abs_lt], by rw [v61]; norm_num, v62⟩

/-- Primer 3, predznaka.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-3
besedilo: »Bisekcija: $f(0) = -1000 < 0$ in $f(5) = 1000 > 0$, zato je ničla v $[0;\ 5]$.« -/
theorem primer_3_3 : F 0 = -1000 ∧ F 5 = 1000 ∧ ∃ r ∈ Icc (0 : ℝ) 5, F r = 0 := by
  have h := s3
  exact ⟨by norm_num [F], by norm_num [F], 10 - 5 * √3, ⟨by linarith, by linarith⟩, (F0 _).mpr (Or.inl rfl)⟩

/-- pomozno -/
theorem dev (n : ℕ) : (5 : ℝ) / 2 ^ n < 0.01 ↔ 9 ≤ n := by
  rw [div_lt_iff₀ (by positivity)]
  constructor
  · intro h
    by_contra h1
    have : (2 : ℝ) ^ n ≤ 2 ^ 8 := pow_le_pow_right₀ (by norm_num) (by omega)
    norm_num at this h; linarith
  · intro h
    have : (2 : ℝ) ^ 9 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    norm_num at this ⊢; linarith

/-- Primer 3, število korakov bisekcije.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-4
besedilo: »Potrebujemo $\frac{5}{2^n} < 0{,}01$, torej $2^n > 500$. Ker je $2^8 = 256$ in $2^9 = 512$, je najmanjši $n = 9$, z dolžino $L_9 \approx 0{,}0098\,\mathrm{cm}$.« -/
theorem primer_3_4 : (∀ n : ℕ, (5 : ℝ) / 2 ^ n < 0.01 ↔ (2 : ℝ) ^ n > 500) ∧ 2 ^ 8 = 256 ∧ 2 ^ 9 = 512 ∧ (∀ n : ℕ, (5 : ℝ) / 2 ^ n < 0.01 ↔ 9 ≤ n) ∧ |5 / 2 ^ 9 - (0.0098 : ℝ)| < 0.00005 := by
  refine ⟨fun n => ?_, by norm_num, by norm_num, dev, by norm_num [abs_lt]⟩
  rw [div_lt_iff₀ (by positivity)]; constructor <;> intro h <;> linarith

/-- Primer 3, trije koraki bisekcije.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-5
besedilo: »Kombinacija, bisekcija: $f(2{,}5) = 562{,}5 > 0$, zato $[0;\ 2{,}5]$; $f(1{,}25) \approx -54{,}69 < 0$, zato $[1{,}25;\ 2{,}5]$; $f(1{,}875) \approx 292{,}0 > 0$, zato $[1{,}25;\ 1{,}875]$ s sredino $x_0 = 1{,}5625$.« -/
theorem primer_3_5 : F 2.5 = 562.5 ∧ bis F 0 5 1 = (0, 2.5) ∧ |F 1.25 - -54.69| < 0.005 ∧ bis F 0 5 2 = (1.25, 2.5) ∧ |F 1.875 - 292.0| < 0.05 ∧ bis F 0 5 3 = (1.25, 1.875) ∧
    sre F 0 5 3 = 1.5625 := by
  have a : bis F 0 5 1 = (0, 2.5) := korL (by norm_num) (by norm_num [F])
  have b : bis F 0 5 2 = (1.25, 2.5) := by
    rw [show bis F 0 5 2 = kor _ (bis F 0 5 1) from rfl, a]; exact korR (by norm_num) (by norm_num [F])
  have c : bis F 0 5 3 = (1.25, 1.875) := by
    rw [show bis F 0 5 3 = kor _ (bis F 0 5 2) from rfl, b]; exact korL (by norm_num) (by norm_num [F])
  refine ⟨by norm_num [F], a, by norm_num [F, abs_lt], b, by norm_num [F, abs_lt], c, ?_⟩
  unfold sre; rw [c]; norm_num

/-- Primer 3, prvi Newtonov korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-6
besedilo: »Na tem intervalu sta oba faktorja $30 - 2x$ in $30 - 6x$ pozitivna (ker je $x < 5$), zato je $f' > 0$ in tangenta ni nikjer vodoravna. Prvi korak: $f(1{,}5625) \approx 128{,}54$, $f'(1{,}5625) \approx 554{,}30$, $x_1 \approx 1{,}5625 - 0{,}2319 = 1{,}3306$.« -/
theorem primer_3_6 : (∀ x ∈ Icc (1.25 : ℝ) 1.875, 0 < 30 - 2 * x ∧ 0 < 30 - 6 * x ∧ x < 5 ∧ 0 < D x) ∧ |F 1.5625 - 128.54| < 0.005 ∧ |D 1.5625 - 554.30| < 0.005 ∧
    |F 1.5625 / D 1.5625 - 0.2319| < 0.00005 ∧ (1.5625 - 0.2319 : ℝ) = 1.3306 ∧ |nw F D 1.5625 1 - 1.3306| < 0.00005 := by
  refine ⟨fun x h => ⟨by linarith [h.2], by linarith [h.2], by linarith [h.2], Fmon (by linarith [h.2])⟩, ?_, ?_, ?_, by norm_num, ?_⟩
  · norm_num [F, abs_lt]
  · norm_num [D, abs_lt]
  · norm_num [F, D, abs_lt]
  · rw [vc1]; norm_num [abs_lt]

example := primer_3_6.1 1.5 (by norm_num)

/-- Primer 3, drugi Newtonov korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-7
besedilo: »$f(x_1) \approx -5{,}495$, $f'(x_1) \approx 601{,}9$, $x_2 \approx 1{,}33973$. Razlika $|x_2 - x_1| \approx 0{,}0091$ je še prevelika.« -/
theorem primer_3_7 : |F (nw F D 1.5625 1) - -5.495| < 0.0005 ∧ |D (nw F D 1.5625 1) - 601.9| < 0.05 ∧ |nw F D 1.5625 2 - 1.33973| < 0.000005 ∧
    |(|nw F D 1.5625 2 - nw F D 1.5625 1| - 0.0091)| < 0.00005 ∧ 0.001 < |nw F D 1.5625 2 - nw F D 1.5625 1| := by
  rw [vc1, vc2]; norm_num [abs_lt, F, D, abs_of_pos]

/-- Primer 3, tretji Newtonov korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-8
besedilo: »$f(x_2) \approx -0{,}0087$, $f'(x_2) \approx 600{,}0$, $x_3 \approx 1{,}339746$. Razlika $\approx 0{,}0000144 < 0{,}001$, ustavimo se po $3$ Newtonovih korakih.« -/
theorem primer_3_8 : |F (nw F D 1.5625 2) - -0.0087| < 0.00005 ∧ |D (nw F D 1.5625 2) - 600.0| < 0.05 ∧ |nw F D 1.5625 3 - 1.339746| < 0.0000005 ∧
    |(|nw F D 1.5625 3 - nw F D 1.5625 2| - 0.0000144)| < 0.0000001 ∧ |nw F D 1.5625 3 - nw F D 1.5625 2| < 0.001 := by
  rw [vc2, vc3]; norm_num [abs_lt, F, D, abs_of_pos]

/-- pomozno -/
theorem vce : |(|nw F D 1.5625 3 - (10 - 5 * √3)| - 3.6 * 10⁻¹ ^ 11)| < 0.05 * 10⁻¹ ^ 11 ∧ |(|nw F D 1.5625 2 - (10 - 5 * √3)| - 1.44 * 10⁻¹ ^ 5)| < 0.01 * 10⁻¹ ^ 5 := by
  have h1 : 1.7320508075688772 < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √3 < 1.7320508075688773 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  rw [vc2, vc3]
  constructor
  · exact abn (by linarith) (by linarith) (by linarith)
  · exact abn (by linarith) (by linarith) (by linarith)

/-- Primer 3, napaka; C je približno 0,173 in ocena se ujema z dejansko napako.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-9
besedilo: »Napaka: $x_3$ je mnogo bliže ničli kot $x_2$, zato je $e_2 \approx |x_3 - x_2| \approx 1{,}44 \cdot 10^{-5}$. Po kvadratični oceni je $e_3 \approx C e_2^2 \approx 0{,}173 \cdot (1{,}44 \cdot 10^{-5})^2 \approx 3{,}6 \cdot 10^{-11}\,\mathrm{cm}$.« -/
theorem primer_3_9 : |nw F D 1.5625 3 - (10 - 5 * √3)| < 10⁻¹ ^ 5 * |nw F D 1.5625 2 - (10 - 5 * √3)| ∧ |(|nw F D 1.5625 2 - (10 - 5 * √3)| - 1.44 * 10⁻¹ ^ 5)| < 0.01 * 10⁻¹ ^ 5 ∧
    |(|nw F D 1.5625 3 - nw F D 1.5625 2| - 1.44 * 10⁻¹ ^ 5)| < 0.01 * 10⁻¹ ^ 5 ∧ |(|iteratedDeriv 2 F (10 - 5 * √3) / (2 * deriv F (10 - 5 * √3))| - 0.173)| < 0.0005 ∧
    |0.173 * (1.44 * 10⁻¹ ^ 5) ^ 2 - (3.6 * 10⁻¹ ^ 11 : ℝ)| < 0.05 * 10⁻¹ ^ 11 ∧ |(|nw F D 1.5625 3 - (10 - 5 * √3)| - 3.6 * 10⁻¹ ^ 11)| < 0.05 * 10⁻¹ ^ 11 := by
  have h := vce
  have hs := s3
  refine ⟨?_, h.2, ?_, ?_, by norm_num [abs_lt], h.1⟩
  · have a := (abs_lt.mp h.1).2
    have b := (abs_lt.mp h.2).1
    norm_num at a b ⊢; linarith
  · rw [vc2, vc3]; norm_num [abs_lt, abs_of_pos]
  · have e : D (10 - 5 * √3) = 600 := by
      have : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
      unfold D; linear_combination 300 * this
    rw [d2F, (dF _).deriv, e]
    exact abn (by linarith) (by linarith) (by linarith)

/-- Primer 3, odgovor (drugi del).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-3-10
besedilo: »Sama bisekcija potrebuje $9$ korakov za $0{,}01\,\mathrm{cm}$. Kombinacija s $3$ koraki bisekcije in $3$ Newtonovimi da $x \approx 1{,}339746\,\mathrm{cm}$ z napako reda $10^{-11}\,\mathrm{cm}$« -/
theorem primer_3_10 : (∀ n : ℕ, (5 : ℝ) / 2 ^ n < 0.01 ↔ 9 ≤ n) ∧ sre F 0 5 3 = 1.5625 ∧ |nw F D 1.5625 3 - 1.339746| < 0.0000005 ∧ |nw F D 1.5625 3 - (10 - 5 * √3)| < 10⁻¹ ^ 10 := by
  refine ⟨dev, primer_3_5.2.2.2.2.2.2, primer_3_8.2.2.1, ?_⟩
  have := (abs_lt.mp vce.1).2
  norm_num at this ⊢; linarith

/-- Formula primera 3.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#formula-3
besedilo: »$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$, $\quad L_n = \dfrac{b-a}{2^n} < \varepsilon$« -/
theorem formula_3 (f f' : ℝ → ℝ) (x₀ a b ε : ℝ) (hab : a < b) (he : 0 < ε) (n : ℕ) : nw f f' x₀ (n + 1) = nw f f' x₀ n - f (nw f f' x₀ n) / f' (nw f f' x₀ n) ∧
    (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n ∧ ((b - a) / 2 ^ n < ε ↔ Real.logb 2 ((b - a) / ε) < n) :=
  ⟨rfl, bl f a b n, (stk (by linarith) he n).1.trans (stk (by linarith) he n).2⟩

example := formula_3 id id 1 0 1 1 one_pos one_pos 0

/-! ## Primer 4 in pogoste napake -/

/-- Formula primera 4.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#formula-4
besedilo: »$x_{n+1} = x_n - \dfrac{f(x_n)}{f'(x_n)}$ z $f'(x) = 3x^2$« -/
theorem formula_4 (x₀ : ℝ) (n : ℕ) : nw G (fun x => 3 * x ^ 2) x₀ (n + 1) = nw G (fun x => 3 * x ^ 2) x₀ n - G (nw G (fun x => 3 * x ^ 2) x₀ n) / (3 * nw G (fun x => 3 * x ^ 2) x₀ n ^ 2) ∧
    ∀ x, HasDerivAt G (3 * x ^ 2) x := ⟨rfl, dG⟩

/-- Primer 4, začetek.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-4-1
besedilo: »$f(3) = 27 - 20 = 7$ in $f'(3) = 3 \cdot 9 = 27$.« -/
theorem primer_4_1 : G 3 = 27 - 20 ∧ G 3 = 7 ∧ (3 * 3 ^ 2 : ℝ) = 3 * 9 ∧ (3 * 3 ^ 2 : ℝ) = 27 := by norm_num [G]

/-- pomozno -/
theorem g1 : nw G (fun x => 3 * x ^ 2) 3 1 = 74 / 27 := by norm_num [nw, G]

/-- pomozno -/
theorem g2 : nw G (fun x => 3 * x ^ 2) 3 2 = 74 / 27 - G (74 / 27) / (3 * (74 / 27) ^ 2) := by
  rw [show nw G (fun x => 3 * x ^ 2) 3 2 = nw G (fun x => 3 * x ^ 2) 3 1 - G (nw G (fun x => 3 * x ^ 2) 3 1) / (3 * nw G (fun x => 3 * x ^ 2) 3 1 ^ 2) from rfl, g1]

/-- Primer 4, x₁.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-4-2
besedilo: »$x_1 = 3 - \frac{7}{27} \approx 2{,}7407$.« -/
theorem primer_4_2 : nw G (fun x => 3 * x ^ 2) 3 1 = 3 - 7 / 27 ∧ |nw G (fun x => 3 * x ^ 2) 3 1 - 2.7407| < 0.00005 := by rw [g1]; norm_num [abs_lt]

/-- Primer 4, x₂ in napaka.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#primer-4-3
besedilo: »$f(x_1) \approx 0{,}5875$, $f'(x_1) \approx 22{,}535$, zato $x_2 = x_1 - \frac{f(x_1)}{f'(x_1)} \approx 2{,}7147\,\mathrm{dm}$. Prava vrednost je $2{,}7144\,\mathrm{dm}$: po dveh korakih Newtona je napaka $0{,}0003\,\mathrm{dm}$, po štirih korakih bisekcije pa je bila meja napake $0{,}03\,\mathrm{dm}$.« -/
theorem primer_4_3 (r : ℝ) (h : G r = 0) : |G (nw G (fun x => 3 * x ^ 2) 3 1) - 0.5875| < 0.00005 ∧ |3 * nw G (fun x => 3 * x ^ 2) 3 1 ^ 2 - 22.535| < 0.0005 ∧
    |nw G (fun x => 3 * x ^ 2) 3 2 - 2.7147| < 0.00005 ∧ |r - 2.7144| < 0.00005 ∧ |(|nw G (fun x => 3 * x ^ 2) 3 2 - r| - 0.0003)| < 0.00005 ∧
    |(2.75 - 2.6875) / 2 - (0.03 : ℝ)| < 0.005 := by
  obtain ⟨a, b⟩ := Gz h
  have e : nw G (fun x => 3 * x ^ 2) 3 2 = 301027 / 110889 := by rw [g2]; norm_num [G]
  rw [e, g1]
  refine ⟨by norm_num [G, abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith, ?_, by norm_num [abs_lt]⟩
  exact abp (by linarith) (by linarith) (by linarith)

example := primer_4_3 (primer_1_1.2.2.choose) primer_1_1.2.2.choose_spec.2

/-- Bisekcija mora obdržati polovico z menjavo predznaka.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#napaka-polovica
besedilo: »Ničla pa je tam, kjer se predznak **zamenja**, torej v $[c;\ b]$.« -/
theorem napaka_polovica (f : ℝ → ℝ) (a b c : ℝ) (_hac : a < c) (hcb : c < b) (hf : ContinuousOn f (Icc a b)) (_ha : f a < 0) (hc : f c < 0) (hb : 0 < f b) :
    ∃ r ∈ Icc c b, f r = 0 := by
  obtain ⟨r, h, h0⟩ := bol hcb (hf.mono (Icc_subset_Icc_left _hac.le)) (mul_neg_of_neg_of_pos hc hb)
  exact ⟨r, ⟨h.1.le, h.2.le⟩, h0⟩

example := napaka_polovica id (-2) 1 (-1) (by norm_num) (by norm_num) continuousOn_id (by norm_num) (by norm_num) (by norm_num)

/-- Enak predznak, a dve ničli.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#napaka-enak-predznak
besedilo: »Za $x^2 - 2$ na $[-2;\ 2]$ je $f(-2) = f(2) = 2$, ničli pa sta dve.« -/
theorem napaka_enak_predznak : (-2 : ℝ) ^ 2 - 2 = 2 ∧ (2 : ℝ) ^ 2 - 2 = 2 ∧ (∀ x : ℝ, x ^ 2 - 2 = 0 ↔ x = √2 ∨ x = -√2) ∧ √2 ∈ Icc (-2 : ℝ) 2 ∧ -√2 ∈ Icc (-2 : ℝ) 2 ∧ √2 ≠ -√2 := by
  have h := s2
  refine ⟨by norm_num, by norm_num, fun x => ?_, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, fun e => by linarith⟩
  rw [sub_eq_zero, ← sq_eq_sq_iff_eq_or_eq_neg, Real.sq_sqrt (by norm_num)]

/-- pomozno -/
theorem v6k : Tendsto (nw F D 6) atTop (𝓝 (10 - 5 * √3)) := by
  refine (tendsto_add_atTop_iff_nat 2).mp (levk (x := fun n => nw F D 6 (n + 2)) ?_ fun n => rfl)
  have h := s3
  have := (abs_lt.mp v62).2
  show nw F D 6 2 < _
  linarith

/-- Newton iz x₀ = 6 skoči k −18 in konvergira k bolj oddaljeni ničli.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#napaka-najblizja
besedilo: »Iz $x_0 = 6$ so približki odskočili do $-18$ in končali pri bolj oddaljeni ničli $1{,}34$, iz $x_0 = 5$ smo delili z nič.« -/
theorem napaka_najblizja : |nw F D 6 2 - -18| < 0.5 ∧ Tendsto (nw F D 6) atTop (𝓝 (10 - 5 * √3)) ∧ |10 - 5 * √3 - 1.34| < 0.005 ∧ |6 - (10 : ℝ)| < |6 - (10 - 5 * √3)| ∧ D 5 = 0 := by
  have h := s3
  have k := abs_lt.mp v62
  refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], v6k, by rw [abs_lt]; constructor <;> linarith, ?_, by norm_num [D]⟩
  rw [abs_of_neg (by norm_num), abs_of_pos (by linarith)]; linarith

/-- Pozabljeno pravilo za produkt.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#napaka-odvod
besedilo: »Pri $x(30-2x)^2$ kdo zapiše $f'(x) = 2(30-2x)$ in pozabi pravilo za produkt« -/
theorem napaka_odvod : (∀ x, HasDerivAt (fun x : ℝ => x * (30 - 2 * x) ^ 2) ((30 - 2 * x) * (30 - 6 * x)) x) ∧ ((30 - 2 * 1) * (30 - 6 * 1) : ℝ) ≠ 2 * (30 - 2 * 1) := by
  refine ⟨fun x => ?_, by norm_num⟩
  have := (dF x).add_const 1000
  unfold F D at this; simpa using this

/-! ## Povzetek in izpit -/

/-- Povzetek: bisekcija.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#povzetek-bisekcija
besedilo: »$L_n = \frac{b-a}{2^n}$. Konvergira vedno (za zvezno $f$), linearno s $q = \frac{1}{2}$« -/
theorem povzetek_bisekcija (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) :
    (∀ n, (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n) ∧ (∃ r ∈ Icc a b, f r = 0 ∧ Tendsto (sre f a b) atTop (𝓝 r)) ∧
    ∀ n : ℕ, (b - a) / 2 ^ (n + 1) = 1 / 2 * ((b - a) / 2 ^ n) := by
  obtain ⟨r, h1, h2, -, -, -, h3, -⟩ := bk hab hf h
  exact ⟨bl f a b, ⟨r, h1, h2, h3⟩, fun n => by rw [pow_succ]; field_simp⟩

example := povzetek_bisekcija id (-1) 1 (by norm_num) continuousOn_id (by norm_num)

/-- Povzetek: Newton odpove pri f'(xₙ) = 0 (škatla, x₀ = 5) ali slabem začetku (x₀ = 6).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#povzetek-odpove
besedilo: »Newton lahko odpove: $f'(x_n) = 0$ ali slab začetek« -/
theorem povzetek_odpove : D (nw F D 5 0) = 0 ∧ F (nw F D 5 0) ≠ 0 ∧ |nw F D 6 2 - -18| < 0.5 := ⟨by norm_num [D, nw], by norm_num [F, nw], napaka_najblizja.1⟩

/-- Izpit: Bolzanov izrek; protiprimera za oba pogoja.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#izpit-bolzano
besedilo: »Bolzanov izrek s pogoji (zvezna $f$ na $[a;\ b]$, $f(a)\,f(b) < 0$) in zakaj sta pogoja nujna;« -/
theorem izpit_bolzano : (∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Icc a b) → f a * f b < 0 → ∃ r ∈ Ioo a b, f r = 0) ∧
    (∃ f : ℝ → ℝ, f (-1) * f 1 < 0 ∧ ∀ x, f x ≠ 0) ∧ ∃ f : ℝ → ℝ, ContinuousOn f (Icc (-1) 1) ∧ ∀ x, f x ≠ 0 :=
  ⟨fun _ _ _ => bol, ⟨fun x => if x = 0 then 1 else 1 / x, pp.2.1, pp.1⟩, fun x => x ^ 2 + 1, by fun_prop, fun x => by positivity⟩

example := izpit_bolzano.1 id (-1) 1 (by norm_num) continuousOn_id (by norm_num)

/-- Izpit: ocena in število korakov.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#izpit-bisekcija
besedilo: »izrek o konvergenci bisekcije z dokazom (ugnezdeni intervali), oceno $|c_n - r| \le \frac{b-a}{2^{n+1}}$ in število korakov $n > \log_2 \frac{b-a}{\varepsilon}$;« -/
theorem izpit_bisekcija (f : ℝ → ℝ) (a b ε : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) (he : 0 < ε) :
    (∃ r ∈ Icc a b, f r = 0 ∧ Tendsto (sre f a b) atTop (𝓝 r) ∧ ∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ (n + 1)) ∧
    ∀ n : ℕ, (bis f a b n).2 - (bis f a b n).1 < ε ↔ n > Real.logb 2 ((b - a) / ε) := by
  refine ⟨(bisekcija_izrek f a b hab hf h).2, fun n => ?_⟩
  rw [bl]; exact (stk (by linarith) he n).1.trans (stk (by linarith) he n).2

example := izpit_bisekcija id (-1) 1 1 (by norm_num) continuousOn_id (by norm_num) one_pos

/-- Izpit: lokalna kvadratična konvergenca.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#izpit-newton
besedilo: »izrek o lokalni kvadratični konvergenci Newtonove metode s pogoji ($f$ dvakrat zvezno odvedljiva, $f'(r) \ne 0$, $x_0$ dovolj blizu $r$) in dokaz s Taylorjevo formulo;« -/
theorem izpit_newton (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧ ((∀ n, nw f (deriv f) x₀ n ≠ r) →
      Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := nwk h h0 h1

example := izpit_newton F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])

/-! ## Naloga 1 -/

/-- pomozno -/
theorem Hz : ∃ r ∈ Ioo (2 : ℝ) 3, H r = 0 := bol (by norm_num) (by unfold H; fun_prop) (by norm_num [H])

/-- pomozno -/
theorem Hm {x y : ℝ} (hx : 2 ≤ x) (hxy : x < y) : H x < H y := by
  unfold H
  have : 0 < (y - x) * (y ^ 2 + x * y + x ^ 2 - 2) := mul_pos (by linarith) (by nlinarith)
  nlinarith

/-- pomozno -/
theorem Hu {r s : ℝ} (hr : 2 ≤ r) (hs : 2 ≤ s) (h1 : H r = 0) (h2 : H s = 0) : r = s := by
  rcases lt_trichotomy r s with h | h | h
  · linarith [Hm hr h]
  · exact h
  · linarith [Hm hs h]

/-- Naloga 1 (a), obstoj.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-1
besedilo: »(a) $f(x) = x^3 - 2x - 5$ je zvezna, $f(2) = -1 < 0$ in $f(3) = 16 > 0$, zato ima po Bolzanovem izreku ničlo v $(2;\ 3)$.« -/
theorem naloga_1_1 : Continuous H ∧ H 2 = -1 ∧ H 3 = 16 ∧ ∃ r ∈ Ioo (2 : ℝ) 3, H r = 0 := ⟨by unfold H; fun_prop, by norm_num [H], by norm_num [H], Hz⟩

/-- Naloga 1 (a), enoličnost.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-2
besedilo: »$f'(x) = 3x^2 - 2 \ge 3 \cdot 4 - 2 = 10 > 0$ na $[2;\ 3]$, zato je $f$ tam strogo naraščajoča in ničla je ena sama.« -/
theorem naloga_1_2 : (∀ x, HasDerivAt H (3 * x ^ 2 - 2) x) ∧ (∀ x ∈ Icc (2 : ℝ) 3, 3 * 4 - 2 ≤ 3 * x ^ 2 - 2) ∧ (3 * 4 - 2 : ℝ) = 10 ∧ StrictMonoOn H (Icc 2 3) ∧
    ∃! r, r ∈ Icc (2 : ℝ) 3 ∧ H r = 0 := by
  refine ⟨dH, fun x h => by nlinarith [h.1], by norm_num, fun x hx y _ h => Hm hx.1 h, ?_⟩
  obtain ⟨r, h, h0⟩ := Hz
  exact ⟨r, ⟨⟨h.1.le, h.2.le⟩, h0⟩, fun s hs => Hu hs.1.1 h.1.le hs.2 h0⟩

example := naloga_1_2.2.1 2 (by norm_num)

/-- pomozno -/
theorem dvajset (n : ℕ) : (10 : ℝ) ^ 6 < 2 ^ n ↔ 20 ≤ n := by
  constructor
  · intro h
    by_contra h1
    have : (2 : ℝ) ^ n ≤ 2 ^ 19 := pow_le_pow_right₀ (by norm_num) (by omega)
    norm_num at this h; linarith
  · intro h
    have : (2 : ℝ) ^ 20 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    norm_num at this ⊢; linarith

/-- Naloga 1 (b).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-3
besedilo: »(b) Po izreku o bisekciji je $|c_n - r| \le \frac{1}{2^{n+1}}$. Potrebujemo $2^{n+1} > 10^6$. Ker je $2^{19} = 524288$ in $2^{20} = 1048576$, je $n + 1 = 20$, torej zadošča $19$ korakov.« -/
theorem naloga_1_3 : (∃ r ∈ Icc (2 : ℝ) 3, H r = 0 ∧ ∀ n, |sre H 2 3 n - r| ≤ 1 / 2 ^ (n + 1)) ∧ (∀ n : ℕ, (1 : ℝ) / 2 ^ (n + 1) < 10⁻¹ ^ 6 ↔ 2 ^ (n + 1) > (10 : ℝ) ^ 6) ∧
    2 ^ 19 = 524288 ∧ 2 ^ 20 = 1048576 ∧ ∀ n : ℕ, (1 : ℝ) / 2 ^ (n + 1) < 10⁻¹ ^ 6 ↔ 19 ≤ n := by
  have e : ∀ n : ℕ, (1 : ℝ) / 2 ^ (n + 1) < 10⁻¹ ^ 6 ↔ 2 ^ (n + 1) > (10 : ℝ) ^ 6 := fun n => by
    rw [inv_pow, one_div, inv_lt_inv₀ (by positivity) (by positivity)]
  refine ⟨?_, e, by norm_num, by norm_num, fun n => by rw [e, gt_iff_lt, dvajset]; omega⟩
  obtain ⟨r, h1, h2, -, -, -, -, h3⟩ := bk (f := H) (a := 2) (b := 3) (by norm_num) (by unfold H; fun_prop) (by norm_num [H])
  exact ⟨r, h1, h2, fun n => by have := h3 n; norm_num at this ⊢; exact this⟩

/-- Newtonovi približki naloge 1. -/
noncomputable def hn (n : ℕ) : ℝ := nw H (fun x => 3 * x ^ 2 - 2) 2 n

/-- pomozno -/
theorem hs (n : ℕ) : hn (n + 1) = hn n - H (hn n) / (3 * hn n ^ 2 - 2) := by rfl

/-- pomozno -/
theorem h1 : hn 1 = 2.1 := by rw [hs, show hn 0 = 2 from rfl]; norm_num [H]

/-- pomozno -/
theorem h2 : hn 2 = 11761 / 5615 := by rw [hs, h1]; norm_num [H]

/-- pomozno -/
theorem h3 : hn 3 = 4138744325037 / 1975957316495 := by rw [hs, h2]; norm_num [H]

/-- Naloga 1 (c), prvi korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-4
besedilo: »(c) Predpis: $x_{n+1} = x_n - \frac{x_n^3 - 2x_n - 5}{3x_n^2 - 2}$. Iz $x_0 = 2$: $f(2) = -1$, $f'(2) = 10$, $x_1 = 2 + 0{,}1 = 2{,}1$.« -/
theorem naloga_1_4 : (∀ n, hn (n + 1) = hn n - (hn n ^ 3 - 2 * hn n - 5) / (3 * hn n ^ 2 - 2)) ∧ hn 0 = 2 ∧ H 2 = -1 ∧ (3 * 2 ^ 2 - 2 : ℝ) = 10 ∧ hn 1 = 2 + 0.1 ∧ hn 1 = 2.1 :=
  ⟨hs, rfl, by norm_num [H], by norm_num, by rw [h1]; norm_num, h1⟩

/-- Naloga 1 (c), drugi korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-5
besedilo: »$f(2{,}1) = 9{,}261 - 4{,}2 - 5 = 0{,}061$, $f'(2{,}1) = 11{,}23$, $x_2 \approx 2{,}1 - 0{,}005432 = 2{,}094568$.« -/
theorem naloga_1_5 : H 2.1 = 9.261 - 4.2 - 5 ∧ H 2.1 = 0.061 ∧ (3 * 2.1 ^ 2 - 2 : ℝ) = 11.23 ∧ |0.061 / 11.23 - (0.005432 : ℝ)| < 0.0000005 ∧ (2.1 - 0.005432 : ℝ) = 2.094568 ∧
    |hn 2 - 2.094568| < 0.0000005 := by rw [h2]; norm_num [H, abs_lt]

/-- Naloga 1 (c), tretji korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-6
besedilo: »$f(x_2) \approx 1{,}857 \cdot 10^{-4}$, $f'(x_2) \approx 11{,}1616$, $x_3 \approx 2{,}094568 - 0{,}0000166 \approx 2{,}0945515$.« -/
theorem naloga_1_6 : |H (hn 2) - 1.857 * 10⁻¹ ^ 4| < 0.0005 * 10⁻¹ ^ 4 ∧ |3 * hn 2 ^ 2 - 2 - 11.1616| < 0.00005 ∧ |H (hn 2) / (3 * hn 2 ^ 2 - 2) - 0.0000166| < 0.00000005 ∧
    |2.094568 - 0.0000166 - (2.0945515 : ℝ)| < 0.0000005 ∧ |hn 3 - 2.0945515| < 0.00000005 := by rw [h2, h3]; norm_num [H, abs_lt]

/-- pomozno -/
theorem Hk {r x : ℝ} (hr : r ∈ Icc (2 : ℝ) 3) (h0 : H r = 0) (hx : x ∈ Icc (2 : ℝ) 3) : |x - H x / (3 * x ^ 2 - 2) - r| ≤ 0.9 * |x - r| ^ 2 := by
  have p : 10 ≤ 3 * x ^ 2 - 2 := by nlinarith [hx.1]
  have p' : 0 < 3 * x ^ 2 - 2 := by linarith
  have e : x - H x / (3 * x ^ 2 - 2) - r = (2 * x + r) / (3 * x ^ 2 - 2) * (x - r) ^ 2 := by
    have pn := p'.ne'
    unfold H at h0 ⊢
    rw [eq_comm, div_mul_eq_mul_div, div_eq_iff pn, sub_mul, sub_mul, div_mul_cancel₀ _ pn]
    linear_combination h0
  rw [e, abs_mul, abs_of_pos (div_pos (by linarith [hx.1, hr.1]) p'), sq_abs, abs_of_nonneg (sq_nonneg _)]
  refine mul_le_mul_of_nonneg_right ?_ (sq_nonneg _)
  rw [div_le_iff₀ p']; linarith [hx.2, hr.2]

/-- pomozno -/
theorem hI : hn 0 ∈ Icc (2 : ℝ) 3 ∧ hn 1 ∈ Icc (2 : ℝ) 3 ∧ hn 2 ∈ Icc (2 : ℝ) 3 ∧ hn 3 ∈ Icc (2 : ℝ) 3 := by
  rw [show hn 0 = 2 from rfl, h1, h2, h3]; norm_num

/-- Naloga 1 (d), konstanta K.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-7
besedilo: »(d) $f''(x) = 6x$, zato je $M_2 = 18$; $f'$ na $[2;\ 3]$ narašča, zato $m_1 = f'(2) = 10$ in $K = \frac{18}{20} = 0{,}9$. Vsi približki ležijo v $[2;\ 3]$, zato ocena velja na vsakem koraku.« -/
theorem naloga_1_7 : (∀ x, HasDerivAt (fun x : ℝ => 3 * x ^ 2 - 2) (6 * x) x) ∧ IsGreatest ((fun x : ℝ => |6 * x|) '' Icc 2 3) 18 ∧ MonotoneOn (fun x : ℝ => 3 * x ^ 2 - 2) (Icc 2 3) ∧
    IsLeast ((fun x : ℝ => |3 * x ^ 2 - 2|) '' Icc 2 3) 10 ∧ (18 / (2 * 10) : ℝ) = 18 / 20 ∧ (18 / 20 : ℝ) = 0.9 ∧
    (hn 0 ∈ Icc (2 : ℝ) 3 ∧ hn 1 ∈ Icc (2 : ℝ) 3 ∧ hn 2 ∈ Icc (2 : ℝ) 3 ∧ hn 3 ∈ Icc (2 : ℝ) 3) ∧
    ∀ r ∈ Icc (2 : ℝ) 3, H r = 0 → ∀ x ∈ Icc (2 : ℝ) 3, |x - H x / (3 * x ^ 2 - 2) - r| ≤ 0.9 * |x - r| ^ 2 := by
  refine ⟨fun x => ?_, ⟨⟨3, by norm_num, by norm_num⟩, ?_⟩, fun x hx y _ h => ?_, ⟨⟨2, by norm_num, by norm_num⟩, ?_⟩, by norm_num, by norm_num, hI, fun r hr h0 x hx => Hk hr h0 hx⟩
  · refine (((hasDerivAt_pow 2 x).const_mul 3).sub_const 2).congr_deriv ?_
    norm_num; ring
  · rintro _ ⟨x, hx, rfl⟩
    show |6 * x| ≤ 18
    rw [abs_le]; constructor <;> linarith [hx.1, hx.2]
  · show 3 * x ^ 2 - 2 ≤ 3 * y ^ 2 - 2
    nlinarith [hx.1]
  · rintro _ ⟨x, hx, rfl⟩
    exact le_trans (by nlinarith [hx.1]) (le_abs_self _)

example := naloga_1_7.2.2.2.2.2.2.2 Hz.choose ⟨Hz.choose_spec.1.1.le, Hz.choose_spec.1.2.le⟩ Hz.choose_spec.2 2 (by norm_num)

/-- pomozno -/
theorem He {r : ℝ} (hr : r ∈ Icc (2 : ℝ) 3) (h0 : H r = 0) : r ∈ Ioo (2 : ℝ) 2.1 ∧ |hn 0 - r| < 0.1 ∧ |hn 1 - r| ≤ 0.9 * 0.1 ^ 2 ∧ |hn 2 - r| ≤ 0.9 * 0.009 ^ 2 ∧
    |hn 3 - r| ≤ 0.9 * (7.29 * 10⁻¹ ^ 5) ^ 2 := by
  have a : r ∈ Ioo (2 : ℝ) 2.1 := by
    constructor
    · refine lt_of_le_of_ne hr.1 fun e => ?_
      rw [← e] at h0; norm_num [H] at h0
    · by_contra hc
      push Not at hc
      rcases hc.eq_or_lt with e | e
      · rw [← e] at h0; norm_num [H] at h0
      · have := Hm (by norm_num) e
        rw [h0] at this; norm_num [H] at this
  have b0 : |hn 0 - r| < 0.1 := by rw [show hn 0 = 2 from rfl, abs_lt]; constructor <;> linarith [a.1, a.2]
  have sq : ∀ {u v : ℝ}, |u| ≤ v → 0.9 * |u| ^ 2 ≤ 0.9 * v ^ 2 := fun {u v} h => mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg u) h 2) (by norm_num)
  have b1 : |hn 1 - r| ≤ 0.9 * 0.1 ^ 2 := (Hk hr h0 hI.1).trans (sq b0.le)
  have b2 : |hn 2 - r| ≤ 0.9 * 0.009 ^ 2 := (Hk hr h0 hI.2.1).trans (sq (b1.trans (by norm_num)))
  exact ⟨a, b0, b1, b2, (Hk hr h0 hI.2.2.1).trans (sq (b2.trans (by norm_num)))⟩

/-- Naloga 1 (d), ocene napak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-8
besedilo: »Ker je $f(2) < 0 < f(2{,}1)$, je $r \in (2;\ 2{,}1)$ in $e_0 < 0{,}1$. Sledi $e_1 \le 0{,}9 \cdot 0{,}1^2 = 0{,}009$, $e_2 \le 0{,}9 \cdot 0{,}009^2 \approx 7{,}29 \cdot 10^{-5}$ in $e_3 \le 0{,}9 \cdot (7{,}29 \cdot 10^{-5})^2 \approx 4{,}8 \cdot 10^{-9} < 10^{-8}$.« -/
theorem naloga_1_8 (r : ℝ) (hr : r ∈ Icc (2 : ℝ) 3) (h0 : H r = 0) : H 2 < 0 ∧ 0 < H 2.1 ∧ r ∈ Ioo (2 : ℝ) 2.1 ∧ |hn 0 - r| < 0.1 ∧ |hn 1 - r| ≤ 0.9 * 0.1 ^ 2 ∧ (0.9 * 0.1 ^ 2 : ℝ) = 0.009 ∧
    |hn 2 - r| ≤ 0.9 * 0.009 ^ 2 ∧ (0.9 * 0.009 ^ 2 : ℝ) = 7.29 * 10⁻¹ ^ 5 ∧ |hn 3 - r| ≤ 0.9 * (7.29 * 10⁻¹ ^ 5) ^ 2 ∧
    |0.9 * (7.29 * 10⁻¹ ^ 5) ^ 2 - (4.8 * 10⁻¹ ^ 9 : ℝ)| < 0.05 * 10⁻¹ ^ 9 ∧ (0.9 * (7.29 * 10⁻¹ ^ 5) ^ 2 : ℝ) < 10⁻¹ ^ 8 := by
  obtain ⟨a, b, c, d, e⟩ := He hr h0
  exact ⟨by norm_num [H], by norm_num [H], a, b, c, by norm_num, d, by norm_num, e, by norm_num [abs_lt], by norm_num⟩

example := naloga_1_8 Hz.choose ⟨Hz.choose_spec.1.1.le, Hz.choose_spec.1.2.le⟩ Hz.choose_spec.2

/-- Naloga 1, odgovor.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-1-9
besedilo: »Odgovor: rešitev na $[2;\ 3]$ je natanko ena. Bisekcija potrebuje $19$ korakov, Newton pa po treh korakih da $x_3 \approx 2{,}0945515$ z zagotovljeno napako pod $10^{-8}$ (dejanska napaka je okoli $1{,}6 \cdot 10^{-10}$).« -/
theorem naloga_1_9 : (∃! r, r ∈ Icc (2 : ℝ) 3 ∧ H r = 0) ∧ (∀ n : ℕ, (1 : ℝ) / 2 ^ (n + 1) < 10⁻¹ ^ 6 ↔ 19 ≤ n) ∧ |hn 3 - 2.0945515| < 0.00000005 ∧
    ∀ r ∈ Icc (2 : ℝ) 3, H r = 0 → |hn 3 - r| < 10⁻¹ ^ 8 ∧ |(|hn 3 - r| - 1.6 * 10⁻¹ ^ 10)| < 0.05 * 10⁻¹ ^ 10 := by
  refine ⟨naloga_1_2.2.2.2.2, naloga_1_3.2.2.2.2, naloga_1_6.2.2.2.2, fun r hr h0 => ⟨(He hr h0).2.2.2.2.trans_lt (by norm_num), ?_⟩⟩
  have lo : 2.0945514815423 < r := by
    by_contra hc
    push Not at hc
    have : H 2.0945514815423 < 0 := by norm_num [H]
    rcases hc.eq_or_lt with e | e
    · rw [e] at h0; linarith
    · linarith [Hm hr.1 e]
  have hi : r < 2.0945514815424 := by
    by_contra hc
    push Not at hc
    have : 0 < H 2.0945514815424 := by norm_num [H]
    rcases hc.eq_or_lt with e | e
    · rw [← e] at h0; linarith
    · linarith [Hm (by norm_num) e]
  rw [h3]
  exact abp (by linarith) (by linarith) (by linarith)

example := naloga_1_9.2.2.2 Hz.choose ⟨Hz.choose_spec.1.1.le, Hz.choose_spec.1.2.le⟩ Hz.choose_spec.2

/-! ## Naloga 2 -/

/-- Naloga 2, izrek.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-1
besedilo: »Izrek: naj bo $f$ dvakrat zvezno odvedljiva v okolici ničle $r$ in $f'(r) \ne 0$. Potem obstaja $\delta > 0$, da za vsak $x_0$ z $|x_0 - r| < \delta$ Newtonovo zaporedje konvergira k $r$; če noben približek ni enak $r$, gre $\frac{e_{n+1}}{e_n^2}$ proti $\left|\frac{f''(r)}{2 f'(r)}\right|$.« -/
theorem naloga_2_1 (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧ ((∀ n, nw f (deriv f) x₀ n ≠ r) →
      Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := nwk h h0 h1

example := naloga_2_1 F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])

/-- Naloga 2, Taylorjeva formula.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-2
besedilo: »Taylorjeva formula okoli $x_n$, izračunana v $r$: $0 = f(x_n) + f'(x_n)(r - x_n) + \frac{1}{2} f''(\xi_n)(r - x_n)^2$ z $\xi_n$ med $x_n$ in $r$.« -/
theorem naloga_2_2 (f : ℝ → ℝ) (r x : ℝ) (h : ∀ t ∈ uIcc x r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) :
    ∃ ξ ∈ uIcc x r, 0 = f x + deriv f x * (r - x) + 1 / 2 * iteratedDeriv 2 f ξ * (r - x) ^ 2 := tay h h0

example := naloga_2_2 F 10 9 (fun t _ => cF2 t) (by norm_num [F])

/-- Naloga 2, enačba za napako.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-3
besedilo: »Deljenje z $f'(x_n)$ in predpis za $x_{n+1}$ dasta $x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}(x_n - r)^2$.« -/
theorem naloga_2_3 (f : ℝ → ℝ) (r x : ℝ) (h : ∀ t ∈ uIcc x r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) (h1 : deriv f x ≠ 0) :
    ∃ ξ ∈ uIcc x r, x - f x / deriv f x - r = iteratedDeriv 2 f ξ / (2 * deriv f x) * (x - r) ^ 2 := enk h h0 h1

example := naloga_2_3 F 10 9 (fun t _ => cF2 t) (by norm_num [F]) (by rw [(dF 9).deriv]; norm_num [D])

/-- Naloga 2, ocene na I.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-4
besedilo: »Zaradi zveznosti in $f'(r) \ne 0$ je na $I = [r - \delta;\ r + \delta]$ $|f'| \ge m_1 > 0$ in $|f''| \le M_2$, zato je $e_{n+1} \le K e_n^2$ s $K = \frac{M_2}{2 m_1}$. Izberemo $\delta$ s $K\delta < 1$; tedaj je $e_{n+1} \le K\delta \cdot e_n$, približki ostanejo v $I$ in $e_n \le (K\delta)^n e_0 \to 0$.« -/
theorem naloga_2_4 (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∃ m > 0, ∃ M ≥ 0, M / (2 * m) * δ < 1 ∧
    (∀ t ∈ Icc (r - δ) (r + δ), m ≤ |deriv f t| ∧ |iteratedDeriv 2 f t| ≤ M) ∧
    (∀ x ∈ Icc (r - δ) (r + δ), |x - f x / deriv f x - r| ≤ M / (2 * m) * |x - r| ^ 2 ∧ |x - f x / deriv f x - r| ≤ M / (2 * m) * δ * |x - r| ∧
      (x ≠ r → |x - f x / deriv f x - r| < |x - r|) ∧ x - f x / deriv f x ∈ Icc (r - δ) (r + δ)) ∧
    (∀ x₀ ∈ Icc (r - δ) (r + δ), ∀ n, |nw f (deriv f) x₀ n - r| ≤ (M / (2 * m) * δ) ^ n * |x₀ - r|) ∧ Tendsto (fun n => (M / (2 * m) * δ) ^ n) atTop (𝓝 0) := by
  obtain ⟨δ, hd, m, hm, M, hM, hK, H1, H2, H3⟩ := ocI h h0 h1
  exact ⟨δ, hd, m, hm, M, hM, hK, H1, H2, H3, tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hK⟩

example := naloga_2_4 F 10 (cF2 10) (by norm_num [F]) (by rw [(dF 10).deriv]; norm_num [D])

/-- Naloga 2, limita količnika napak: ξₙ → r in zato pri eₙ ≠ 0 količnik konvergira.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-5
besedilo: »Ko $x_n \to r$, gre tudi $\xi_n \to r$, zato pri $e_n \ne 0$ gre $\frac{e_{n+1}}{e_n^2}$ proti $\left|\frac{f''(r)}{2 f'(r)}\right|$.« -/
theorem naloga_2_5 (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h1 : deriv f r ≠ 0) (x ξ : ℕ → ℝ) (hx : Tendsto x atTop (𝓝 r))
    (hξ : ∀ n, ξ n ∈ uIcc (x n) r) (hk : ∀ n, x (n + 1) - r = iteratedDeriv 2 f (ξ n) / (2 * deriv f (x n)) * (x n - r) ^ 2) :
    Tendsto ξ atTop (𝓝 r) ∧ ((∀ n, |x n - r| ≠ 0) →
      Tendsto (fun n => |x (n + 1) - r| / |x n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := by
  have tx : Tendsto ξ atTop (𝓝 r) := by
    refine tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _) (fun n => ?_) (tendsto_iff_norm_sub_tendsto_zero.mp hx))
    have := hξ n
    rw [uIcc_comm] at this
    exact abs_sub_left_of_mem_uIcc this
  refine ⟨tx, fun hne => ?_⟩
  obtain ⟨c1, c2⟩ := cdd h
  have l := ((c2.tendsto.comp tx).div ((c1.tendsto.comp hx).const_mul 2) (mul_ne_zero two_ne_zero h1)).abs
  refine l.congr fun n => ?_
  rw [hk n, abs_mul, abs_pow, mul_div_cancel_right₀ _ (pow_ne_zero 2 (hne n))]; rfl

/-- Pomožno: Newtonovi približki za x² − 1 iz x₀ = 2 so večji od 1, odmik pa se vsaj razpolovi (priča za limito količnika napak).
pomozno -/
theorem pri1 (n : ℕ) : 1 < nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n ∧ nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n - 1 ≤ (1 / 2) ^ n ∧
    nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 (n + 1) - 1 = 2 / (2 * (2 * nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n)) *
      (nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n - 1) ^ 2 := by
  have k : ∀ y : ℝ, 1 < y → y - (y ^ 2 - 1) / (2 * y) - 1 = 2 / (2 * (2 * y)) * (y - 1) ^ 2 := fun y hy => by
    have : y ≠ 0 := by linarith
    field_simp; ring
  suffices H : 1 < nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n ∧ nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n - 1 ≤ (1 / 2) ^ n from
    ⟨H.1, H.2, k _ H.1⟩
  induction n with
  | zero => norm_num [nw]
  | succ n ih =>
    obtain ⟨a, b⟩ := ih
    have e : nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 (n + 1) - 1 = _ := k _ a
    generalize nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 (n + 1) = z at e ⊢
    generalize nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2 n = y at a b e
    have y0 : 0 < y := by linarith
    have p : 0 < 2 / (2 * (2 * y)) * (y - 1) ^ 2 := mul_pos (by positivity) (pow_pos (by linarith) 2)
    have q : 2 / (2 * (2 * y)) * (y - 1) ^ 2 ≤ (y - 1) / 2 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
    exact ⟨by linarith, by rw [pow_succ]; linarith⟩

example := (naloga_2_5 (fun x : ℝ => x ^ 2 - 1) 1 (by fun_prop) (by rw [(dsq 1 _).deriv]; norm_num)
  (nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2) (nw (fun x => x ^ 2 - 1) (fun x => 2 * x) 2)
  (tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun _ => norm_nonneg _)
    (fun n => by rw [Real.norm_eq_abs, abs_of_pos (by linarith [(pri1 n).1])]; exact (pri1 n).2.1)
    (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num))))
  (fun _ => left_mem_uIcc) (fun n => by rw [d2s, (dsq 1 _).deriv]; exact (pri1 n).2.2)).2
  (fun n => abs_ne_zero.mpr (by linarith [(pri1 n).1]))

/-- pomozno -/
theorem dd (x : ℝ) : HasDerivAt (fun x : ℝ => (x - 1) ^ 2) (2 * (x - 1)) x := by
  refine (((hasDerivAt_id x).sub_const 1).pow 2).congr_deriv ?_
  simp

/-- pomozno -/
theorem ddk {x : ℝ} (hx : x ≠ 1) : x - (x - 1) ^ 2 / (2 * (x - 1)) - 1 = 1 / 2 * (x - 1) := by
  have : x - 1 ≠ 0 := sub_ne_zero.mpr hx
  field_simp; ring

/-- pomozno -/
theorem ddn (n : ℕ) : nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 n = 1 + 1 / 2 ^ n := by
  induction n with
  | zero => norm_num [nw]
  | succ n ih =>
    have p : (0 : ℝ) < 1 / 2 ^ n := by positivity
    have := ddk (x := 1 + 1 / 2 ^ n) (by linarith)
    simp only [nw]
    rw [ih]
    have e : (1 : ℝ) / 2 ^ (n + 1) = 1 / 2 * (1 / 2 ^ n) := by rw [pow_succ]; field_simp
    rw [e]; linarith

/-- Naloga 2, dvojna ničla.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-6
besedilo: »Za $f(x) = (x - 1)^2$ je $r = 1$ in $f'(1) = 0$, zato pogoj izreka ni izpolnjen. Predpis: $x_{n+1} = x_n - \frac{(x_n - 1)^2}{2(x_n - 1)}$, torej za odmik velja enačba $x_{n+1} - 1 = \frac{1}{2}(x_n - 1)$.« -/
theorem naloga_2_6 : (∀ x : ℝ, HasDerivAt (fun x : ℝ => (x - 1) ^ 2) (2 * (x - 1)) x) ∧ ((1 : ℝ) - 1) ^ 2 = 0 ∧ (2 * (1 - 1) : ℝ) = 0 ∧
    ∀ x : ℝ, x ≠ 1 → x - (x - 1) ^ 2 / (2 * (x - 1)) - 1 = 1 / 2 * (x - 1) := ⟨dd, by norm_num, by norm_num, fun _ => ddk⟩

example := naloga_2_6.2.2.2 2 (by norm_num)

/-- pomozno -/
theorem dde (n : ℕ) : |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 n - 1| = 1 / 2 ^ n := by
  rw [ddn, add_sub_cancel_left, abs_of_pos (by positivity)]

/-- pomozno -/
theorem ddq (n : ℕ) : (1 / 2 ^ (n + 1) : ℝ) / (1 / 2 ^ n) = 1 / 2 ∧ (1 / 2 ^ (n + 1) : ℝ) / (1 / 2 ^ n) ^ 2 = 2 ^ n / 2 := by
  constructor <;> rw [pow_succ] <;> field_simp

/-- pomozno -/
theorem ddt : Tendsto (fun n : ℕ => (2 : ℝ) ^ n / 2) atTop atTop := (tendsto_pow_atTop_atTop_of_one_lt one_lt_two).atTop_div_const two_pos

/-- Naloga 2, približki in kvocienti napak (2ⁿ⁻¹ = 2ⁿ/2).
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-7
besedilo: »Iz $x_0 = 2$ dobimo $x_1 = 1{,}5$, $x_2 = 1{,}25$, $x_3 = 1{,}125$, v splošnem $e_n = \frac{1}{2^n}$. Zato je $\frac{e_{n+1}}{e_n} = \frac{1}{2}$, $\frac{e_{n+1}}{e_n^2} = 2^{n-1}$ pa raste čez vse meje.« -/
theorem naloga_2_7 : nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 1 = 1.5 ∧ nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 2 = 1.25 ∧
    nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 3 = 1.125 ∧ (∀ n, |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 n - 1| = 1 / 2 ^ n) ∧
    (∀ n : ℕ, (1 / 2 ^ (n + 1) : ℝ) / (1 / 2 ^ n) = 1 / 2 ∧ (1 / 2 ^ (n + 1) : ℝ) / (1 / 2 ^ n) ^ 2 = 2 ^ n / 2) ∧ Tendsto (fun n : ℕ => (2 : ℝ) ^ n / 2) atTop atTop :=
  ⟨by rw [ddn]; norm_num, by rw [ddn]; norm_num, by rw [ddn]; norm_num, dde, ddq, ddt⟩

/-- Naloga 2, odgovor: red 1 s konstanto 1/2, ne red 2.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#naloga-2-8
besedilo: »Odgovor: metoda konvergira, a le linearno s $q = \frac{1}{2}$, enako hitro kot bisekcija. Kvadratične konvergence ni, ker je $r = 1$ dvojna ničla ($f'(r) = 0$).« -/
theorem naloga_2_8 : Red 1 (nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2) 1 ∧ ¬ Red 2 (nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2) 1 ∧
    Tendsto (fun n => |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 (n + 1) - 1| / |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 n - 1| ^ 1) atTop (𝓝 (1 / 2)) ∧
    ((1 : ℝ) - 1) ^ 2 = 0 ∧ (2 * (1 - 1) : ℝ) = 0 := by
  have a : Tendsto (fun n => |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 (n + 1) - 1| / |nw (fun x => (x - 1) ^ 2) (fun x => 2 * (x - 1)) 2 n - 1| ^ 1) atTop (𝓝 (1 / 2)) := by
    simp only [dde, pow_one, (ddq _).1]; exact tendsto_const_nhds
  refine ⟨⟨?_, 1 / 2, by norm_num, fun _ => by norm_num, a⟩, fun h => ?_, a, by norm_num, by norm_num⟩
  · have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_add 1
    rw [add_zero] at this
    refine this.congr fun n => ?_
    rw [ddn, one_div_pow]
  · obtain ⟨-, C, -, -, h⟩ := h
    simp only [dde, (ddq _).2] at h
    exact not_tendsto_nhds_of_tendsto_atTop ddt C h

/-! ## Številke in preverjanje -/

/-- pomozno -/
theorem k1 : nw F D 9 1 = 361 / 36 := by norm_num [nw, F, D]

/-- pomozno -/
theorem k2 : nw F D 9 2 = 17495459 / 1749546 := by rw [show nw F D 9 2 = nw F D 9 1 - F (nw F D 9 1) / D (nw F D 9 1) from rfl, k1]; norm_num [F, D]

/-- Visoka škatla, vrednosti v x₀ = 9.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#visoka-1
besedilo: »$f(9) = 9 \cdot 12^2 - 1000 = 296$, $f'(9) = 12 \cdot (-24) = -288$.« -/
theorem visoka_1 : F 9 = 9 * 12 ^ 2 - 1000 ∧ F 9 = 296 ∧ D 9 = 12 * (-24) ∧ D 9 = -288 := by norm_num [F, D]

/-- Visoka škatla, x₁.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#visoka-2
besedilo: »$x_1 = 9 - \frac{296}{-288} \approx 10{,}0278$; napaka $0{,}028$.« -/
theorem visoka_2 : nw F D 9 1 = 9 - 296 / -288 ∧ |nw F D 9 1 - 10.0278| < 0.00005 ∧ |(|nw F D 9 1 - 10| - 0.028)| < 0.0005 := by rw [k1]; norm_num [abs_lt, abs_of_pos]

/-- Visoka škatla, x₂.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#visoka-3
besedilo: »$x_2 = x_1 - \frac{f(x_1)}{f'(x_1)} \approx 9{,}9999994$; napaka $6 \cdot 10^{-7}$.« -/
theorem visoka_3 : nw F D 9 2 = nw F D 9 1 - F (nw F D 9 1) / D (nw F D 9 1) ∧ |nw F D 9 2 - 9.9999994| < 0.00000005 ∧ |(|nw F D 9 2 - 10| - 6 * 10⁻¹ ^ 7)| < 0.5 * 10⁻¹ ^ 7 := by
  refine ⟨rfl, ?_⟩
  rw [k2]; norm_num [abs_lt, abs_of_neg]

/-- Visoka škatla: f''(10) = 0, zato C = 0.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#visoka-4
besedilo: »Tu je $f''(10) = 0$, zato je $C = 0$« -/
theorem visoka_4 : iteratedDeriv 2 F 10 = 0 ∧ |iteratedDeriv 2 F 10 / (2 * deriv F 10)| = 0 := by
  have : iteratedDeriv 2 F 10 = 0 := by rw [d2F]; norm_num
  exact ⟨this, by rw [this]; simp⟩

/-- Kviz 1, dolžina intervala.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-1
besedilo: »Bisekcija ohrani ničlo ujeto: po $n$ korakih je interval dolg $\frac{b-a}{2^n}$.« -/
theorem kviz_1 (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) (n : ℕ) :
    (∃ r, f r = 0 ∧ (bis f a b n).1 ≤ r ∧ r ≤ (bis f a b n).2) ∧ (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n := by
  obtain ⟨r, -, h2, h3, -⟩ := bk hab hf h
  exact ⟨⟨r, h2, h3 n⟩, bl f a b n⟩

example := kviz_1 id (-1) 1 (by norm_num) continuousOn_id (by norm_num) 0

/-- Kviz 2, zamenjan predznak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-2-a
besedilo: »Prišteti in odšteti si zamenjal: $2 + \frac{-1}{4}$. Pravilno je $x_1 = x_0 - \frac{f(x_0)}{f'(x_0)}$.« -/
theorem kviz_2_a : (2 + -1 / 4 : ℝ) = 1.75 ∧ nw (fun x => x ^ 2 - 5) (fun x => 2 * x) 2 1 = 2 - (2 ^ 2 - 5) / (2 * 2) ∧ nw (fun x => x ^ 2 - 5) (fun x => 2 * x) 2 1 ≠ 1.75 := by norm_num [nw]

/-- Kviz 2, napačen odvod.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-2-b
besedilo: »Vzel si $f'(x) = x$ namesto $2x$, zato je popravek dvakrat prevelik.« -/
theorem kviz_2_b : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2 - 5) (2 * x) x) ∧ (2 - (2 ^ 2 - 5) / 2 : ℝ) = 2.5 ∧ (2.5 - 2 : ℝ) = 2 * (2.25 - 2) := ⟨dsq 5, by norm_num, by norm_num⟩

/-- Kviz 2, razlaga.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-2
besedilo: »$f(2) = -1$, $f'(2) = 4$, $x_1 = 2 - \frac{-1}{4} = 2{,}25$. Prava ničla je $\sqrt{5} \approx 2{,}236$.« -/
theorem kviz_2 : (2 ^ 2 - 5 : ℝ) = -1 ∧ (2 * 2 : ℝ) = 4 ∧ nw (fun x => x ^ 2 - 5) (fun x => 2 * x) 2 1 = 2 - -1 / 4 ∧ (2 - -1 / 4 : ℝ) = 2.25 ∧ √5 ^ 2 - 5 = 0 ∧ |√5 - 2.236| < 0.0005 := by
  have h1 : 2.236 < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √5 < 2.2361 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num [nw], by norm_num, by rw [Real.sq_sqrt (by norm_num)]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

/-- Kviz 3, vrednost.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-3-a
besedilo: »$2{,}5^3 = 15{,}625$, zato je $f(2{,}5) = -4{,}375$ pravilno.« -/
theorem kviz_3_a : (2.5 : ℝ) ^ 3 = 15.625 ∧ G 2.5 = -4.375 := by norm_num [G]

/-- Kviz 3, v levi polovici ni ničle.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-3-b
besedilo: »Na $[2;\ 2{,}5]$ je $f$ povsod negativna, ničle tam ni.« -/
theorem kviz_3_b : ∀ x ∈ Icc (2 : ℝ) 2.5, G x < 0 ∧ G x ≠ 0 := fun x hx => by
  have h : G x < 0 := by
    have := pow_le_pow_left₀ (by linarith [hx.1]) hx.2 3
    unfold G; norm_num at this ⊢; linarith
  exact ⟨h, h.ne⟩

example := kviz_3_b 2 (by norm_num)

/-- Kviz 3, razlaga.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-3
besedilo: »Ničla je tam, kjer $f$ zamenja predznak: $f(2{,}5) < 0$ in $f(3) = 7 > 0$.« -/
theorem kviz_3 : G 2.5 < 0 ∧ G 3 = 7 ∧ (7 : ℝ) > 0 ∧ ∃ r ∈ Ioo (2.5 : ℝ) 3, G r = 0 :=
  ⟨by norm_num [G], by norm_num [G], by norm_num, bol (by norm_num) cG.continuousOn (by norm_num [G])⟩

/-- Kviz 4, decimalke na korak.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-4-a
besedilo: »Bisekcija doda le $\log_{10} 2 \approx 0{,}3$ decimalke na korak.« -/
theorem kviz_4_a : (∀ n : ℕ, Real.logb 10 ((2 : ℝ) ^ (n + 1)) - Real.logb 10 (2 ^ n) = Real.logb 10 2) ∧ |Real.logb 10 2 - 0.3| < 0.05 := by
  refine ⟨fun n => by rw [Real.logb_pow, Real.logb_pow]; push_cast; ring, ?_⟩
  have a : 0.3 < Real.logb 10 2 := by
    rw [Real.lt_logb_iff_rpow_lt (by norm_num) (by norm_num), show (0.3 : ℝ) = 3 * (1 / 10) by norm_num, Real.rpow_mul (by norm_num)]
    have : (10 : ℝ) ^ (3 : ℝ) = 1000 := by norm_num
    rw [this, ← Real.lt_rpow_inv_iff_of_pos (by norm_num) (by norm_num) (by norm_num)]
    norm_num
  have b : Real.logb 10 2 < 0.34 := by
    have h : Real.logb 10 ((2 : ℝ) ^ 3) < 1 := by rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num)]; norm_num
    rw [Real.logb_pow] at h; push_cast at h; linarith
  rw [abs_lt]; constructor <;> linarith

/-- Kviz 4, približek.
besedilo-kratko: edini račun v povratni informaciji
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-4-b
besedilo: »$2^{20} \approx 10^6$« -/
theorem kviz_4_b : |2 ^ 20 - (10 : ℝ) ^ 6| < 0.05 * 10 ^ 6 := by norm_num [abs_lt]

/-- Kviz 4, razlaga.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-4
besedilo: »$2^{20} = 1048576 > 10^6$, zato bisekcija potrebuje $20$ korakov« -/
theorem kviz_4 : 2 ^ 20 = 1048576 ∧ 1048576 > 10 ^ 6 ∧ ∀ n : ℕ, (1 : ℝ) / 2 ^ n < 10⁻¹ ^ 6 ↔ 20 ≤ n := by
  refine ⟨by norm_num, by norm_num, fun n => ?_⟩
  rw [← dvajset, inv_pow, one_div, inv_lt_inv₀ (by positivity) (by positivity)]

/-- Kviz 5, vodoravna tangenta.
trditev: UNI-ULFKKT-NUMVAR/resevanje-nelinearnih-enacb#kviz-5
besedilo: »Tam je tangenta vodoravna in v predpisu bi delil z nič.« -/
theorem kviz_5 (f : ℝ → ℝ) (x : ℝ) (h : f x ≠ 0) : ¬ ∃ y, f x + 0 * (y - x) = 0 := premisli_vodoravna f x h

example := kviz_5 (fun _ => 1) 0 one_ne_zero

end Evklid.Lekcije.UNI_ULFKKT_NUMVAR.ResevanjeNelinearnihEnacb
