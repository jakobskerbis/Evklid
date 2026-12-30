/-
vir: content/lessons/UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb.md
sha256: 8e3e1297692a18857a26642fde039c29853426c49b4a8339d1253e37d39bd1ba
Model: `konc t` je koncentracija 10 t e^(−t/2), `fz` je konc − 2, `gz` njen odvod (odvod je dokazan). `r₁` in `r₂` sta ničli v (0,223665; 0,223666) in (7,1543; 7,15431); izrek `slika`
pove, da drugih ni. `bis f a b n` je par krajišč po n korakih bisekcije, kot v programu lekcije (ob f(a)f(m) ≤ 0 ostane leva polovica), `sre` njegova sredina. `nw f g x₀ n` je n-ti
Newtonov približek za f z odvodom g (v Leanu je deljenje z 0 enako 0; kjer lekcija deli, je pogoj f'(xₙ) ≠ 0 zapisan). f'' je `iteratedDeriv 2 f`. `Fw`, `Gw` sta van der Waalsova funkcija in njen
odvod. »≈« so meje na zapisana mesta; računi z zaokroženimi vmesnimi vrednostmi so dokazani za te vrednosti, kot jih zapiše lekcija, in posebej za natančne približke. Enote so izpuščene.
Ni v Leanu: da za t ni formule z elementarnimi funkcijami, da koncentracija v telesu res sledi tej enačbi, ustavitveni pogoj in program kot program, tabeliranje, linearna konvergenca pri splošni
večkratni ničli (dokazan je zgled x²), privlačne sile med molekulami, »okoli 4 korake« Newtona pri toleranci 10⁻⁶, besedila nalog, zgodba, seznam simbolov.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFKKT_NRACKEM.ResevanjeNelinearnihEnacb

open Real Filter Topology Set
open scoped Nat

/-! ## Orodje: bisekcija in Newtonova metoda -/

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


/-- pomozno -/
theorem s2 : 1.4142135623730 < √2 ∧ √2 < 1.4142135623731 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- pomozno -/
theorem dsq (c x : ℝ) : HasDerivAt (fun x : ℝ => x ^ 2 - c) (2 * x) x := by
  refine ((hasDerivAt_pow 2 x).sub_const c).congr_deriv ?_
  norm_num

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

/-- pomozno -/
theorem korL {f : ℝ → ℝ} {a b c : ℝ} (hc : (a + b) / 2 = c) (h : f a * f c ≤ 0) : kor f (a, b) = (a, c) := by
  unfold kor; simp only [hc]; rw [ite_eq_left h]

/-- pomozno -/
theorem korR {f : ℝ → ℝ} {a b c : ℝ} (hc : (a + b) / 2 = c) (h : 0 < f a * f c) : kor f (a, b) = (c, b) := by
  unfold kor; simp only [hc]; rw [ite_eq_right (not_le.mpr h)]

/-- pomozno -/
theorem nwt (f : ℝ → ℝ) (f' x y : ℝ) (hf : f' ≠ 0) : f x + f' * (y - x) = 0 ↔ y = x - f x / f' := by
  constructor
  · intro h; field_simp; linear_combination h
  · rintro rfl; field_simp; ring



/-! ## Orodje: koncentracija zdravila -/

/-- Koncentracija zdravila. -/
noncomputable def konc (t : ℝ) : ℝ := 10 * t * exp (-t / 2)
/-- Funkcija, katere ničlo iščemo. -/
noncomputable def fz (t : ℝ) : ℝ := 10 * t * exp (-t / 2) - 2
/-- Odvod funkcije `fz`. -/
noncomputable def gz (t : ℝ) : ℝ := 10 * exp (-t / 2) * (1 - t / 2)

/-- pomozno -/
theorem dfz (t : ℝ) : HasDerivAt fz (gz t) t := by
  have := (((hasDerivAt_id t).const_mul 10).mul (((hasDerivAt_id t).neg.div_const 2).exp)).sub_const 2
  refine this.congr_deriv ?_
  simp only [gz, id, Pi.neg_apply]; ring_nf
/-- pomozno -/
theorem cfz : Continuous fz := by unfold fz; fun_prop
/-- pomozno -/
theorem cgz : Continuous gz := by unfold gz; fun_prop
/-- pomozno -/
theorem dkonc : deriv konc = gz := funext fun t => by
  have : konc = fun t => fz t + 2 := by funext t; simp [konc, fz]
  rw [this]; exact ((dfz t).add_const 2).deriv

/-- Taylorjev polinom za e^y. -/
noncomputable def ty (y : ℝ) : ℝ := 1 + y * (1 + y / 2 * (1 + y / 3 * (1 + y / 4 * (1 + y / 5 * (1 + y / 6 * (1 + y / 7 * (1 + y / 8 * (1 + y / 9))))))))
/-- pomozno -/
theorem ey {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) : ty y ≤ exp y ∧ exp y ≤ ty y + y ^ 10 / 3298909 := by
  have a := Real.sum_le_exp_of_nonneg h0 10
  have b := Real.exp_bound' h0 h1 (n := 10) (by norm_num)
  have e : ∑ m ∈ Finset.range 10, y ^ m / (m ! : ℝ) = ty y := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, ty]; push_cast; ring
  rw [e] at a b
  refine ⟨a, b.trans ?_⟩
  have : 0 ≤ y ^ 10 := by positivity
  norm_num [Nat.factorial]
  linarith
/-- Meje za e^x, x = y + k.
pomozno -/
theorem epz {x y lo hi : ℝ} (k : ℕ) (hx : x = y + k) (h0 : 0 ≤ y) (h1 : y ≤ 1) (a : lo < ty y * 2.7182818283 ^ k) (b : (ty y + y ^ 10 / 3298909) * 2.7182818286 ^ k < hi) :
    lo < exp x ∧ exp x < hi := by
  obtain ⟨u, v⟩ := ey h0 h1
  have p : 0 ≤ ty y := by unfold ty; positivity
  have e : exp x = exp y * exp 1 ^ k := by rw [hx, exp_add, ← exp_nat_mul, mul_one]
  have l1 := pow_le_pow_left₀ (by norm_num) exp_one_gt_d9.le k
  have l2 := pow_le_pow_left₀ (exp_pos 1).le exp_one_lt_d9.le k
  rw [e]
  exact ⟨a.trans_le (mul_le_mul u l1 (by positivity) (exp_pos y).le), (mul_le_mul v l2 (by positivity) (by positivity)).trans_lt b⟩
/-- Meje za e^x, x = y − k.
pomozno -/
theorem emz {x y lo hi : ℝ} (k : ℕ) (hx : x = y - k) (h0 : 0 ≤ y) (h1 : y ≤ 1) (a : lo * 2.7182818286 ^ k < ty y) (b : ty y + y ^ 10 / 3298909 < hi * 2.7182818283 ^ k) (hl : 0 ≤ lo) :
    lo < exp x ∧ exp x < hi := by
  obtain ⟨u, v⟩ := ey h0 h1
  have e : exp y = exp x * exp 1 ^ k := by rw [hx, exp_sub, ← exp_nat_mul, mul_one]; field_simp
  have l1 := pow_le_pow_left₀ (by norm_num) exp_one_gt_d9.le k
  have l2 := pow_le_pow_left₀ (exp_pos 1).le exp_one_lt_d9.le k
  have p := exp_pos x
  rw [e] at u v
  constructor
  · by_contra h
    push Not at h
    have := mul_le_mul h l2 (by positivity) hl
    linarith
  · by_contra h
    push Not at h
    have := mul_le_mul h l1 (by positivity) p.le
    linarith

/-- pomozno -/
theorem Nz {t : ℝ} (h : t ≠ 2) : t - fz t / gz t = (t ^ 2 / 2 - 0.2 * exp (t / 2)) / (t / 2 - 1) := by
  have h1 : t / 2 - 1 ≠ 0 := fun e => h (by linarith)
  have h2 : 1 - t / 2 ≠ 0 := fun e => h (by linarith)
  have e : exp (t / 2) = (exp (-t / 2))⁻¹ := by rw [← exp_neg]; congr 1; ring
  have h3 := (exp_pos (-t / 2)).ne'
  rw [fz, gz, e]
  generalize exp (-t / 2) = q at *
  have h4 : (2 - t) ≠ 0 := fun e => h (by linarith)
  have h5 : (t - 2) ≠ 0 := fun e => h (by linarith)
  field_simp
  ring
/-- Interval za en Newtonov korak.
pomozno -/
theorem Nm {t a b lo hi p q : ℝ} (ha : 2 < a) (h1 : a < t) (h2 : t < b) (hl : lo < exp (a / 2)) (hh : exp (b / 2) < hi)
    (hp : p * (a / 2 - 1) < a ^ 2 / 2 - 0.2 * hi) (hq : b ^ 2 / 2 - 0.2 * lo < q * (b / 2 - 1)) (hp0 : p < 2 * a) (hq0 : q < a + b) : p < t - fz t / gz t ∧ t - fz t / gz t < q := by
  have l1 : exp (a / 2) < exp (t / 2) := exp_lt_exp.2 (by linarith)
  have l2 : exp (t / 2) < exp (b / 2) := exp_lt_exp.2 (by linarith)
  have hd : 0 < t / 2 - 1 := by linarith
  rw [Nz (by linarith : (2 : ℝ) < t).ne']
  constructor
  · rw [lt_div_iff₀ hd]; nlinarith [mul_pos (sub_pos.2 h1) (show 0 < t + a - p by linarith)]
  · rw [div_lt_iff₀ hd]; nlinarith [mul_pos (sub_pos.2 h2) (show 0 < t + b - q by linarith)]

/-- pomozno -/
theorem e4 : 54.59815000 < exp (8 / 2) ∧ exp (8 / 2) < 54.59815008 := epz (y := 0) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])
/-- pomozno -/
theorem z1 : 7.02678999 < nw fz gz 8 1 ∧ nw fz gz 8 1 < 7.02679001 := by
  have e : nw fz gz 8 1 = 8 - fz 8 / gz 8 := rfl
  have h := e4
  rw [e, Nz (by norm_num)]
  constructor <;> norm_num <;> linarith
/-- pomozno -/
theorem z2 : 7.15187435 < nw fz gz 8 2 ∧ nw fz gz 8 2 < 7.15187442 :=
  Nm (by norm_num) z1.1 z1.2 (epz (lo := 33.56201744) (hi := 40) (y := 0.513394995) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).1
    (epz (lo := 1) (hi := 33.56201783) (y := 0.513395005) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem z3 : 7.1543031 < nw fz gz 8 3 ∧ nw fz gz 8 3 < 7.1543034 :=
  Nm (by norm_num) z2.1 z2.2 (epz (lo := 35.7280885) (hi := 40) (y := 0.575937175) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).1
    (epz (lo := 1) (hi := 35.7280899) (y := 0.57593721) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ob1 : ∃ r ∈ Ioo (0.223665 : ℝ) 0.223666, fz r = 0 := by
  obtain ⟨u, -⟩ := emz (x := -0.223666 / 2) (y := 0.888167) (lo := 0.8941933) (hi := 0.9) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
  obtain ⟨-, v⟩ := emz (x := -0.223665 / 2) (y := 0.8881675) (lo := 0.8) (hi := 0.8941942) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
  exact bol (by norm_num) cfz.continuousOn (mul_neg_of_neg_of_pos (by unfold fz; linarith) (by unfold fz; linarith))
/-- pomozno -/
theorem ob2 : ∃ r ∈ Ioo (7.1543 : ℝ) 7.15431, fz r = 0 := by
  obtain ⟨u, -⟩ := emz (x := -7.1543 / 2) (y := 0.42285) (lo := 0.02795523) (hi := 0.9) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
  obtain ⟨-, v⟩ := emz (x := -7.15431 / 2) (y := 0.422845) (lo := 0) (hi := 0.02795515) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
  exact bol (by norm_num) cfz.continuousOn (mul_neg_of_pos_of_neg (by unfold fz; linarith) (by unfold fz; linarith))
/-- Prva ničla. -/
noncomputable def r₁ : ℝ := ob1.choose
/-- Druga ničla. -/
noncomputable def r₂ : ℝ := ob2.choose
/-- pomozno -/
theorem hr1 : (0.223665 < r₁ ∧ r₁ < 0.223666) ∧ fz r₁ = 0 := ob1.choose_spec
/-- pomozno -/
theorem hr2 : (7.1543 < r₂ ∧ r₂ < 7.15431) ∧ fz r₂ = 0 := ob2.choose_spec
/-- pomozno -/
theorem mo : StrictMonoOn fz (Iic 2) := by
  refine strictMonoOn_of_deriv_pos (convex_Iic 2) cfz.continuousOn fun t ht => ?_
  rw [interior_Iic] at ht
  rw [(dfz t).deriv, gz]
  have := exp_pos (-t / 2)
  exact mul_pos (by positivity) (by linarith [mem_Iio.1 ht])
/-- pomozno -/
theorem an : StrictAntiOn fz (Ici 2) := by
  refine strictAntiOn_of_deriv_neg (convex_Ici 2) cfz.continuousOn fun t ht => ?_
  rw [interior_Ici] at ht
  rw [(dfz t).deriv, gz]
  have := exp_pos (-t / 2)
  exact mul_neg_of_pos_of_neg (by positivity) (by linarith [mem_Ioi.1 ht])
/-- pomozno -/
theorem poz (t : ℝ) : 0 < fz t ↔ r₁ < t ∧ t < r₂ := by
  obtain ⟨⟨a, b⟩, c⟩ := hr1; obtain ⟨⟨a', b'⟩, c'⟩ := hr2
  rcases le_total t 2 with h | h
  · rw [← c, mo.lt_iff_lt (show r₁ ∈ Iic 2 from by simp; linarith) h]
    exact ⟨fun k => ⟨k, by linarith⟩, fun k => k.1⟩
  · rw [← c', an.lt_iff_gt (show r₂ ∈ Ici 2 from by simp; linarith) h]
    exact ⟨fun k => ⟨by linarith, k⟩, fun k => k.2⟩
/-- pomozno -/
theorem nic (t : ℝ) : fz t = 0 ↔ t = r₁ ∨ t = r₂ := by
  obtain ⟨⟨a, b⟩, c⟩ := hr1; obtain ⟨⟨a', b'⟩, c'⟩ := hr2
  constructor
  · intro e
    rcases le_total t 2 with h | h
    · exact Or.inl (mo.injOn h (show r₁ ∈ Iic 2 from by simp; linarith) (e.trans c.symm))
    · exact Or.inr (an.injOn h (show r₂ ∈ Ici 2 from by simp; linarith) (e.trans c'.symm))
  · rintro (rfl | rfl) <;> assumption
/-- pomozno -/
theorem gz0 (t : ℝ) : gz t = 0 ↔ t = 2 := by
  have := (exp_pos (-t / 2)).ne'
  rw [gz]
  constructor
  · intro h
    have := (mul_eq_zero.1 h).resolve_left (by positivity)
    linarith
  · rintro rfl; norm_num
/-- Naraščajoči Newtonovi približki.
pomozno -/
theorem mkr {f g : ℝ → ℝ} (cf : Continuous f) (cg : Continuous g) {a r x : ℝ} (hx : a ≤ x) (hr : x ≤ r) (h0 : f r = 0)
    (H : ∀ t, a ≤ t → t < r → t ≤ t - f t / g t ∧ t - f t / g t ≤ r) (hg : ∀ t, a ≤ t → t ≤ r → g t ≠ 0) (hu : ∀ t, a ≤ t → t ≤ r → f t = 0 → t = r) :
    Tendsto (nw f g x) atTop (𝓝 r) := by
  have I : ∀ n, a ≤ nw f g x n ∧ nw f g x n ≤ r := fun n => by
    induction n with
    | zero => exact ⟨hx, hr⟩
    | succ n ih =>
      rcases ih.2.eq_or_lt with e | e
      · simp only [nw]; rw [e, h0]; simp; exact hx.trans hr
      · exact ⟨ih.1.trans (H _ ih.1 e).1, (H _ ih.1 e).2⟩
  have m : Monotone (nw f g x) := monotone_nat_of_le_succ fun n => by
    rcases (I n).2.eq_or_lt with e | e
    · simp only [nw]; rw [e, h0]; simp
    · exact (H _ (I n).1 e).1
  have t := tendsto_atTop_ciSup m ⟨r, by rintro _ ⟨n, rfl⟩; exact (I n).2⟩
  obtain ⟨L, hL⟩ : ∃ L, L = ⨆ n, nw f g x n := ⟨_, rfl⟩
  rw [← hL] at t
  have l1 : L ≤ r := le_of_tendsto' t fun n => (I n).2
  have l2 : a ≤ L := ge_of_tendsto' t fun n => (I n).1
  have t2 := t.sub (((cf.tendsto L).comp t).div ((cg.tendsto L).comp t) (hg L l2 l1))
  have e := tendsto_nhds_unique ((tendsto_add_atTop_iff_nat 1).mpr t) (t2.congr fun n => rfl)
  have q : f L / g L = 0 := by linarith
  have := hu L l2 l1 ((div_eq_zero_iff.mp q).resolve_right (hg L l2 l1))
  rwa [this] at t
/-- pomozno -/
theorem lev {t : ℝ} (h : t < r₁) : t ≤ t - fz t / gz t ∧ t - fz t / gz t ≤ r₁ := by
  obtain ⟨⟨a, b⟩, c⟩ := hr1
  have hf : fz t < 0 := lt_of_le_of_ne (not_lt.1 fun k => by linarith [((poz t).1 k).1]) fun k => by
    rcases (nic t).1 k with e | e <;> linarith [hr2.1.1]
  have hg : 0 < gz t := by have := exp_pos (-t / 2); exact mul_pos (by positivity) (by linarith)
  have q : fz t / gz t < 0 := div_neg_of_neg_of_pos hf hg
  refine ⟨by linarith, ?_⟩
  have k : t - r₁ ≤ fz t / gz t := by
    rw [le_div_iff₀ hg]
    have p := exp_pos (-t / 2)
    obtain ⟨u, hu⟩ : ∃ u, u = (r₁ - t) / 2 := ⟨_, rfl⟩
    have u0 : 0 < u := by linarith
    have e1 : exp (-r₁ / 2) = exp (-t / 2) * exp (-u) := by rw [← exp_add]; congr 1; linarith
    have e2 : exp (-u) ≤ 1 - u + u ^ 2 := by
      have h1 := add_one_le_exp u
      have h2 : exp (-u) * exp u = 1 := by rw [← exp_add]; simp
      have h3 := exp_pos (-u)
      nlinarith [pow_pos u0 3, mul_le_mul_of_nonneg_left h1 h3.le]
    have e3 : r₁ * exp (-u) ≤ r₁ - t * u := by
      have : r₁ * exp (-u) ≤ r₁ * (1 - u + u ^ 2) := mul_le_mul_of_nonneg_left e2 (by linarith)
      have h4 : t = r₁ - 2 * u := by linarith
      rw [h4]; nlinarith [sq_nonneg u]
    rw [fz, e1] at c
    have e4 : (t - r₁) * gz t - fz t = 10 * exp (-t / 2) * (r₁ * exp (-u) - (r₁ - t * u)) := by
      rw [gz, fz, hu]; rw [hu] at c; linear_combination -c
    nlinarith [mul_nonneg p.le (sub_nonneg.2 e3)]
  linarith
/-- pomozno -/
theorem kon1 {x : ℝ} (h : x ≤ r₁) : Tendsto (nw fz gz x) atTop (𝓝 r₁) :=
  mkr cfz cgz le_rfl h hr1.2 (fun t _ ht => lev ht) (fun t _ ht => fun e => by linarith [(gz0 t).1 e, hr1.1.2])
    fun t _ ht e => ((nic t).1 e).resolve_right fun k => by linarith [hr1.1.2, hr2.1.1]
/-- pomozno -/
theorem des {t : ℝ} (h1 : 7 ≤ t) (h : t < r₂) : t ≤ t - fz t / gz t ∧ t - fz t / gz t ≤ r₂ := by
  obtain ⟨⟨a, b⟩, c⟩ := hr2
  have hf : 0 < fz t := (poz t).2 ⟨by linarith [hr1.1.2], h⟩
  have p := exp_pos (-t / 2)
  have hg : gz t < 0 := mul_neg_of_pos_of_neg (by positivity) (by linarith)
  have q : fz t / gz t < 0 := div_neg_of_pos_of_neg hf hg
  refine ⟨by linarith, ?_⟩
  have k : t - r₂ ≤ fz t / gz t := by
    rw [le_div_iff_of_neg hg]
    obtain ⟨u, hu⟩ : ∃ u, u = (r₂ - t) / 2 := ⟨_, rfl⟩
    have u0 : 0 < u := by linarith
    have u1 : u < 0.08 := by linarith
    have e1 : exp (-r₂ / 2) = exp (-t / 2) * exp (-u) := by rw [← exp_add]; congr 1; linarith
    have e2 : 1 - u + u ^ 2 / 2 - u ^ 3 * (2 / 9) ≤ exp (-u) := by
      have h1 := Real.exp_bound (x := -u) (by rw [abs_neg, abs_of_pos u0]; linarith) (n := 3) (by norm_num)
      rw [abs_neg, abs_of_pos u0] at h1
      norm_num [Finset.sum_range_succ, Nat.factorial] at h1
      have h2 := (abs_le.1 h1).1
      nlinarith
    have e3 : r₂ - t * u ≤ r₂ * exp (-u) := by
      have : r₂ * (1 - u + u ^ 2 / 2 - u ^ 3 * (2 / 9)) ≤ r₂ * exp (-u) := mul_le_mul_of_nonneg_left e2 (by linarith)
      have h4 : t = r₂ - 2 * u := by linarith
      have h5 : 0 ≤ u ^ 2 * (r₂ * (1 / 2 - u * (2 / 9)) - 2) := mul_nonneg (sq_nonneg u) (by nlinarith)
      rw [h4]; nlinarith
    rw [fz, e1] at c
    have e4 : (t - r₂) * gz t - fz t = 10 * exp (-t / 2) * (r₂ * exp (-u) - (r₂ - t * u)) := by
      rw [gz, fz, hu]; rw [hu] at c; linear_combination -c
    nlinarith [mul_nonneg p.le (sub_nonneg.2 e3)]
  linarith
/-- pomozno -/
theorem nws (f g : ℝ → ℝ) (x : ℝ) (n : ℕ) : nw f g x (n + 1) = nw f g (nw f g x 1) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [nw, ih]; rfl
/-- pomozno -/
theorem kon2 : Tendsto (nw fz gz 8) atTop (𝓝 r₂) := by
  refine (tendsto_add_atTop_iff_nat 1).1 (Tendsto.congr (fun n => (nws fz gz 8 n).symm) ?_)
  have h := z1; have k := hr2.1
  exact mkr cfz cgz (a := 7) (by linarith) (by linarith) hr2.2 (fun t h1 h2 => des h1 h2) (fun t ht _ => fun e => by linarith [(gz0 t).1 e])
    fun t ht _ e => ((nic t).1 e).resolve_left fun k => by linarith [hr1.1.2]
/-- pomozno -/
theorem c2f (t : ℝ) : ContDiffAt ℝ 2 fz t := by
  have : ContDiff ℝ 2 fz := by unfold fz; fun_prop
  exact this.contDiffAt
/-- pomozno -/
theorem dfe : deriv fz = gz := funext fun t => (dfz t).deriv
/-- pomozno -/
theorem d2f (t : ℝ) : iteratedDeriv 2 fz t = 10 * exp (-t / 2) * (t / 4 - 1) := by
  rw [iteratedDeriv_succ, iteratedDeriv_one, dfe]
  have := ((((hasDerivAt_id t).neg.div_const 2).exp).const_mul 10).mul (((hasDerivAt_id t).div_const 2).const_sub 1)
  refine (this.congr_deriv ?_).deriv
  simp only [id, Pi.neg_apply]; ring_nf
/-- Napaka po naslednjem koraku blizu r₂.
pomozno -/
theorem nap2 {t : ℝ} (h1 : 7.15 < t) (h2 : t < 7.16) : 0.145 * |t - r₂| ^ 2 ≤ |t - fz t / gz t - r₂| ∧ |t - fz t / gz t - r₂| ≤ 0.16 * |t - r₂| ^ 2 := by
  have k := hr2.1
  obtain ⟨x, hx, e⟩ := enk (r := r₂) (x := t) (fun t _ => c2f t) hr2.2 (by rw [dfe]; exact fun e => by linarith [(gz0 t).1 e])
  have x1 : 7.15 < x ∧ x < 7.16 := by
    rcases mem_uIcc.1 hx with h | h <;> constructor <;> linarith [h.1, h.2]
  rw [dfe] at e
  rw [e, abs_mul, abs_pow]
  rw [d2f, gz]
  have p := exp_pos (-t / 2)
  have q' : exp (-t / 2) * 0.995 ≤ exp (-x / 2) := by
    have h3 : exp (-x / 2) = exp (-t / 2) * exp ((t - x) / 2) := by rw [← exp_add]; congr 1; ring
    rw [h3]
    exact mul_le_mul_of_nonneg_left (by linarith [add_one_le_exp ((t - x) / 2)]) p.le
  have q : exp (-x / 2) ≤ exp (-t / 2) * 1.01 := by
    have h3 : exp (-x / 2) = exp (-t / 2) * exp ((t - x) / 2) := by rw [← exp_add]; congr 1; ring
    rw [h3]
    refine mul_le_mul_of_nonneg_left ?_ p.le
    have h4 := (exp_le_exp.2 (show (t - x) / 2 ≤ 0.005 by linarith)).trans (ey (y := 0.005) (by norm_num) (by norm_num)).2
    exact h4.trans (by norm_num [ty])
  have h5 : exp (-x / 2) * (x / 4 - 1) ≤ exp (-t / 2) * 1.01 * 0.79 := mul_le_mul q (by linarith) (by linarith) (by positivity)
  have h6 : exp (-t / 2) * 0.995 * 0.7875 ≤ exp (-x / 2) * (x / 4 - 1) := mul_le_mul q' (by linarith) (by norm_num) (exp_pos _).le
  constructor <;> refine mul_le_mul_of_nonneg_right ?_ (by positivity) <;>
    rw [abs_div, abs_of_pos (mul_pos (mul_pos (by norm_num) (exp_pos _)) (by linarith)), abs_of_neg (by nlinarith)]
  · rw [le_div_iff₀ (by nlinarith)]; nlinarith
  · rw [div_le_iff₀ (by nlinarith)]; nlinarith
/-- pomozno -/
theorem nap {t : ℝ} (h1 : 7.15 < t) (h2 : t < 7.16) : |t - fz t / gz t - r₂| ≤ 0.2 * |t - r₂| ^ 2 := (nap2 h1 h2).2.trans (by gcongr; norm_num)

/-- Najmanjše število razpolovitev.
pomozno -/
theorem naj {L ε : ℝ} (hL : 0 < L) {k : ℕ} (h1 : L / 2 ^ (k + 1) ≤ ε) (h2 : ε < L / 2 ^ k) : IsLeast {n : ℕ | L / 2 ^ n ≤ ε} (k + 1) := by
  refine ⟨h1, fun n hn => ?_⟩
  by_contra h
  have : (2 : ℝ) ^ n ≤ 2 ^ k := pow_le_pow_right₀ (by norm_num) (by omega)
  have h3 : L / 2 ^ k ≤ L / 2 ^ n := div_le_div_of_nonneg_left hL.le (by positivity) this
  exact absurd (h3.trans hn) (not_le.2 h2)
/-- Vrednosti e^(−t/2) v tabeli.
pomozno -/
theorem e678 : (0.0497870 < exp (-6 / 2) ∧ exp (-6 / 2) < 0.0497871) ∧ (0.0301973 < exp (-7 / 2) ∧ exp (-7 / 2) < 0.0301974) ∧
    (0.0235177 < exp (-7.5 / 2) ∧ exp (-7.5 / 2) < 0.0235178) ∧ (0.0266490 < exp (-7.25 / 2) ∧ exp (-7.25 / 2) < 0.0266491) ∧
    (0.0283678 < exp (-7.125 / 2) ∧ exp (-7.125 / 2) < 0.0283679) ∧ (0.01831563 < exp (-8 / 2) ∧ exp (-8 / 2) < 0.01831564) ∧ (0.002478752 < exp (-12 / 2) ∧ exp (-12 / 2) < 0.002478753) := by
  refine ⟨emz (y := 0) 3 ?_ ?_ ?_ ?_ ?_ ?_, emz (y := 0.5) 4 ?_ ?_ ?_ ?_ ?_ ?_, emz (y := 0.25) 4 ?_ ?_ ?_ ?_ ?_ ?_, emz (y := 0.375) 4 ?_ ?_ ?_ ?_ ?_ ?_,
    emz (y := 0.4375) 4 ?_ ?_ ?_ ?_ ?_ ?_, emz (y := 0) 4 ?_ ?_ ?_ ?_ ?_ ?_, emz (y := 0) 6 ?_ ?_ ?_ ?_ ?_ ?_⟩ <;> norm_num [ty]
/-- Predznaki pri 6, 7; 7,125; 7,25; 7,5; 8.
pomozno -/
theorem pred : 0 < fz 6 ∧ 0 < fz 7 ∧ 0 < fz 7.125 ∧ fz 7.25 < 0 ∧ fz 7.5 < 0 ∧ fz 8 < 0 := by
  obtain ⟨a, b, c, d, e, g, -⟩ := e678
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> unfold fz <;> linarith [a.1, b.1, c.2, d.2, e.1, g.2]
/-- Bisekcija zdravila po korakih.
pomozno -/
theorem tb : bis fz 6 8 1 = (7, 8) ∧ bis fz 6 8 2 = (7, 7.5) ∧ bis fz 6 8 3 = (7, 7.25) ∧ bis fz 6 8 4 = (7.125, 7.25) := by
  obtain ⟨a, b, c, d, e, g⟩ := pred
  have h1 : bis fz 6 8 1 = (7, 8) := korR (by norm_num) (mul_pos a b)
  have h2 : bis fz 6 8 2 = (7, 7.5) := by rw [bis, h1]; exact korL (by norm_num) (mul_neg_of_pos_of_neg b e).le
  have h3 : bis fz 6 8 3 = (7, 7.25) := by rw [bis, h2]; exact korL (by norm_num) (mul_neg_of_pos_of_neg b d).le
  exact ⟨h1, h2, h3, by rw [bis, h3]; exact korR (by norm_num) (mul_pos b c)⟩
/-- pomozno -/
theorem ujeta (n : ℕ) : (bis fz 6 8 n).1 ≤ r₂ ∧ r₂ ≤ (bis fz 6 8 n).2 := by
  obtain ⟨a, b, c, d, e, g⟩ := pred
  obtain ⟨r, h1, h2, h3, -⟩ := bk (by norm_num) cfz.continuousOn (mul_neg_of_pos_of_neg a g)
  have : r = r₂ := ((nic r).1 h2).resolve_left fun k => by linarith [h1.1, hr1.1.2]
  rw [← this]; exact h3 n
/-- Korak bisekcije ohrani različna predznaka.
pomozno -/
theorem korak {f : ℝ → ℝ} {a b : ℝ} (h : f a * f b < 0) (h0 : f ((a + b) / 2) ≠ 0) : (kor f (a, b) = (a, (a + b) / 2) ∨ kor f (a, b) = ((a + b) / 2, b)) ∧ f (kor f (a, b)).1 * f (kor f (a, b)).2 < 0 := by
  have ha : f a ≠ 0 := left_ne_zero_of_mul h.ne
  by_cases k : f a * f ((a + b) / 2) ≤ 0
  · rw [korL rfl k]; exact ⟨Or.inl rfl, lt_of_le_of_ne k (mul_ne_zero ha h0)⟩
  · push Not at k
    rw [korR rfl k]
    refine ⟨Or.inr rfl, ?_⟩
    by_contra q
    push Not at q
    have := mul_nonneg k.le q
    nlinarith [mul_pos (sq_pos_of_ne_zero h0) (neg_pos.2 h)]

/-! ## Uvod in razlaga -/

/-- Štirje Newtonovi koraki iz t₀ = 8 dajo večjo ničlo r₂ na deset decimalk (napaka pod 0,5 · 10⁻¹⁰).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#deset-decimalk
besedilo: »reši na deset decimalk, in to v štirih korakih« -/
theorem deset_decimalk : fz r₂ = 0 ∧ |nw fz gz 8 4 - r₂| < 0.5 * 10⁻¹ ^ 10 := by
  refine ⟨hr2.2, ?_⟩
  have e3 := z3; have e2 := z2; have k := hr2.1
  have n3 : |nw fz gz 8 3 - r₂| ≤ 0.2 * |nw fz gz 8 2 - r₂| ^ 2 := nap (by linarith) (by linarith)
  have n4 : |nw fz gz 8 4 - r₂| ≤ 0.2 * |nw fz gz 8 3 - r₂| ^ 2 := nap (by linarith) (by linarith)
  have a : |nw fz gz 8 2 - r₂| < 0.0025 := by rw [abs_lt]; constructor <;> linarith
  have b : |nw fz gz 8 3 - r₂| < 0.0000013 := by nlinarith [abs_nonneg (nw fz gz 8 2 - r₂)]
  nlinarith [abs_nonneg (nw fz gz 8 3 - r₂)]

/-- Preoblikovanje velja v obe smeri; leva stran ni oblike kt + n (enačba ni linearna).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#osamimo
besedilo: »Iz $10\,t\,e^{-t/2} = 2$ dobimo $t = 0{,}2\,e^{t/2}$.« -/
theorem osamimo (t : ℝ) : (10 * t * exp (-t / 2) = 2 ↔ t = 0.2 * exp (t / 2)) ∧ ¬ ∃ k n : ℝ, ∀ t, konc t = k * t + n := by
  constructor
  · have e : exp (-t / 2) * exp (t / 2) = 1 := by rw [← exp_add]; ring_nf; simp
    have p := exp_pos (t / 2)
    have q := exp_pos (-t / 2)
    constructor <;> intro h
    · linear_combination 0.1 * exp (t / 2) * h - t * e
    · linear_combination 10 * exp (-t / 2) * h + 2 * e
  · rintro ⟨k, n, h⟩
    have h0 := h 0; have h2 := h 2; have h4 := h 4
    simp only [konc] at h0 h2 h4
    have e : exp (-4 / 2 : ℝ) = exp (-2 / 2) * exp (-2 / 2) := by rw [← exp_add]; norm_num
    have p := exp_pos (-2 / 2 : ℝ)
    rw [e] at h4
    have : exp (-2 / 2 : ℝ) * (exp (-2 / 2) - 1) = 0 := by linarith
    have q : exp (-2 / 2 : ℝ) < 1 := by rw [exp_lt_one_iff]; norm_num
    rcases mul_eq_zero.1 this with h | h <;> linarith

/-- Ničla funkcije f je natanko rešitev enačbe c(t) = 2.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#nicla
besedilo: »$$f(t) = 10\,t\,e^{-t/2} - 2 = 0.$$« -/
theorem nicla (t : ℝ) : (fz t = 10 * t * exp (-t / 2) - 2) ∧ (fz t = 0 ↔ konc t = 2) := ⟨rfl, by rw [fz, konc, sub_eq_zero]⟩

/-- pomozno -/
theorem vrh : |konc 2 - 7.36| < 0.005 := by
  have h := emz (x := -2 / 2) (y := 0) (lo := 0.3678) (hi := 0.3679) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
  rw [konc, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Koncentracija od 0 do 2 strogo narašča, od 2 naprej strogo pada, vrh je pri t = 2; f ima natanko dve ničli, po eno na vsaki strani vrha.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#slika
besedilo: »Koncentracija od $0$ hitro naraste, pri $t = 2\,\mathrm{h}$ doseže vrh $c \approx 7{,}36\,\mathrm{mg/L}$ in nato počasi upada. Graf $f$ je isti graf, premaknjen za $2$ navzdol. Os $t$ seka dvakrat: kmalu po zaužitju (zdravilo začne delovati) in nekaj ur pozneje (neha delovati).« -/
theorem slika : konc 0 = 0 ∧ StrictMonoOn konc (Icc 0 2) ∧ IsGreatest (range konc) (konc 2) ∧ |konc 2 - 7.36| < 0.005 ∧ StrictAntiOn konc (Ici 2) ∧
    (∀ t, fz t = konc t - 2) ∧ {t | fz t = 0} = {r₁, r₂} ∧ 0 < r₁ ∧ r₁ < 2 ∧ 2 < r₂ := by
  have k : ∀ t, konc t = fz t + 2 := fun t => by simp [konc, fz]
  refine ⟨by simp [konc], fun a ha b hb h => ?_, ⟨⟨2, rfl⟩, ?_⟩, vrh, fun a ha b hb h => ?_, fun t => by rw [k]; ring, by ext t; simp [nic], by linarith [hr1.1.1], by linarith [hr1.1.2], by linarith [hr2.1.1]⟩
  · rw [k, k]; linarith [mo (show a ∈ Iic 2 from ha.2) (show b ∈ Iic 2 from hb.2) h]
  · rintro _ ⟨t, rfl⟩
    rw [k, k]
    rcases le_total t 2 with h | h
    · linarith [mo.monotoneOn (show t ∈ Iic 2 from h) (show (2 : ℝ) ∈ Iic 2 from le_rfl) h]
    · linarith [an.antitoneOn (show (2 : ℝ) ∈ Ici 2 from le_rfl) (show t ∈ Ici 2 from h) h]
  · rw [k, k]; linarith [an ha hb h]

/-- Enaka predznaka na krajiščih.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#krajisci
besedilo: »Velja $f(0) = -2$ in $f(12) \approx -1{,}70$, obe vrednosti sta negativni.« -/
theorem krajisci : fz 0 = -2 ∧ |fz 12 - -1.70| < 0.005 ∧ fz 0 < 0 ∧ fz 12 < 0 := by
  have h := e678.2.2.2.2.2.2
  refine ⟨by simp [fz], ?_, by simp [fz], ?_⟩
  · rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [fz]; linarith [h.2]

/-- Kljub enakima predznakoma sta na [0, 12] natanko dve ničli.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#dve-nicli
besedilo: »Sta celo dve, pri $t \approx 0{,}22\,\mathrm{h}$ in $t \approx 7{,}15\,\mathrm{h}$. Graf se vmes dvigne nad os in se vrne pod njo.« -/
theorem dve_nicli : {t ∈ Icc (0 : ℝ) 12 | fz t = 0} = {r₁, r₂} ∧ r₁ ≠ r₂ ∧ |r₁ - 0.22| < 0.005 ∧ |r₂ - 7.15| < 0.005 ∧ ∀ t, 0 < fz t ↔ r₁ < t ∧ t < r₂ := by
  have a := hr1.1; have b := hr2.1
  refine ⟨?_, by linarith, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, poz⟩
  ext t
  simp only [mem_sep_iff, mem_insert_iff, mem_singleton_iff, nic]
  exact ⟨fun h => h.2, fun h => ⟨by rcases h with rfl | rfl <;> constructor <;> linarith, h⟩⟩

/-- Ničla r₂ je v vsakem od intervalov, dobljenih z razpolavljanjem intervala [6, 8].
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#bisekcija-opis
besedilo: »$f(6) \approx 0{,}987 > 0$ in $f(8) \approx -0{,}535 < 0$. Izračunamo vrednost v sredini $m = \frac{a+b}{2}$. Ohranimo tisto polovico, kjer se predznak še menja. Interval se v vsakem koraku razpolovi, ničla pa je ves čas ujeta v njem.« -/
theorem bisekcija_opis : |fz 6 - 0.987| < 0.0005 ∧ 0 < fz 6 ∧ |fz 8 - -0.535| < 0.0005 ∧ fz 8 < 0 ∧ bis fz 6 8 0 = (6, 8) ∧
    (∀ n, bis fz 6 8 (n + 1) = kor fz (bis fz 6 8 n)) ∧ (∀ n, fz (bis fz 6 8 n).1 * fz (bis fz 6 8 n).2 ≤ 0) ∧
    (∀ n, (bis fz 6 8 (n + 1)).2 - (bis fz 6 8 (n + 1)).1 = ((bis fz 6 8 n).2 - (bis fz 6 8 n).1) / 2) ∧ ∀ n, (bis fz 6 8 n).1 ≤ r₂ ∧ r₂ ≤ (bis fz 6 8 n).2 := by
  have h := e678.1; have k := e678.2.2.2.2.2.1; have p := pred
  refine ⟨?_, p.1, ?_, p.2.2.2.2.2, rfl, fun n => rfl, bz (mul_neg_of_pos_of_neg p.1 p.2.2.2.2.2), fun n => by rw [bl, bl, pow_succ]; ring, ujeta⟩
  · rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [fz, abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Interval po štirih korakih.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#stirje-koraki
besedilo: »Po štirih korakih vemo, da je ničla v $[7{,}125;\ 7{,}25]$.« -/
theorem stirje_koraki : bis fz 6 8 4 = (7.125, 7.25) ∧ 7.125 ≤ r₂ ∧ r₂ ≤ 7.25 := by
  have h := ujeta 4
  rw [tb.2.2.2] at h
  exact ⟨tb.2.2.2, h⟩

/-- Newtonov predpis: xₙ₊₁ je edino presečišče tangente v xₙ z osjo x (kadar f'(xₙ) ≠ 0).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#newton
besedilo: »$$x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}.$$« -/
theorem newton (f f' : ℝ → ℝ) (x₀ : ℝ) (n : ℕ) (h : f' (nw f f' x₀ n) ≠ 0) :
    nw f f' x₀ (n + 1) = nw f f' x₀ n - f (nw f f' x₀ n) / f' (nw f f' x₀ n) ∧ ∀ y, f (nw f f' x₀ n) + f' (nw f f' x₀ n) * (y - nw f f' x₀ n) = 0 ↔ y = nw f f' x₀ (n + 1) :=
  ⟨rfl, fun y => nwt f _ _ y h⟩

example := newton (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 0 (by norm_num [nw])

/-- Odvod in trije približki; t₃ se od ničle r₂ razlikuje za manj kot pol enote četrte decimalke.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#newton-zdravilo
besedilo: »Za naš $f$ je $f'(t) = 10\,e^{-t/2}\left(1 - \frac{t}{2}\right)$. Iz $t_0 = 8$ dobimo $t_1 \approx 7{,}0268$, $t_2 \approx 7{,}1519$, $t_3 \approx 7{,}1543$, kar je že pravilno na štiri decimalke.« -/
theorem newton_zdravilo : (∀ t, HasDerivAt fz (10 * exp (-t / 2) * (1 - t / 2)) t) ∧ |nw fz gz 8 1 - 7.0268| < 0.00005 ∧ |nw fz gz 8 2 - 7.1519| < 0.00005 ∧
    |nw fz gz 8 3 - 7.1543| < 0.00005 ∧ |nw fz gz 8 3 - r₂| < 0.00005 := by
  have a := z1; have b := z2; have c := z3; have d := hr2.1
  refine ⟨dfz, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Tangenta pri t = 2 je vodoravna in ne seka osi.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vrh-tangenta
besedilo: »Pri vrhu je $f'(2) = 0$: tangenta je vodoravna in osi nikoli ne seka.« -/
theorem vrh_tangenta : HasDerivAt fz 0 2 ∧ gz 2 = 0 ∧ ∀ x, fz 2 + gz 2 * (x - 2) ≠ 0 := by
  have h := (gz0 2).2 rfl
  refine ⟨by have := dfz 2; rwa [h] at this, h, fun x => ?_⟩
  rw [h, zero_mul, add_zero]
  exact ((poz 2).2 ⟨by linarith [hr1.1.2], by linarith [hr2.1.1]⟩).ne'

/-! ## Rešeni primeri -/

/-- En korak bisekcije: sredina je enako oddaljena od krajišč, obdržana polovica ima spet različna predznaka (razen če sredino zadene ničla; tedaj je naloga rešena).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#korak-bisekcije
besedilo: »$m = \dfrac{a+b}{2}$; obdržimo polovico, na kateri imata krajišči različna predznaka $f$.« -/
theorem korak_bisekcije (f : ℝ → ℝ) (a b : ℝ) (h : f a * f b < 0) (h0 : f ((a + b) / 2) ≠ 0) : (a + b) / 2 - a = b - (a + b) / 2 ∧
    (kor f (a, b) = (a, (a + b) / 2) ∨ kor f (a, b) = ((a + b) / 2, b)) ∧ f (kor f (a, b)).1 * f (kor f (a, b)).2 < 0 := ⟨by ring, korak h h0⟩

example := korak_bisekcije (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by norm_num)

/-- Prvi korak.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer1-prvi
besedilo: »Prvi korak: $m = \frac{6 + 8}{2} = 7$, $f(7) \approx +0{,}114$. Ker je $f(7)$ pozitiven kot $f(6)$, je sprememba predznaka v desni polovici: nov interval $[7, 8]$.« -/
theorem primer1_prvi : (6 + 8 : ℝ) / 2 = 7 ∧ |fz 7 - 0.114| < 0.0005 ∧ 0 < fz 7 ∧ 0 < fz 6 ∧ fz 7 * fz 8 < 0 ∧ bis fz 6 8 1 = (7, 8) := by
  have h := e678.2.1; have p := pred
  refine ⟨by norm_num, ?_, p.2.1, p.1, mul_neg_of_pos_of_neg p.2.1 p.2.2.2.2.2, tb.1⟩
  rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Drugi korak.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer1-drugi
besedilo: »Drugi korak: $m = \frac{7 + 8}{2} = 7{,}5$, $f(7{,}5) \approx -0{,}236$. Zdaj je negativen kot $f(8)$, zato ostane leva polovica: $[7;\ 7{,}5]$.« -/
theorem primer1_drugi : (7 + 8 : ℝ) / 2 = 7.5 ∧ |fz 7.5 - -0.236| < 0.0005 ∧ fz 7.5 < 0 ∧ fz 8 < 0 ∧ fz 7 * fz 7.5 < 0 ∧ bis fz 6 8 2 = (7, 7.5) := by
  have h := e678.2.2.1; have p := pred
  refine ⟨by norm_num, ?_, p.2.2.2.2.1, p.2.2.2.2.2, mul_neg_of_pos_of_neg p.2.1 p.2.2.2.2.1, tb.2.1⟩
  rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Odgovor: do ure 7 je koncentracija (od vrha naprej) nad mejo, od 7,5 naprej pod njo.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer1-odgovor
besedilo: »koncentracija pade pod $2\,\mathrm{mg/L}$ med $7$ in $7{,}5$ urami po zaužitju.« -/
theorem primer1_odgovor : (∀ t, 2 ≤ t → t ≤ 7 → 2 < konc t) ∧ ∀ t, 7.5 ≤ t → konc t < 2 := by
  have k : ∀ t, konc t = fz t + 2 := fun t => by simp [konc, fz]
  have p := pred
  refine ⟨fun t h1 h2 => ?_, fun t h => ?_⟩
  · rw [k]; linarith [(poz t).2 ⟨by linarith [hr1.1.2], by linarith [hr2.1.1]⟩]
  · rw [k]; linarith [an.antitoneOn (show (7.5 : ℝ) ∈ Ici 2 by simp; norm_num) (show t ∈ Ici 2 by simp; linarith) h]

example := primer1_odgovor.1 3 (by norm_num) (by norm_num)
example := primer1_odgovor.2 9 (by norm_num)

/-- Predpis za zdravilo: imenovalec je 0 natanko pri t = 2, sicer je tₙ₊₁ ničla tangente.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#predpis-zdravilo
besedilo: »$t_{n+1} = t_n - \dfrac{f(t_n)}{f'(t_n)}$« -/
theorem predpis_zdravilo (t₀ : ℝ) (n : ℕ) : nw fz gz t₀ (n + 1) = nw fz gz t₀ n - fz (nw fz gz t₀ n) / gz (nw fz gz t₀ n) ∧ deriv fz = gz ∧
    (gz (nw fz gz t₀ n) = 0 ↔ nw fz gz t₀ n = 2) := ⟨rfl, dfe, gz0 _⟩

/-- Prvi korak iz t₀ = 8.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer2-prvi
besedilo: »$f(8) \approx -0{,}53475$, $f'(8) \approx -0{,}54947$, količnik $\approx 0{,}97321$, zato $t_1 \approx 8 - 0{,}97321 = 7{,}02679 \approx 7{,}0268$.« -/
theorem primer2_prvi : |fz 8 - -0.53475| < 0.000005 ∧ |gz 8 - -0.54947| < 0.000005 ∧ |fz 8 / gz 8 - 0.97321| < 0.000005 ∧ (8 - 0.97321 : ℝ) = 7.02679 ∧
    |nw fz gz 8 1 - 7.0268| < 0.00005 ∧ |(7.02679 : ℝ) - 7.0268| < 0.00005 := by
  have h := e678.2.2.2.2.2.1; have a := z1
  have e : nw fz gz 8 1 = 8 - fz 8 / gz 8 := rfl
  refine ⟨?_, ?_, ?_, by norm_num, ?_, by norm_num [abs_lt]⟩
  · rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [gz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

/-- Širina intervala po n korakih in pogoj zanjo.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#sirina
besedilo: »Po $n$ korakih je širina $\dfrac{b-a}{2^n}$; zahtevamo $\dfrac{b-a}{2^n} \le \varepsilon$, torej $2^n \ge \dfrac{b-a}{\varepsilon}$.« -/
theorem sirina (f : ℝ → ℝ) (a b ε : ℝ) (he : 0 < ε) (n : ℕ) : (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n ∧ ((b - a) / 2 ^ n ≤ ε ↔ 2 ^ n ≥ (b - a) / ε) := by
  refine ⟨bl f a b n, ?_⟩
  rw [div_le_iff₀ (by positivity), ge_iff_le, div_le_iff₀ he, mul_comm]

example := sirina fz 6 8 1 one_pos 3

/-- Na minuto natančno: najmanjše število razpolovitev.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#na-minuto
besedilo: »Na minuto: $2^n \ge \dfrac{2}{1/60} = 120$. Ker je $2^6 = 64$ premalo in $2^7 = 128$ dovolj, je $n_1 = 7$.« -/
theorem na_minuto : (2 : ℝ) / (1 / 60) = 120 ∧ (2 : ℕ) ^ 6 = 64 ∧ 64 < 120 ∧ (2 : ℕ) ^ 7 = 128 ∧ 120 ≤ 128 ∧ IsLeast {n : ℕ | (bis fz 6 8 n).2 - (bis fz 6 8 n).1 ≤ 1 / 60} 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [bl]; exact naj (by norm_num) (by norm_num) (by norm_num)

/-- Na sekundo natančno.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#na-sekundo
besedilo: »Na sekundo: $2^n \ge \dfrac{2}{1/3600} = 7200$. Ker je $2^{12} = 4096$ premalo in $2^{13} = 8192$ dovolj, je $n_2 = 13$.« -/
theorem na_sekundo : (2 : ℝ) / (1 / 3600) = 7200 ∧ (2 : ℕ) ^ 12 = 4096 ∧ 4096 < 7200 ∧ (2 : ℕ) ^ 13 = 8192 ∧ 7200 ≤ 8192 ∧
    IsLeast {n : ℕ | (bis fz 6 8 n).2 - (bis fz 6 8 n).1 ≤ 1 / 3600} 13 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [bl]; exact naj (by norm_num) (by norm_num) (by norm_num)

/-- Najmanjši števili korakov za obe toleranci; razmerje toleranc je 60, 2⁶ = 64 se od 60 razlikuje za manj kot 7 %.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer3-odgovor
besedilo: »farmacevt potrebuje $7$ korakov, raziskovalec $13$. Šestdesetkrat večja natančnost stane le $6$ korakov več, ker je $2^6 = 64 \approx 60$.« -/
theorem primer3_odgovor : IsLeast {n : ℕ | (bis fz 6 8 n).2 - (bis fz 6 8 n).1 ≤ 1 / 60} 7 ∧ IsLeast {n : ℕ | (bis fz 6 8 n).2 - (bis fz 6 8 n).1 ≤ 1 / 3600} 13 ∧
    (1 / 60 : ℝ) / (1 / 3600) = 60 ∧ 13 - 7 = 6 ∧ (2 : ℕ) ^ 6 = 64 ∧ |(64 : ℝ) / 60 - 1| < 0.07 :=
  ⟨na_minuto.2.2.2.2.2, na_sekundo.2.2.2.2.2, by norm_num, rfl, by norm_num, by norm_num [abs_lt]⟩

/-- pomozno -/
theorem w1 : nw fz gz 0 1 = 0.2 := by norm_num [nw, fz, gz]
/-- pomozno -/
theorem e01 : 0.9048373 < exp (-0.2 / 2) ∧ exp (-0.2 / 2) < 0.9048375 := emz (y := 0.9) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)
/-- pomozno -/
theorem w2 : 0.22337128 < nw fz gz 0 2 ∧ nw fz gz 0 2 < 0.22337135 := by
  have h := e01
  have g0 : 0 < gz 0.2 := by rw [gz]; linarith [h.1]
  have e : nw fz gz 0 2 = 0.2 - fz 0.2 / gz 0.2 := by rw [show nw fz gz 0 2 = nw fz gz 0 1 - fz (nw fz gz 0 1) / gz (nw fz gz 0 1) from rfl, w1]
  rw [e]
  constructor
  · rw [lt_sub_comm, div_lt_iff₀ g0, fz, gz]; linarith [h.1, h.2]
  · rw [sub_lt_comm, lt_div_iff₀ g0, fz, gz]; linarith [h.1, h.2]
/-- pomozno -/
theorem w3 : 0.223665 < nw fz gz 0 3 ∧ nw fz gz 0 3 < 0.22367 := by
  have h := w2
  have k := lev (t := nw fz gz 0 2) (by linarith [hr1.1.1])
  have e : nw fz gz 0 3 = nw fz gz 0 2 - fz (nw fz gz 0 2) / gz (nw fz gz 0 2) := rfl
  refine ⟨?_, by rw [e]; linarith [k.2, hr1.1.2]⟩
  have u := (emz (x := -0.22337135 / 2) (y := 0.888314325) (lo := 0.89432) (hi := 0.9) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)).1
  have v := (emz (x := -0.22337128 / 2) (y := 0.88831436) (lo := 0.8) (hi := 0.8943254) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty]) (by norm_num)).2
  generalize nw fz gz 0 2 = t at *
  have u' : 0.89432 < exp (-t / 2) := u.trans (exp_lt_exp.2 (by linarith))
  have v' : exp (-t / 2) < 0.8943254 := (exp_lt_exp.2 (by linarith)).trans v
  have g0 : 0 < gz t := by rw [gz]; exact mul_pos (by linarith) (by linarith)
  have i : 0.223665 + t ^ 2 / 2 - 0.1118325 * t < 0.22363221 := by nlinarith
  have i0 : 0 < 0.223665 + t ^ 2 / 2 - 0.1118325 * t := by nlinarith
  have j := mul_lt_mul'' v' i (exp_pos _).le i0.le
  rw [e, lt_sub_comm, div_lt_iff₀ g0, fz, gz]
  nlinarith

/-- Prvi korak iz t₀ = 0.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer4-prvi
besedilo: »$f(0) = -2$, $f'(0) = 10$, zato $t_1 = 0 - \frac{-2}{10} = 0{,}2$.« -/
theorem primer4_prvi : fz 0 = -2 ∧ gz 0 = 10 ∧ nw fz gz 0 1 = 0 - (-2) / 10 ∧ (0 - (-2) / 10 : ℝ) = 0.2 := ⟨by simp [fz], by simp [gz], by rw [w1]; norm_num, by norm_num⟩

/-- Vrednosti v t₁ = 0,2.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer4-vrednosti
besedilo: »V $t_1 = 0{,}2$ je $f(0{,}2) \approx -0{,}19033$ in $f'(0{,}2) \approx 8{,}14354$.« -/
theorem primer4_vrednosti : nw fz gz 0 1 = 0.2 ∧ |fz 0.2 - -0.19033| < 0.000005 ∧ |gz 0.2 - 8.14354| < 0.000005 := by
  have h := e01
  refine ⟨w1, ?_, ?_⟩
  · rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [gz, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Drugi korak z zaokroženima vrednostma in natanko, minute ter tretji korak (popravek v urah in v sekundah).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#primer4-drugi
besedilo: »$t_2 = 0{,}2 - \dfrac{-0{,}19033}{8{,}14354} \approx 0{,}2 + 0{,}02337 \approx 0{,}2234\,\mathrm{h}$, kar je $0{,}2234 \cdot 60 \approx 13{,}4$ minute. Zdravilo začne delovati približno $13$ minut po zaužitju. Naslednji korak bi dal $0{,}22367$, popravek je le še $0{,}0003\,\mathrm{h}$, približno sekunda.« -/
theorem primer4_drugi : |(0.19033 / 8.14354 : ℝ) - 0.02337| < 0.000005 ∧ (0.2 - (-0.19033) / 8.14354 : ℝ) = 0.2 + 0.19033 / 8.14354 ∧ |(0.2 + 0.02337 : ℝ) - 0.2234| < 0.00005 ∧
    |nw fz gz 0 2 - 0.2234| < 0.00005 ∧ |(0.2234 * 60 : ℝ) - 13.4| < 0.05 ∧ |r₁ * 60 - 13| < 0.5 ∧ (∀ t, 0 ≤ t → t < r₁ → konc t < 2) ∧
    |nw fz gz 0 3 - 0.22367| < 0.000005 ∧ |nw fz gz 0 3 - nw fz gz 0 2 - 0.0003| < 0.00005 ∧ |(nw fz gz 0 3 - nw fz gz 0 2) * 3600 - 1| < 0.5 := by
  have a := w2; have b := w3; have c := hr1.1
  have k : ∀ t, konc t = fz t + 2 := fun t => by simp [konc, fz]
  refine ⟨by norm_num [abs_lt], by ring, by norm_num [abs_lt], ?_, by norm_num [abs_lt], ?_, fun t _ h => ?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [k]; linarith [mo (show t ∈ Iic 2 by simp; linarith) (show r₁ ∈ Iic 2 by simp; linarith) h, hr1.2]
  all_goals rw [abs_lt]; constructor <;> linarith

example := primer4_drugi.2.2.2.2.2.2.1 0.1 (by norm_num) (by linarith [hr1.1.1])

/-! ## Pogoste napake in povzetek -/

/-- pomozno -/
theorem u1 : -1.7372 < nw fz gz 12 1 ∧ nw fz gz 12 1 < -1.7371 := by
  have h := epz (x := 12 / 2) (y := 0) (lo := 403.4287) (hi := 403.4289) 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])
  have e : nw fz gz 12 1 = 12 - fz 12 / gz 12 := rfl
  rw [e, Nz (by norm_num)]
  constructor <;> norm_num <;> linarith [h.1, h.2]
/-- pomozno -/
theorem kon12 : Tendsto (nw fz gz 12) atTop (𝓝 r₁) := by
  refine (tendsto_add_atTop_iff_nat 1).1 (Tendsto.congr (fun n => (nws fz gz 12 n).symm) (kon1 ?_))
  linarith [u1.2, hr1.1.1]

/-- Iz t₀ = 12 Newton konvergira k r₁, čeprav je začetku bližja r₂.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#daljna-nicla
besedilo: »Iz $t_0 = 12$ tangenta, ki je skoraj vodoravna, pošlje približek na $t_1 \approx -1{,}74$, torej pred zaužitje. Metoda nato konvergira k ničli $0{,}22\,\mathrm{h}$, ne k bližnji $7{,}15\,\mathrm{h}$.« -/
theorem daljna_nicla : |nw fz gz 12 1 - -1.74| < 0.005 ∧ nw fz gz 12 1 < 0 ∧ Tendsto (nw fz gz 12) atTop (𝓝 r₁) ∧ |r₁ - 0.22| < 0.005 ∧
    ¬ Tendsto (nw fz gz 12) atTop (𝓝 r₂) ∧ |r₂ - 7.15| < 0.005 ∧ |12 - r₂| < |12 - r₁| := by
  have a := u1; have b := hr1.1; have c := hr2.1
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, kon12, by rw [abs_lt]; constructor <;> linarith, fun h => by linarith [tendsto_nhds_unique h kon12], by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]; linarith

/-- Pravilni korak pri x² − 2 iz x₀ = 1 je 1,5; z obrnjenim predznakom dobiš 0,5, z obrnjenim ulomkom 3, oboje dlje od √2 kot x₀.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#obrnjen-predpis
besedilo: »Tangenta seka os v $x_n - \frac{f(x_n)}{f'(x_n)}$; preveri na $x^2 - 2$ z $x_0 = 1$, kjer moraš dobiti $1{,}5$.« -/
theorem obrnjen_predpis : (∀ (f : ℝ → ℝ) (f' x y : ℝ), f' ≠ 0 → (f x + f' * (y - x) = 0 ↔ y = x - f x / f')) ∧ (1 - (1 ^ 2 - 2) / (2 * 1) : ℝ) = 1.5 ∧
    (1 + (1 ^ 2 - 2) / (2 * 1) : ℝ) = 0.5 ∧ (1 - (2 * 1) / (1 ^ 2 - 2) : ℝ) = 3 ∧ |1.5 - √2| < |1 - √2| ∧ |1 - √2| < |0.5 - √2| ∧ |1 - √2| < |3 - √2| := by
  have h := s2
  refine ⟨nwt, by norm_num, by norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [abs_of_pos (by linarith), abs_of_neg (by linarith)]; linarith
  · rw [abs_of_neg (by linarith), abs_of_neg (by linarith)]; linarith
  · rw [abs_of_neg (by linarith), abs_of_pos (by linarith)]; linarith

example := obrnjen_predpis.1 (fun x => x ^ 2 - 2) 2 1 1.5 (by norm_num)

/-- pomozno -/
theorem log10 : 3.3 < Real.logb 2 10 ∧ Real.logb 2 10 < 3.35 := by
  constructor
  · rw [Real.lt_logb_iff_rpow_lt (by norm_num) (by norm_num)]
    have : (2 : ℝ) ^ (3.3 : ℝ) = ((2 : ℝ) ^ (33 : ℕ)) ^ (1 / 10 : ℝ) := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    have b : ((10 : ℝ) ^ (10 : ℕ)) ^ (1 / 10 : ℝ) = 10 := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    rw [this]; exact (Real.rpow_lt_rpow (by positivity) (by norm_num) (by norm_num)).trans_eq b
  · rw [Real.logb_lt_iff_lt_rpow (by norm_num) (by norm_num)]
    have : (2 : ℝ) ^ (3.35 : ℝ) = ((2 : ℝ) ^ (67 : ℕ)) ^ (1 / 20 : ℝ) := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    have b : ((10 : ℝ) ^ (20 : ℕ)) ^ (1 / 20 : ℝ) = 10 := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
    rw [this]; exact b.symm.trans_lt (Real.rpow_lt_rpow (by positivity) (by norm_num) (by norm_num))

/-- Decimalka zahteva log₂ 10 razpolovitev (2ˣ = 10); deset razpolovitev zmanjša širino na manj kot tisočinko, desetih decimalk pa ne da.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#deset-korakov
besedilo: »Korak napako le razpolovi, za decimalko jih potrebuješ okoli $3{,}3$. Deset korakov da približno tri decimalke, ker je $2^{10} = 1024$.« -/
theorem deset_korakov (L : ℝ) (hL : 0 < L) : (∀ n : ℕ, L / 2 ^ (n + 1) = L / 2 ^ n / 2) ∧ (∀ x : ℝ, (2 : ℝ) ^ x = 10 ↔ x = Real.logb 2 10) ∧ |Real.logb 2 10 - 3.3| < 0.05 ∧
    (2 : ℕ) ^ 10 = 1024 ∧ L / 2 ^ 10 < L * 10⁻¹ ^ 3 ∧ L * 10⁻¹ ^ 10 < L / 2 ^ 10 := by
  have h := log10
  refine ⟨fun n => by rw [pow_succ]; ring, fun x => ?_, by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num; linarith, by norm_num; linarith⟩
  rw [eq_comm (a := x), Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num)]

example := deset_korakov 1 one_pos

/-- Lokalna kvadratična konvergenca. Pogoja sta enostavna ničla (f'(r) ≠ 0) in f dvakrat zvezno odvedljiva v okolici r; kvocient napak je smiseln, dokler noben
približek ni natanko r.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kvadraticna
besedilo: »Newtonova metoda: $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$. Potrebuje odvod in dober začetni približek; blizu ničle z $f'(r) \neq 0$ kvadratična konvergenca« -/
theorem kvadraticna (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : ∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    (∀ n, nw f (deriv f) x₀ (n + 1) = nw f (deriv f) x₀ n - f (nw f (deriv f) x₀ n) / deriv f (nw f (deriv f) x₀ n)) ∧ Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧
      ((∀ n, nw f (deriv f) x₀ n ≠ r) → Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|)) := by
  obtain ⟨δ, hd, H⟩ := nwk h h0 h1
  exact ⟨δ, hd, fun x hx => ⟨fun n => rfl, H x hx⟩⟩

example := kvadraticna fz r₂ (c2f r₂) hr2.2 (by rw [dfe]; exact fun e => by linarith [(gz0 r₂).1 e, hr2.1.1])

/-- Zdravilo deluje (c ≥ 2) natanko med obema ničlama.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#deluje
besedilo: »zdravilo s $c(t) = 10\,t\,e^{-t/2}$ deluje od približno $0{,}22\,\mathrm{h}$ do $7{,}15\,\mathrm{h}$ po zaužitju.« -/
theorem deluje : (∀ t, 2 ≤ konc t ↔ r₁ ≤ t ∧ t ≤ r₂) ∧ |r₁ - 0.22| < 0.005 ∧ |r₂ - 7.15| < 0.005 := by
  refine ⟨fun t => ?_, dve_nicli.2.2.1, dve_nicli.2.2.2.1⟩
  have k : konc t = fz t + 2 := by simp [konc, fz]
  have : 2 ≤ konc t ↔ 0 < fz t ∨ fz t = 0 := by rw [k]; constructor <;> intro h; exacts [(lt_or_eq_of_le (by linarith : 0 ≤ fz t)).imp id Eq.symm, by rcases h with h | h <;> linarith]
  have a := hr1.1; have b := hr2.1
  rw [this, poz, nic]
  constructor
  · rintro (h | h | h)
    · exact ⟨h.1.le, h.2.le⟩
    · rw [h]; exact ⟨le_rfl, by linarith⟩
    · rw [h]; exact ⟨by linarith, le_rfl⟩
  · rintro ⟨h1, h2⟩
    rcases h1.eq_or_lt with e | e
    · exact Or.inr (Or.inl e.symm)
    · rcases h2.eq_or_lt with e' | e'
      · exact Or.inr (Or.inr e')
      · exact Or.inl ⟨e, e'⟩

/-! ## Za izpit -/

/-- Bolzanov izrek; obrat ne velja: na [0, 12] ima zvezna f ničlo, čeprav je f(0)f(12) > 0.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#bolzano
besedilo: »Bolzanov izrek (izrek o vmesnih vrednostih) s pogojema: $f$ zvezna na $[a, b]$ in $f(a)\,f(b) < 0$; zakaj obrat ne velja;« -/
theorem bolzano : (∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Icc a b) → f a * f b < 0 → ∃ r ∈ Ioo a b, f r = 0) ∧
    ContinuousOn fz (Icc 0 12) ∧ 0 < fz 0 * fz 12 ∧ ∃ r ∈ Ioo (0 : ℝ) 12, fz r = 0 :=
  ⟨fun _ _ _ h1 h2 h3 => bol h1 h2 h3, cfz.continuousOn, mul_pos_of_neg_of_neg krajisci.2.2.1 krajisci.2.2.2, r₁, ⟨by linarith [hr1.1.1], by linarith [hr1.1.2]⟩, hr1.2⟩

example := bolzano.1 (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)

/-- Izpeljava iz tangente: premica skozi (xₙ, f(xₙ)) z naklonom f'(xₙ) ≠ 0 seka os natanko v xₙ₊₁. Pri f'(xₙ) = 0 in f(xₙ) ≠ 0 presečišča ni.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#izpeljava-newton
besedilo: »izpeljavo Newtonove formule $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$ iz enačbe tangente« -/
theorem izpeljava_newton (f : ℝ → ℝ) (x d : ℝ) (h : HasDerivAt f d x) : (d ≠ 0 → ∀ y, 0 = f x + d * (y - x) ↔ y = x - f x / deriv f x) ∧
    (d = 0 → f x ≠ 0 → ∀ y, 0 ≠ f x + d * (y - x)) := by
  rw [h.deriv]
  exact ⟨fun hd y => by rw [eq_comm]; exact nwt f d x y hd, fun hd hf y => by rw [hd, zero_mul, add_zero]; exact hf.symm⟩

example := (izpeljava_newton fz 8 _ (dfz 8)).1 (fun e => by linarith [(gz0 8).1 e]) 7
example := (izpeljava_newton fz 2 _ (dfz 2)).2 ((gz0 2).2 rfl) (fun e => by have := vrh_tangenta.2.2 2; rw [e] at this; simp at this) 7

/-! ### Naloga 1 -/

/-- Van der Waalsova funkcija. -/
noncomputable def Fv (p a b q V : ℝ) : ℝ := (p + a / V ^ 2) * (V - b) - q
/-- Podatki naloge: p = 50, a = 3,640, b = 0,04267, RT = 0,083145 · 350. -/
noncomputable def Fw (V : ℝ) : ℝ := Fv 50 3.640 0.04267 (0.083145 * 350) V
/-- Odvod. -/
noncomputable def Gw (V : ℝ) : ℝ := 50 - 3.640 / V ^ 2 + 2 * 3.640 * 0.04267 / V ^ 3

/-- pomozno -/
theorem dFv (p a b q V : ℝ) (hV : V ≠ 0) : HasDerivAt (Fv p a b q) (p - a / V ^ 2 + 2 * a * b / V ^ 3) V := by
  have := ((((hasDerivAt_const V a).div (hasDerivAt_pow 2 V) (pow_ne_zero 2 hV)).const_add p).mul ((hasDerivAt_id V).sub_const b)).sub_const q
  refine this.congr_deriv ?_
  simp only [id, Pi.div_apply]; field_simp; push_cast; ring

/-- Van der Waalsova enačba (V ≠ 0) kot iskanje ničle; z zmnoženim oklepajem.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#van-der-waals
besedilo: »$$\left(p + \frac{a_{\mathrm{w}}}{V^2}\right)(V - b_{\mathrm{w}}) = RT,$$« -/
theorem van_der_waals (p a b q V : ℝ) : (p + a / V ^ 2) * (V - b) = q ↔ Fv p a b q V = 0 := by rw [Fv, sub_eq_zero]

/-- Zmnožena oblika.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vdw-zmnozeno
besedilo: »Funkcija: $f(V) = \left(p + \frac{a_{\mathrm{w}}}{V^2}\right)(V - b_{\mathrm{w}}) - RT$. Zmnožimo: $f(V) = pV - pb_{\mathrm{w}} + \frac{a_{\mathrm{w}}}{V} - \frac{a_{\mathrm{w}}b_{\mathrm{w}}}{V^2} - RT$.« -/
theorem vdw_zmnozeno (p a b R T V : ℝ) (hV : V ≠ 0) : Fv p a b (R * T) V = (p + a / V ^ 2) * (V - b) - R * T ∧ Fv p a b (R * T) V = p * V - p * b + a / V - a * b / V ^ 2 - R * T := by
  refine ⟨rfl, ?_⟩
  rw [Fv]; field_simp; ring

example := vdw_zmnozeno 50 3.64 0.04267 0.083145 350 0.5 (by norm_num)

/-- Odvod van der Waalsove funkcije.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vdw-odvod
besedilo: »Odvod: $f'(V) = p - \frac{a_{\mathrm{w}}}{V^2} + \frac{2a_{\mathrm{w}}b_{\mathrm{w}}}{V^3}$, kjer je $2a_{\mathrm{w}}b_{\mathrm{w}} = 2 \cdot 3{,}640 \cdot 0{,}04267 \approx 0{,}31064$.« -/
theorem vdw_odvod (p a b q V : ℝ) (hV : V ≠ 0) : HasDerivAt (Fv p a b q) (p - a / V ^ 2 + 2 * a * b / V ^ 3) V ∧ |(2 * 3.640 * 0.04267 : ℝ) - 0.31064| < 0.000005 :=
  ⟨dFv p a b q V hV, by norm_num [abs_lt]⟩

example := vdw_odvod 50 3.64 0.04267 29.1 0.5 (by norm_num)

/-- Natančna vrednost je 29,10075, torej natanko na polovici zadnjega mesta (meja je zato z ≤).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#desna-stran
besedilo: »Desna stran: $RT = 0{,}083145 \cdot 350 \approx 29{,}1008\,\mathrm{L\,bar/mol}$.« -/
theorem desna_stran : (0.083145 * 350 : ℝ) = 29.10075 ∧ |(29.10075 : ℝ) - 29.1008| ≤ 0.00005 := by norm_num [abs_le]

/-- Idealni plin pV = RT ima V₀ = RT/p.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#idealni-plin
besedilo: »Začetni približek (idealni plin): $V_0 = \frac{RT}{p} = \frac{29{,}1008}{50} \approx 0{,}5820\,\mathrm{L/mol}$.« -/
theorem idealni_plin (V : ℝ) : (50 * V = 0.083145 * 350 ↔ V = 0.083145 * 350 / 50) ∧ |(0.083145 * 350 / 50 : ℝ) - 0.5820| < 0.00005 ∧ |(29.1008 / 50 : ℝ) - 0.5820| < 0.00005 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [eq_div_iff (by norm_num), mul_comm]

/-- Prvi korak z zaokroženim V₀ = 0,5820 in z natančnim V₀ = RT/p.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vdw-prvi
besedilo: »Prvi korak: $f(0{,}5820) \approx 3{,}6615$, $f'(0{,}5820) \approx 40{,}830$, količnik $\approx 0{,}08968$, zato $V_1 \approx 0{,}5820 - 0{,}08968 = 0{,}49232 \approx 0{,}4923$.« -/
theorem vdw_prvi : |Fw 0.5820 - 3.6615| < 0.00005 ∧ |Gw 0.5820 - 40.830| < 0.0005 ∧ |Fw 0.5820 / Gw 0.5820 - 0.08968| < 0.000005 ∧ (0.5820 - 0.08968 : ℝ) = 0.49232 ∧
    |(0.49232 : ℝ) - 0.4923| < 0.00005 ∧ |nw Fw Gw (0.083145 * 350 / 50) 1 - 0.4923| < 0.00005 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Fw, Gw, Fv, nw, abs_lt]

/-- Drugi korak z zaokroženim V₁ = 0,4923.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vdw-drugi
besedilo: »Drugi korak: $f(0{,}4923) \approx 0{,}13375$, $f'(0{,}4923) \approx 37{,}585$, količnik $\approx 0{,}00356$, zato $V_2 \approx 0{,}4923 - 0{,}00356 = 0{,}48874 \approx 0{,}4887$.« -/
theorem vdw_drugi : |Fw 0.4923 - 0.13375| < 0.000005 ∧ |Gw 0.4923 - 37.585| < 0.0005 ∧ |Fw 0.4923 / Gw 0.4923 - 0.00356| < 0.000005 ∧ (0.4923 - 0.00356 : ℝ) = 0.48874 ∧
    |(0.48874 : ℝ) - 0.4887| < 0.00005 ∧ |nw Fw Gw (0.083145 * 350 / 50) 2 - 0.4887| < 0.00005 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Fw, Gw, Fv, nw, abs_lt]

/-- Kompresijski faktor: Z = V/V_id, prostornina je za 1 − Z manjša od idealne (V_id = RT/p).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kompresijski-faktor
besedilo: »$Z = \frac{50 \cdot 0{,}4887}{29{,}1008} \approx 0{,}840$. Ker je $Z < 1$, je prostornina realnega plina za približno $16\,\%$ manjša od idealne« -/
theorem kompresijski_faktor : |(50 * 0.4887 / 29.1008 : ℝ) - 0.840| < 0.0005 ∧ (50 * 0.4887 / 29.1008 : ℝ) < 1 ∧
    ∀ p V q : ℝ, 0 < p → 0 < q → (p * V / q < 1 ↔ V < q / p) ∧ (q / p - V) / (q / p) = 1 - p * V / q ∧ |(1 - 50 * 0.4887 / 29.1008 : ℝ) - 0.16| < 0.005 := by
  refine ⟨by norm_num [abs_lt], by norm_num, fun p V q hp hq => ⟨?_, by field_simp, by norm_num [abs_lt]⟩⟩
  rw [div_lt_one hq, lt_div_iff₀ hp, mul_comm]

example := kompresijski_faktor.2.2 50 0.4887 29.1008 (by norm_num) (by norm_num)

/-- Bisekcija na [0,4; 0,6].
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#vdw-bisekcija
besedilo: »Bisekcija: $f(0{,}4) \approx -3{,}105$ in $f(0{,}6) \approx +4{,}401$, predznaka sta različna. Zahtevamo $\frac{0{,}2}{2^n} \le 10^{-4}$, torej $2^n \ge 2000$. Ker je $2^{10} = 1024$ premalo in $2^{11} = 2048$ dovolj, je $n = 11$.« -/
theorem vdw_bisekcija : |Fw 0.4 - -3.105| < 0.0005 ∧ |Fw 0.6 - 4.401| < 0.0005 ∧ Fw 0.4 * Fw 0.6 < 0 ∧ (∀ n : ℕ, (0.2 : ℝ) / 2 ^ n ≤ 10⁻¹ ^ 4 ↔ (2 : ℝ) ^ n ≥ 2000) ∧
    (2 : ℕ) ^ 10 = 1024 ∧ 1024 < 2000 ∧ (2 : ℕ) ^ 11 = 2048 ∧ 2000 ≤ 2048 ∧ IsLeast {n : ℕ | (bis Fw 0.4 0.6 n).2 - (bis Fw 0.4 0.6 n).1 ≤ 10⁻¹ ^ 4} 11 := by
  refine ⟨by norm_num [Fw, Fv, abs_lt], by norm_num [Fw, Fv, abs_lt], by norm_num [Fw, Fv], fun n => ?_, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  · rw [div_le_iff₀ (by positivity)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · simp only [bl]; exact naj (by norm_num) (by norm_num) (by norm_num)

/-! ### Naloga 2 -/

/-- Tangenta: premica skozi (xₙ, f(xₙ)) z naklonom f'(xₙ); razlika f(x) − y je ob xₙ manjšega reda kot x − xₙ, in ta lastnost premico skozi točko enolično določa.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#tangenta
besedilo: »Tangenta na graf $f$ v točki $(x_n, f(x_n))$ ima enačbo $y = f(x_n) + f'(x_n)\,(x - x_n)$.« -/
theorem tangenta (f : ℝ → ℝ) (x₀ d : ℝ) (h : HasDerivAt f d x₀) (k : ℝ) : (fun x => f x - (f x₀ + k * (x - x₀))) =o[𝓝 x₀] (fun x => x - x₀) ↔ k = d := by
  have e : (fun x => f x - (f x₀ + k * (x - x₀))) = fun x => f x - f x₀ - (x - x₀) • k := by funext x; rw [smul_eq_mul]; ring
  rw [e, ← hasDerivAt_iff_isLittleO]
  exact ⟨fun h' => h'.unique h, fun e => e ▸ h⟩

example := tangenta fz 8 _ (dfz 8) 3

/-- Presečišče tangente z osjo x: točka (z, 0) je na tangenti natanko tedaj, ko velja enačba.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#presecisce
besedilo: »$0 = f(x_n) + f'(x_n)\,(x_{n+1} - x_n)$.« -/
theorem presecisce (f : ℝ → ℝ) (x d : ℝ) (hd : d ≠ 0) : 0 = f x + d * (x - f x / d - x) ∧ ∃! z, 0 = f x + d * (z - x) :=
  ⟨((nwt f d x _ hd).2 rfl).symm, x - f x / d, ((nwt f d x _ hd).2 rfl).symm, fun z hz => (nwt f d x z hd).1 hz.symm⟩

example := presecisce fz 8 2 (by norm_num)

/-- Rešitev za xₙ₊₁.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#deljenje
besedilo: »Če je $f'(x_n) \ne 0$, delimo: $x_{n+1} - x_n = -\frac{f(x_n)}{f'(x_n)}$, torej $x_{n+1} = x_n - \frac{f(x_n)}{f'(x_n)}$.« -/
theorem deljenje (f : ℝ → ℝ) (x d z : ℝ) (hd : d ≠ 0) : (0 = f x + d * (z - x) ↔ z - x = -(f x / d)) ∧ (z - x = -(f x / d) ↔ z = x - f x / d) := by
  have a : z - x = -(f x / d) ↔ z = x - f x / d := by constructor <;> intro h <;> linarith
  exact ⟨by rw [a, eq_comm]; exact nwt f d x z hd, a⟩

example := deljenje fz 8 2 3 (by norm_num)

/-- Pogoja se ohranjata (dokler sredina ni sama ničla, takrat je iskanje končano), ničla ostane ujeta v vseh intervalih.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#bisekcija-ujeta
besedilo: »Bisekcija: če je $f$ zvezna na $[a, b]$ in je $f(a)\,f(b) < 0$, po Bolzanovem izreku obstaja ničla $r \in (a, b)$. V vsakem koraku obdržimo polovico, na kateri se predznak še menja, zato pogoja veljata tudi na novem intervalu in ničla ostane ujeta.« -/
theorem bisekcija_ujeta (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) : (∃ r ∈ Ioo a b, f r = 0) ∧
    ((∀ n, f (sre f a b n) ≠ 0) → ∀ n, f (bis f a b n).1 * f (bis f a b n).2 < 0 ∧ ContinuousOn f (Icc (bis f a b n).1 (bis f a b n).2)) ∧
    ∃ r ∈ Icc a b, f r = 0 ∧ ∀ n, (bis f a b n).1 ≤ r ∧ r ≤ (bis f a b n).2 := by
  obtain ⟨r, h1, h2, h3, -⟩ := bk hab hf h
  have m1 : Monotone fun n => (bis f a b n).1 := monotone_nat_of_le_succ fun n => (bm hab n).1
  have m2 : Antitone fun n => (bis f a b n).2 := antitone_nat_of_succ_le fun n => (bm hab n).2.1
  exact ⟨bol hab hf h, fun h0 n => ⟨bzs h h0 n, hf.mono (Icc_subset_Icc (m1 (Nat.zero_le n)) (m2 (Nat.zero_le n)))⟩, r, h1, h2, h3⟩

example := bisekcija_ujeta (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)
/-- Priča: pri √2 nobena sredina (racionalno število) ni ničla.
pomozno -/
theorem sred_rac (n : ℕ) : sre (fun x => x ^ 2 - 2) 1 2 n ^ 2 - 2 ≠ 0 := by
  have q : ∀ n, ∃ u v : ℚ, bis (fun x => x ^ 2 - 2) 1 2 n = ((u : ℝ), (v : ℝ)) := fun n => by
    induction n with
    | zero => exact ⟨1, 2, by norm_num [bis]⟩
    | succ n ih =>
      obtain ⟨u, v, e⟩ := ih
      rw [bis, e, kor]
      split_ifs
      · exact ⟨u, (u + v) / 2, by push_cast; rfl⟩
      · exact ⟨(u + v) / 2, v, by push_cast; rfl⟩
  obtain ⟨u, v, e⟩ := q n
  rw [sre, e]
  intro h
  have i := irrational_sqrt_two
  have : |((u + v) / 2 : ℝ)| = √2 := by rw [← Real.sqrt_sq_eq_abs]; congr 1; simpa [sub_eq_zero] using h
  exact i ⟨|(u + v) / 2|, by push_cast; exact this⟩
example := (bisekcija_ujeta (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)).2.1 sred_rac 5

/-- Ocena napake sredine in konvergenca za vsako zvezno funkcijo z različnima predznakoma.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#ocena-napake
besedilo: »po $n$ korakih je širina intervala $\frac{b-a}{2^n}$, njegova sredina pa je od ničle oddaljena največ $\frac{b-a}{2^{n+1}}$. Ta meja gre proti $0$, zato bisekcija konvergira za vsako tako funkcijo, in sicer linearno.« -/
theorem ocena_napake (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) : (∀ n, (bis f a b n).2 - (bis f a b n).1 = (b - a) / 2 ^ n) ∧
    Tendsto (fun n : ℕ => (b - a) / 2 ^ (n + 1)) atTop (𝓝 0) ∧ (∀ n : ℕ, (b - a) / 2 ^ (n + 1 + 1) = 1 / 2 * ((b - a) / 2 ^ (n + 1))) ∧
    ∃ r, f r = 0 ∧ (∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ (n + 1)) ∧ Tendsto (sre f a b) atTop (𝓝 r) := by
  obtain ⟨r, h1, h2, h3, -, -, h4, h5⟩ := bk hab hf h
  refine ⟨bl f a b, ?_, fun n => by rw [pow_succ _ (n + 1)]; ring, r, h2, h5, h4⟩
  have := ((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num)).const_mul (b - a)).comp (tendsto_add_atTop_nat 1)
  rw [mul_zero] at this
  exact this.congr fun n => by simp only [Function.comp, one_div, inv_pow, div_eq_mul_inv, one_mul]

example := ocena_napake (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)

/-- Vodoravna tangenta zunaj osi (f(xₙ) ≠ 0; če je f(xₙ) = 0, je xₙ že ničla) osi ne seka. Konvergenca k drugi ničli: zdravilo iz t₀ = 12. Brez konvergence: x³ − 2x + 2 iz x₀ = 0 skače med 0 in 1.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#brez-zagotovila
besedilo: »Če je $f'(x_n) = 0$ in $f(x_n) \neq 0$, tangenta osi ne seka« -/
theorem brez_zagotovila : (∀ (f : ℝ → ℝ) (x : ℝ), HasDerivAt f 0 x → f x ≠ 0 → ∀ z, f x + 0 * (z - x) ≠ 0) ∧ Tendsto (nw fz gz 12) atTop (𝓝 r₁) ∧ |12 - r₂| < |12 - r₁| ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3 - 2 * x + 2) (3 * x ^ 2 - 2) x) ∧
    ∀ n, nw (fun x : ℝ => x ^ 3 - 2 * x + 2) (fun x => 3 * x ^ 2 - 2) 0 (2 * n) = 0 ∧ nw (fun x : ℝ => x ^ 3 - 2 * x + 2) (fun x => 3 * x ^ 2 - 2) 0 (2 * n + 1) = 1 := by
  refine ⟨fun f x _ h z => by simpa using h, kon12, daljna_nicla.2.2.2.2.2.2, fun x => ?_, fun n => ?_⟩
  · refine (((hasDerivAt_pow 3 x).sub ((hasDerivAt_id x).const_mul 2)).add_const 2).congr_deriv ?_
    norm_num
  · have s : ∀ n, nw (fun x : ℝ => x ^ 3 - 2 * x + 2) (fun x => 3 * x ^ 2 - 2) 0 (2 * n) = 0 → nw (fun x : ℝ => x ^ 3 - 2 * x + 2) (fun x => 3 * x ^ 2 - 2) 0 (2 * n + 1) = 1 := fun n h => by
      rw [nw, h]; norm_num
    induction n with
    | zero => exact ⟨rfl, s 0 rfl⟩
    | succ n ih =>
      have : nw (fun x : ℝ => x ^ 3 - 2 * x + 2) (fun x => 3 * x ^ 2 - 2) 0 (2 * (n + 1)) = 0 := by
        rw [show 2 * (n + 1) = 2 * n + 1 + 1 by ring, nw, ih.2]; norm_num
      exact ⟨this, s _ this⟩

example := brez_zagotovila.1 fz 2 vrh_tangenta.1 (fun e => by have := vrh_tangenta.2.2 2; rw [e] at this; simp at this) 7

/-- Zagotovilo v okolici enostavne ničle. Zunaj okolice odpove (zdravilo iz t₀ = 12 ne pride do r₂), pri ničli z f'(r) = 0 pa red ni kvadratičen (x²: eₙ₊₁/eₙ² raste čez vse meje).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#okolica
besedilo: »kvadratična konvergenca Newtonove metode je zagotovljena le v dovolj majhni okolici enostavne ničle ($f'(r) \ne 0$, $f$ dvakrat zvezno odvedljiva)« -/
theorem okolica (f : ℝ → ℝ) (r : ℝ) (h : ContDiffAt ℝ 2 f r) (h0 : f r = 0) (h1 : deriv f r ≠ 0) : (∃ δ > 0, ∀ x₀, |x₀ - r| < δ →
    Tendsto (nw f (deriv f) x₀) atTop (𝓝 r) ∧ ((∀ n, nw f (deriv f) x₀ n ≠ r) →
      Tendsto (fun n => |nw f (deriv f) x₀ (n + 1) - r| / |nw f (deriv f) x₀ n - r| ^ 2) atTop (𝓝 |iteratedDeriv 2 f r / (2 * deriv f r)|))) ∧
    ¬ Tendsto (nw fz gz 12) atTop (𝓝 r₂) ∧ ∀ x : ℝ, x ≠ 0 → Tendsto (fun n => |nw (fun x => x ^ 2) (fun x => 2 * x) x (n + 1)| / |nw (fun x => x ^ 2) (fun x => 2 * x) x n| ^ 2) atTop atTop := by
  refine ⟨nwk h h0 h1, daljna_nicla.2.2.2.2.1, fun x hx => ?_⟩
  have e : ∀ n, nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) x n = x / 2 ^ n := fun n => by
    induction n with
    | zero => simp [nw]
    | succ n ih => rw [nw, ih]; field_simp; ring
  have t := (tendsto_pow_atTop_atTop_of_one_lt (r := (2 : ℝ)) (by norm_num)).atTop_mul_const (show 0 < 1 / (2 * |x|) by positivity)
  refine t.congr fun n => ?_
  have := abs_pos.2 hx
  rw [e, e, abs_div, abs_div, abs_of_pos (show (0 : ℝ) < 2 ^ n by positivity), abs_of_pos (show (0 : ℝ) < 2 ^ (n + 1) by positivity), pow_succ]
  field_simp

example := okolica fz r₂ (c2f r₂) hr2.2 (by rw [dfe]; exact fun e => by linarith [(gz0 r₂).1 e, hr2.1.1])
example := (okolica fz r₂ (c2f r₂) hr2.2 (by rw [dfe]; exact fun e => by linarith [(gz0 r₂).1 e, hr2.1.1])).2.2 1 one_ne_zero

/-! ### Naloga 3 -/

/-- Newtonov korak za x² − 2.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#koren-korak
besedilo: »Za $f(x) = x^2 - 2$ je $f'(x) = 2x$, zato $x_{n+1} = x_n - \frac{x_n^2 - 2}{2x_n} = \frac{x_n^2 + 2}{2x_n}$.« -/
theorem koren_korak (x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun x : ℝ => x ^ 2 - 2) (2 * x) x ∧ x - (x ^ 2 - 2) / (2 * x) = (x ^ 2 + 2) / (2 * x) := ⟨dsq 2 x, by field_simp; ring⟩

example := koren_korak 1.5 (by norm_num)

/-- pomozno -/
theorem kvn (x : ℝ) (hx : x ≠ 0) : x - (x ^ 2 - 2) / (2 * x) - √2 = (x - √2) ^ 2 / (2 * x) := by
  have : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  field_simp; linear_combination -this

/-- Nova napaka je (stara napaka)²/(2xₙ); limita faktorja pri xₙ → √2 je C = 1/(2√2).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#koren-napaka
besedilo: »Odštejemo $\sqrt{2}$: $x_{n+1} - \sqrt{2} = \frac{x_n^2 - 2\sqrt{2}\,x_n + 2}{2x_n} = \frac{(x_n - \sqrt{2})^2}{2x_n}$. Nova napaka je sorazmerna s kvadratom stare, kar je kvadratična konvergenca s $C \approx \frac{1}{2\sqrt{2}} \approx 0{,}354$.« -/
theorem koren_napaka (x : ℝ) (hx : x ≠ 0) : x - (x ^ 2 - 2) / (2 * x) - √2 = (x ^ 2 - 2 * √2 * x + 2) / (2 * x) ∧ x - (x ^ 2 - 2) / (2 * x) - √2 = (x - √2) ^ 2 / (2 * x) ∧
    Tendsto (fun x : ℝ => 1 / (2 * x)) (𝓝 √2) (𝓝 (1 / (2 * √2))) ∧ |1 / (2 * √2) - 0.354| < 0.0005 := by
  have h := s2
  have e : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  refine ⟨?_, kvn x hx, ?_, ?_⟩
  · rw [kvn x hx]; congr 1; linear_combination e
  · exact tendsto_const_nhds.div (tendsto_id.const_mul 2) (by positivity)
  · have : 1 / (2 * √2) = √2 / 4 := by field_simp; linear_combination -2 * e
    rw [this, abs_lt]; constructor <;> linarith

example := koren_napaka 1.5 (by norm_num)

/-- Začetna napaka.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#koren-e0
besedilo: »Začetna napaka: $e_0 = 1{,}5 - \sqrt{2} \approx 0{,}0858$.« -/
theorem koren_e0 : |(1.5 - √2) - 0.0858| < 0.00005 := by have h := s2; rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem v1 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 1 = 17 / 12 := by norm_num [nw]
/-- pomozno -/
theorem v2 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 2 = 577 / 408 := by norm_num [nw]
/-- pomozno -/
theorem v3 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 3 = 665857 / 470832 := by norm_num [nw]

/-- Prvi korak in preverba s formulo za napako.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#koren-x1
besedilo: »Prvi korak: $x_1 = \frac{1{,}5^2 + 2}{2 \cdot 1{,}5} = \frac{4{,}25}{3} \approx 1{,}416667$, napaka $e_1 \approx 0{,}00245$. Preverimo: $\frac{0{,}0858^2}{3} \approx 0{,}00245$.« -/
theorem koren_x1 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 1 = (1.5 ^ 2 + 2) / (2 * 1.5) ∧ ((1.5 ^ 2 + 2) / (2 * 1.5) : ℝ) = 4.25 / 3 ∧ |(4.25 / 3 : ℝ) - 1.416667| < 0.0000005 ∧
    |(|4.25 / 3 - √2| - 0.00245)| < 0.000005 ∧ |(0.0858 ^ 2 / 3 : ℝ) - 0.00245| < 0.000005 ∧ 4.25 / 3 - √2 = (1.5 - √2) ^ 2 / 3 := by
  have h := s2
  refine ⟨by rw [v1]; norm_num, by norm_num, by norm_num [abs_lt], ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_of_pos (a := 4.25 / 3 - √2) (by linarith), abs_lt]; constructor <;> linarith
  · have : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
    linear_combination -(1 / 3) * this

/-- Drugi in tretji korak z napakama.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#koren-x2
besedilo: »$x_2 = \frac{577}{408} \approx 1{,}4142157$, napaka $e_2 \approx 2{,}1 \cdot 10^{-6}$. Naslednja bi bila že $1{,}6 \cdot 10^{-12}$« -/
theorem koren_x2 : nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 2 = 577 / 408 ∧ |(577 / 408 : ℝ) - 1.4142157| < 0.00000005 ∧
    |(|nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 2 - √2| - 2.1 * 10⁻¹ ^ 6)| < 0.05 * 10⁻¹ ^ 6 ∧
    |(|nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1.5 3 - √2| - 1.6 * 10⁻¹ ^ 12)| < 0.05 * 10⁻¹ ^ 12 := by
  have h : 1.41421356237309 < √2 ∧ √2 < 1.4142135623731 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), s2.2⟩
  rw [v2, v3]
  refine ⟨rfl, by norm_num [abs_lt], ?_, ?_⟩
  · rw [abs_of_pos (a := _ - √2) (by linarith), abs_lt]; constructor <;> linarith
  · rw [abs_of_pos (a := _ - √2) (by linarith), abs_lt]; constructor <;> linarith

/-- Newton za x²: približki se natanko razpolavljajo (kot širina intervala pri bisekciji).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#dvojna-korak
besedilo: »Za $g(x) = x^2$ je $g'(x) = 2x$, zato $x_{n+1} = x_n - \frac{x_n^2}{2x_n} = \frac{x_n}{2}$. Ničla je $r = 0$, torej $e_{n+1} = \frac{1}{2}\,e_n$: napaka se le razpolavlja, konvergenca je linearna, enako počasna kot pri bisekciji.« -/
theorem dvojna_korak (x : ℝ) (hx : x ≠ 0) : HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x ∧ x - x ^ 2 / (2 * x) = x / 2 ∧ (x ^ 2 = 0 ↔ x = 0) ∧
    ∀ n, |nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) x (n + 1) - 0| = 1 / 2 * |nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) x n - 0| := by
  refine ⟨by simpa using hasDerivAt_pow 2 x, by field_simp; ring, by simp, fun n => ?_⟩
  have e : ∀ y : ℝ, y - y ^ 2 / (2 * y) = 1 / 2 * y := fun y => by
    rcases eq_or_ne y 0 with rfl | h
    · simp
    · field_simp; ring
  rw [nw, e, sub_zero, sub_zero, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]

example := dvojna_korak 1 one_ne_zero

/-- Število korakov iz x₀ = 1: napaka je natanko 1/2ⁿ.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#dvojna-koraki
besedilo: »Število korakov: $e_n = \frac{1}{2^n} \le 10^{-6}$, torej $2^n \ge 10^6$. Ker je $2^{19} = 524\,288$ premalo in $2^{20} = 1\,048\,576$ dovolj, je $n = 20$.« -/
theorem dvojna_koraki : (∀ n, |nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) 1 n - 0| = 1 / 2 ^ n) ∧ (∀ n : ℕ, (1 : ℝ) / 2 ^ n ≤ 10⁻¹ ^ 6 ↔ (2 : ℝ) ^ n ≥ 10 ^ 6) ∧
    (2 : ℕ) ^ 19 = 524288 ∧ 524288 < 10 ^ 6 ∧ (2 : ℕ) ^ 20 = 1048576 ∧ 10 ^ 6 ≤ 1048576 ∧ IsLeast {n | |nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) 1 n - 0| ≤ 10⁻¹ ^ 6} 20 := by
  have a : ∀ n, |nw (fun x : ℝ => x ^ 2) (fun x => 2 * x) 1 n - 0| = 1 / 2 ^ n := fun n => by
    induction n with
    | zero => simp [nw]
    | succ n ih => rw [(dvojna_korak 1 one_ne_zero).2.2.2, ih, pow_succ]; field_simp
  refine ⟨a, fun n => ?_, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  · rw [div_le_iff₀ (by positivity)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · simp only [a]; exact naj one_pos (by norm_num) (by norm_num)

/-- Enostavna ničla √2 in dvojna ničla 0 (g(0) = g'(0) = 0, g''(0) ≠ 0); števec in imenovalec popravka gresta oba proti 0, napaka se le razpolavlja.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#utemeljitev
besedilo: »$\sqrt{2}$ je enostavna ničla, $f'(\sqrt{2}) = 2\sqrt{2} \ne 0$. Pri $g$ je $r = 0$ dvojna ničla in $g'(0) = 0$; ulomek $\frac{g(x_n)}{g'(x_n)}$ ima blizu ničle majhen števec in majhen imenovalec« -/
theorem utemeljitev : √2 ^ 2 - 2 = 0 ∧ HasDerivAt (fun x : ℝ => x ^ 2 - 2) (2 * √2) √2 ∧ 2 * √2 ≠ 0 ∧ (0 : ℝ) ^ 2 = 0 ∧ HasDerivAt (fun x : ℝ => x ^ 2) 0 0 ∧ HasDerivAt (fun x : ℝ => 2 * x) 2 0 ∧
    Tendsto (fun x : ℝ => x ^ 2) (𝓝 0) (𝓝 0) ∧ Tendsto (fun x : ℝ => 2 * x) (𝓝 0) (𝓝 0) := by
  refine ⟨by norm_num, dsq 2 _, by positivity, by norm_num, by simpa using hasDerivAt_pow 2 (0 : ℝ), by simpa using (hasDerivAt_id (0 : ℝ)).const_mul 2, ?_, ?_⟩
  · have : Continuous fun x : ℝ => x ^ 2 := by fun_prop
    simpa using this.tendsto 0
  · have : Continuous fun x : ℝ => 2 * x := by fun_prop
    simpa using this.tendsto 0

/-! ## Bolj natančno -/

/-- Konvergenca bisekcije.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#bisekcija-natancno
besedilo: »Če je $f$ zvezna na $[a, b]$ in je $f(a)\,f(b) < 0$, po Bolzanovem izreku obstaja $r \in (a, b)$ z $f(r) = 0$. Sredine $m_n$ zadoščajo $|m_n - r| \le \frac{b-a}{2^{n+1}}$, zato $m_n \to r$.« -/
theorem bisekcija_natancno (f : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hf : ContinuousOn f (Icc a b)) (h : f a * f b < 0) :
    ∃ r ∈ Ioo a b, f r = 0 ∧ (∀ n, |sre f a b n - r| ≤ (b - a) / 2 ^ (n + 1)) ∧ Tendsto (sre f a b) atTop (𝓝 r) := by
  obtain ⟨r, h1, h2, h3, -, -, h4, h5⟩ := bk hab hf h
  refine ⟨r, ⟨lt_of_le_of_ne h1.1 ?_, lt_of_le_of_ne h1.2 ?_⟩, h2, h5, h4⟩
  · rintro rfl; rw [h2, zero_mul] at h; exact lt_irrefl _ h
  · rintro rfl; rw [h2, mul_zero] at h; exact lt_irrefl _ h

example := bisekcija_natancno (fun x => x ^ 2 - 2) 1 2 (by norm_num) (by fun_prop) (by norm_num)

/-- Napaka po koraku; pogoj f'(xₙ) ≠ 0 velja dovolj blizu enostavne ničle, dvakratna zvezna odvedljivost je potrebna med xₙ in r.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#newton-napaka
besedilo: »$$x_{n+1} - r = \frac{f''(\xi_n)}{2 f'(x_n)}\,(x_n - r)^2$$« -/
theorem newton_napaka (f : ℝ → ℝ) (r x₀ : ℝ) (n : ℕ) (h : ∀ t ∈ uIcc (nw f (deriv f) x₀ n) r, ContDiffAt ℝ 2 f t) (h0 : f r = 0) (h1 : deriv f (nw f (deriv f) x₀ n) ≠ 0) :
    ∃ ξ ∈ uIcc (nw f (deriv f) x₀ n) r, nw f (deriv f) x₀ (n + 1) - r = iteratedDeriv 2 f ξ / (2 * deriv f (nw f (deriv f) x₀ n)) * (nw f (deriv f) x₀ n - r) ^ 2 := enk h h0 h1

example := newton_napaka fz r₂ 8 0 (fun t _ => c2f t) hr2.2 (by rw [dfe]; exact fun e => by have := (gz0 _).1 e; norm_num [nw] at this)

/-- Kvadratična konvergenca pri zdravilu: konstanta je 0,153 in napaka po tretjem koraku je okoli 9 · 10⁻⁷ (kot v tabeli).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#konstanta-zdravilo
besedilo: »Zato obstaja okolica ničle, v kateri metoda konvergira, in sicer kvadratično: $e_{n+1} \approx \left|\frac{f''(r)}{2f'(r)}\right| e_n^2$. Za naš primer je $\left|\frac{f''(r)}{2f'(r)}\right| \approx 0{,}153$ in $0{,}153 \cdot 0{,}0024^2 \approx 9 \cdot 10^{-7}$, kar se ujema s tabelo« -/
theorem konstanta_zdravilo : (∃ δ > 0, ∀ x₀, |x₀ - r₂| < δ → Tendsto (nw fz (deriv fz) x₀) atTop (𝓝 r₂) ∧ ((∀ n, nw fz (deriv fz) x₀ n ≠ r₂) →
      Tendsto (fun n => |nw fz (deriv fz) x₀ (n + 1) - r₂| / |nw fz (deriv fz) x₀ n - r₂| ^ 2) atTop (𝓝 |iteratedDeriv 2 fz r₂ / (2 * deriv fz r₂)|))) ∧
    |(|iteratedDeriv 2 fz r₂ / (2 * deriv fz r₂)| - 0.153)| < 0.0005 ∧ |(0.153 * 0.0024 ^ 2 : ℝ) - 9 * 10⁻¹ ^ 7| < 0.5 * 10⁻¹ ^ 7 ∧
    |(|nw fz gz 8 2 - r₂| - 0.0024)| < 0.00005 ∧ |(|nw fz gz 8 3 - r₂| - 9 * 10⁻¹ ^ 7)| < 0.5 * 10⁻¹ ^ 7 := by
  have k := hr2.1; have e2 := z2
  have g0 : gz r₂ ≠ 0 := fun e => by linarith [(gz0 r₂).1 e]
  have n3 : 0.145 * |nw fz gz 8 2 - r₂| ^ 2 ≤ |nw fz gz 8 3 - r₂| ∧ |nw fz gz 8 3 - r₂| ≤ 0.16 * |nw fz gz 8 2 - r₂| ^ 2 := nap2 (by linarith) (by linarith)
  have a : |nw fz gz 8 2 - r₂| = r₂ - nw fz gz 8 2 := by rw [abs_of_neg (by linarith)]; ring
  refine ⟨nwk (c2f r₂) hr2.2 (by rw [dfe]; exact g0), ?_, by norm_num [abs_lt], by rw [a, abs_lt]; constructor <;> linarith, by rw [a] at n3; rw [abs_lt]; constructor <;> nlinarith [n3.1, n3.2]⟩
  have p := (exp_pos (-r₂ / 2)).ne'
  have q : 1 - r₂ / 2 < 0 := by linarith
  have : iteratedDeriv 2 fz r₂ / (2 * deriv fz r₂) = (r₂ / 4 - 1) / (2 * (1 - r₂ / 2)) := by
    rw [d2f, dfe, gz]
    generalize 1 - r₂ / 2 = s at *
    field_simp
  rw [this, abs_div, abs_of_pos (a := r₂ / 4 - 1) (by linarith), abs_of_neg (a := 2 * (1 - r₂ / 2)) (by linarith), abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by linarith)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by linarith)]; linarith

/-! ## Preveri se -/

/-- Bisekcija na [6, 8] do 10⁻⁶ in število korakov tabeliranja s korakom 10⁻⁶ na intervalu dolžine 2.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-koraki
besedilo: »bisekcija $21$ (ker je $2^{21} \ge 2 \cdot 10^6$), tabeliranje pa $2 \cdot 10^6$ izračunov.« -/
theorem kviz_koraki : IsLeast {n : ℕ | (bis fz 6 8 n).2 - (bis fz 6 8 n).1 ≤ 10⁻¹ ^ 6} 21 ∧ (2 : ℕ) ^ 21 ≥ 2 * 10 ^ 6 ∧ (2 : ℕ) ^ 20 < 2 * 10 ^ 6 ∧ (8 - 6 : ℝ) / 10⁻¹ ^ 6 = 2 * 10 ^ 6 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  simp only [bl]; exact naj (by norm_num) (by norm_num) (by norm_num)

/-- Odvod je 0 le pri vrhu; pri 12 je majhen in negativen, prvi skok je dolg skoraj 14 ur.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-odvod
besedilo: »Odvod je ničeln le pri vrhu, $t = 2$. Pri $t = 12$ je majhen, $f'(12) \approx -0{,}124$, zato je skok ogromen, deljenja z nič pa ni.« -/
theorem kviz_odvod : (∀ t, gz t = 0 ↔ t = 2) ∧ |gz 12 - -0.124| < 0.0005 ∧ gz 12 ≠ 0 ∧ 13.7 < |nw fz gz 12 1 - 12| := by
  have h := e678.2.2.2.2.2.2; have a := u1
  refine ⟨gz0, ?_, fun e => by linarith [(gz0 12).1 e], by rw [abs_of_neg (by linarith)]; linarith⟩
  rw [gz, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Račun iz razlage in konvergenca k r₁ ≈ 0,22.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-skok
besedilo: »$t_1 = 12 - \frac{-1{,}7025}{-0{,}1239} \approx -1{,}74$. Od tam metoda konvergira, a k ničli $0{,}22\,\mathrm{h}$« -/
theorem kviz_skok : |fz 12 - -1.7025| < 0.00005 ∧ |gz 12 - -0.1239| < 0.00005 ∧ |(12 - (-1.7025) / (-0.1239) : ℝ) - -1.74| < 0.005 ∧ |nw fz gz 12 1 - -1.74| < 0.005 ∧
    Tendsto (nw fz gz 12) atTop (𝓝 r₁) ∧ |r₁ - 0.22| < 0.005 := by
  have h := e678.2.2.2.2.2.2
  refine ⟨?_, ?_, by norm_num [abs_lt], daljna_nicla.1, kon12, daljna_nicla.2.2.2.1⟩
  · rw [fz, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [gz, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Napačna pot z obrnjenim ulomkom da 3, pravi korak pa 1,5.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-obrnjen-ulomek
besedilo: »To dobiš z obrnjenim ulomkom, $x_0 - \frac{f'}{f} = 1 - \frac{2}{-1}$.« -/
theorem kviz_obrnjen_ulomek : (1 - 2 / (-1) : ℝ) = 3 ∧ (1 : ℝ) ^ 2 - 2 = -1 ∧ (2 * 1 : ℝ) = 2 ∧ nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1 = 1.5 ∧ (3 : ℝ) ≠ 1.5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [nw]

/-- Trije Newtonovi koraki za √2 iz x₀ = 1.
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-koren
besedilo: »$f(1) = -1$, $f'(1) = 2$, zato $x_1 = 1 - \frac{-1}{2} = 1{,}5$. Naslednji koraki dajo $1{,}41667$ in $1{,}414216$, kar je že skoraj $\sqrt{2}$.« -/
theorem kviz_koren : (1 : ℝ) ^ 2 - 2 = -1 ∧ HasDerivAt (fun x : ℝ => x ^ 2 - 2) 2 1 ∧ nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 1 = 1 - (-1) / 2 ∧ (1 - (-1) / 2 : ℝ) = 1.5 ∧
    |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 2 - 1.41667| < 0.000005 ∧ |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 - 1.414216| < 0.0000005 ∧
    |nw (fun x => x ^ 2 - 2) (fun x => 2 * x) 1 3 - √2| < 0.000003 := by
  have h := s2
  have e : nw (fun x : ℝ => x ^ 2 - 2) (fun x => 2 * x) 1 3 = 577 / 408 := by norm_num [nw]
  refine ⟨by norm_num, by simpa using dsq 2 1, by norm_num [nw], by norm_num, by norm_num [nw, abs_lt], by rw [e]; norm_num [abs_lt], ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

/-- Bisekcija na [0, 1] do širine 0,001 (za poljubno f).
trditev: UNI-UMFKKT-NRACKEM/resevanje-nelinearnih-enacb#kviz-tisocinka
besedilo: »$2^n \ge \frac{1}{0{,}001} = 1000$. Ker je $2^9 = 512$ premalo in $2^{10} = 1024$ dovolj, je $n = 10$.« -/
theorem kviz_tisocinka (f : ℝ → ℝ) : (1 : ℝ) / 0.001 = 1000 ∧ (2 : ℕ) ^ 9 = 512 ∧ 512 < 1000 ∧ (2 : ℕ) ^ 10 = 1024 ∧ 1000 ≤ 1024 ∧
    IsLeast {n : ℕ | (bis f 0 1 n).2 - (bis f 0 1 n).1 ≤ 0.001} 10 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [bl]; exact naj (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_UMFKKT_NRACKEM.ResevanjeNelinearnihEnacb
