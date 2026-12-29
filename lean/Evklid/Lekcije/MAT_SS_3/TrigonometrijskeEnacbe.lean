/-
vir: content/lessons/MAT-SS-3/trigonometrijske-enacbe.md
sha256: e125598be1ba8eae20c707d846649526af5af8cf90c08260c33972ebff76ba4a
Ni v Leanu: simulacija »Trigonometrijska enačba sin x = a«; zgodba o Maji (koda; dokazane so množice kotov, pri katerih
pogoj velja); vrstice, ki le poimenujejo x₁ (»sin x = a, x₁ = arcsin a:«); delovanje kalkulatorja (tipka sin⁻¹, načina
DEG/RAD; dokazane so vrednosti); navodila v Postopku in Pazi na; besedila nalog, vprašanja, ponujeni odgovori in
točkovanje.
Model: koti so v radianih (360° = 2π, kot θ° je θ·π/180) ali v stopinjah: `st d` je kot d° v radianih, `asd a`, `acd a`,
`atd a` so arcsin a, arccos a, arctan a v stopinjah. Splošna rešitev je zapisana z `∃ k : ℤ`. Pri tangensu je dodan
pogoj `cos x ≠ 0`, ker je v Leanu `tan x = sin x / cos x` in `x/0 = 0` (sicer bi `tan(π/2) = 0` »rešil«
`tan x = 0`). Numerične vrednosti (arccos 0,3, arcsin(1/3), arcsin 0,8, arccos 0,1 …) so dokazane s
Taylorjevim polinomom stopnje 9 z ostankom (`Complex.exp_bound`, n = 10), mejo |π − 3,1415926536| ≤ 10⁻¹⁰
in monotonostjo arcsin/arccos; »≈« je ocena |x − približek| < pol enote zadnjega mesta. Razlaga napačnega
odgovora v Preveri se 3 (»na [0°, 360°) imata obe enačbi po dve rešitvi«) kot štetje rešitev: ni
dokazano, ker gre le za razlago napačnega odgovora (izbira obsega; isti postopek kot v `primer2`,
ki dokaže natanko dve rešitvi na [0, 2π); dokazani sta tudi splošni rešitvi `sin_splosna`, `tan_splosna`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.TrigonometrijskeEnacbe

open Real

/-! ## Pomožne numerične ocene -/

/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x`
oddaljena od Taylorjevih polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq
  have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9,
      Nat.factorial]
    push_cast
    ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb
  have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb
  have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb
  have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb
  constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20
  have h2 := pi_lt_d20
  rw [abs_le]; constructor <;> norm_num at * <;> linarith
/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)
/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180` (`pi_blizu` in Lipschitzova ocena `|sin x − sin q| ≤ |x − q|`).
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2
  rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)
/-- Pomožna trditev: `cos θ° = sin (90 − θ)°`.
pomozno -/
theorem cos_v_sin (θ : ℝ) : Real.cos (θ * π / 180) = Real.sin ((90 - θ) * π / 180) := by
  rw [← Real.sin_pi_div_two_sub]; congr 1; ring
/-- Pomožna trditev: `sin θ° = cos (90 − θ)°`.
pomozno -/
theorem sin_v_cos (θ : ℝ) : Real.sin (θ * π / 180) = Real.cos ((90 - θ) * π / 180) := by
  rw [← Real.cos_pi_div_two_sub]; congr 1; ring
/-- Pomožna trditev: če je `lo² < y < hi²` (`0 ≤ lo`, `0 < hi`), je `lo < √y < hi`.
pomozno -/
theorem sqrt_med (y lo hi : ℝ) (hlo : 0 ≤ lo) (hhi : 0 < hi) (h1 : lo ^ 2 < y) (h2 : y < hi ^ 2) :
    lo < Real.sqrt y ∧ Real.sqrt y < hi :=
  ⟨(Real.lt_sqrt hlo).mpr h1, (Real.sqrt_lt' hhi).mpr h2⟩
/-- Pomožna trditev: če je `cos b < v < cos a` za `0 ≤ a < b ≤ π`, je `a < arccos v < b`.
pomozno -/
theorem arccos_med (v a b : ℝ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ π) (h1 : Real.cos b < v)
    (h2 : v < Real.cos a) : a < Real.arccos v ∧ Real.arccos v < b := by
  have hv1 : -1 ≤ v := (Real.neg_one_le_cos b).trans h1.le
  have hv2 : v ≤ 1 := h2.le.trans (Real.cos_le_one a)
  have hc := Real.cos_arccos hv1 hv2
  have ht0 := Real.arccos_nonneg v
  have htp := Real.arccos_le_pi v
  constructor
  · by_contra h
    push Not at h
    have : Real.cos a ≤ Real.cos (Real.arccos v) :=
      Real.cos_le_cos_of_nonneg_of_le_pi ht0 (hab.le.trans hb) h
    linarith
  · by_contra h
    push Not at h
    have : Real.cos (Real.arccos v) ≤ Real.cos b :=
      Real.cos_le_cos_of_nonneg_of_le_pi (ha.trans hab.le) htp h
    linarith
/-- Pomožna trditev: če je `sin a < v < sin b` za `−π/2 ≤ a < b ≤ π/2`, je `a < arcsin v < b`.
pomozno -/
theorem arcsin_med (v a b : ℝ) (ha : -(π / 2) ≤ a) (hab : a < b) (hb : b ≤ π / 2)
    (h1 : Real.sin a < v) (h2 : v < Real.sin b) : a < Real.arcsin v ∧ Real.arcsin v < b := by
  have hv1 : -1 ≤ v := (Real.neg_one_le_sin a).trans h1.le
  have hv2 : v ≤ 1 := h2.le.trans (Real.sin_le_one b)
  have hs := Real.sin_arcsin hv1 hv2
  have ht0 := Real.neg_pi_div_two_le_arcsin v
  have htp := Real.arcsin_le_pi_div_two v
  constructor
  · by_contra h
    push Not at h
    have : Real.sin (Real.arcsin v) ≤ Real.sin a :=
      Real.sin_le_sin_of_le_of_le_pi_div_two ht0 (hab.le.trans hb) h
    linarith
  · by_contra h
    push Not at h
    have : Real.sin b ≤ Real.sin (Real.arcsin v) :=
      Real.sin_le_sin_of_le_of_le_pi_div_two (ha.trans hab.le) htp h
    linarith
/-- Pomožna trditev: spodnja in zgornja meja za `cos θ°` iz Taylorjevega polinoma (preverita jih `norm_num`).
pomozno -/
theorem cos_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (hlo : lo ≤ (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.cos (θ * π / 180) ∧ Real.cos (θ * π / 180) ≤ hi := by
  have h := cos_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
/-- Pomožna trditev: spodnja in zgornja meja za `sin θ°` iz Taylorjevega polinoma.
pomozno -/
theorem sin_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57)
    (hlo : lo ≤ ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.sin (θ * π / 180) ∧ Real.sin (θ * π / 180) ≤ hi := by
  have h := sin_stopinj θ _ rfl h0 h1
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
/-- Pomožna trditev: iz `a·π/180 < x < b·π/180` sledi `a < x·180/π < b` (pretvorba v stopinje).
pomozno -/
theorem v_stopinje (x a b : ℝ) (ha : a * π / 180 < x) (hb : x < b * π / 180) :
    a < x * 180 / π ∧ x * 180 / π < b := by
  have hpi := Real.pi_pos
  constructor
  · rw [lt_div_iff₀ hpi]; nlinarith
  · rw [div_lt_iff₀ hpi]; nlinarith
/-- Pomožna trditev: celo število `k` z `n − 1 < k < n + 1` je `n`.
pomozno -/
theorem int_med (k n : ℤ) (h1 : (n : ℝ) - 1 < k) (h2 : (k : ℝ) < n + 1) : k = n := by
  have a : n - 1 < k := by exact_mod_cast h1
  have b : k < n + 1 := by exact_mod_cast h2
  omega

/-! ## Splošne rešitve (Razlaga 4, 5, Povzetek, Ponovitev) -/

/-- Razlaga 4 in Ustno vprašanje 1: za `−1 ≤ a ≤ 1`, `x₁ = arcsin a`, je `sin x = a` natanko tedaj, ko
`x = x₁ + k·360°` ali `x = 180° − x₁ + k·360°` (`k ∈ ℤ`; v radianih `360° = 2π`, `180° = π`).
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-splosna
besedilo: »Za $\sin x = a$, $-1 \le a \le 1$, $x_1 = \arcsin a$: $$x = x_1 + k \cdot 360^\circ \quad \text{ali} \quad x = 180^\circ - x_1 + k \cdot 360^\circ$$« -/
theorem sin_splosna (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.sin x = a ↔ ∃ k : ℤ, x = Real.arcsin a + k * (2 * π) ∨ x = π - Real.arcsin a + k * (2 * π) := by
  rw [← Real.sin_arcsin h1 h2, eq_comm, Real.sin_eq_sin_iff, Real.arcsin_sin' ⟨by
    linarith [Real.neg_pi_div_two_le_arcsin a], Real.arcsin_le_pi_div_two a⟩]
  · constructor
    · rintro ⟨k, h | h⟩
      · exact ⟨k, Or.inl (by rw [h]; ring)⟩
      · exact ⟨k, Or.inr (by rw [h]; ring)⟩
    · rintro ⟨k, h | h⟩
      · exact ⟨k, Or.inl (by rw [h]; ring)⟩
      · exact ⟨k, Or.inr (by rw [h]; ring)⟩
/-- Predpostavke trditve `sin_splosna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (-1:ℝ) ≤ 0 ∧ (0:ℝ) ≤ 1 := (by norm_num); sin_splosna (h1 := w.1) (h2 := w.2)
/-- Razlaga 4: za `−1 ≤ a ≤ 1`, `x₁ = arccos a`, je `cos x = a` natanko tedaj, ko `x = ±x₁ + k·360°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#cos-splosna
besedilo: »Za $\cos x = a$, $-1 \le a \le 1$, $x_1 = \arccos a$: $$x = \pm x_1 + k \cdot 360^\circ$$« -/
theorem cos_splosna (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.cos x = a ↔ ∃ k : ℤ, x = Real.arccos a + k * (2 * π) ∨ x = -Real.arccos a + k * (2 * π) := by
  rw [← Real.cos_arccos h1 h2, eq_comm, Real.cos_eq_cos_iff, Real.arccos_cos (Real.arccos_nonneg _)
    (Real.arccos_le_pi _)]
  constructor
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
  · rintro ⟨k, h | h⟩
    · exact ⟨k, Or.inl (by rw [h]; ring)⟩
    · exact ⟨k, Or.inr (by rw [h]; ring)⟩
/-- Predpostavke trditve `cos_splosna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (-1:ℝ) ≤ 0 ∧ (0:ℝ) ≤ 1 := (by norm_num); cos_splosna (h1 := w.1) (h2 := w.2)
/-- Razlaga 4: za vsak `a`, `x₁ = arctan a`, je `tan x = a` (kjer je tangens definiran, `cos x ≠ 0`) natanko
tedaj, ko `x = x₁ + k·180°`. (V Leanu je `tan x = sin x / cos x` in `x/0 = 0`, zato pogoj `cos x ≠ 0`.)
trditev: MAT-SS-3/trigonometrijske-enacbe#tan-splosna
besedilo: »Za $\tan x = a$ (vsak $a$), $x_1 = \arctan a$: $$x = x_1 + k \cdot 180^\circ$$« -/
theorem tan_splosna (a x : ℝ) :
    (Real.tan x = a ∧ Real.cos x ≠ 0) ↔ ∃ k : ℤ, x = Real.arctan a + k * π := by
  have hc := Real.cos_arctan_pos a
  have ht := Real.tan_arctan a
  constructor
  · rintro ⟨h, hx⟩
    have hs1 : Real.sin x = a * Real.cos x := by
      have h' := h; rw [Real.tan_eq_sin_div_cos, div_eq_iff hx] at h'; exact h'
    have hs2 : Real.sin (Real.arctan a) = a * Real.cos (Real.arctan a) := by
      have h' := ht; rw [Real.tan_eq_sin_div_cos, div_eq_iff hc.ne'] at h'; exact h'
    have h0 : Real.sin (x - Real.arctan a) = 0 := by
      rw [Real.sin_sub, hs1, hs2]; ring
    obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h0
    exact ⟨n, by linarith⟩
  · rintro ⟨k, rfl⟩
    refine ⟨by rw [Real.tan_add_int_mul_pi, ht], ?_⟩
    rw [Real.cos_add_int_mul_pi]
    exact mul_ne_zero (zpow_ne_zero _ (by norm_num)) hc.ne'
/-- Kot d° v radianih. -/
noncomputable def st (d : ℝ) : ℝ := d * π / 180
/-- arcsin a v stopinjah (kalkulator v načinu DEG). -/
noncomputable def asd (a : ℝ) : ℝ := Real.arcsin a * 180 / π
/-- arccos a v stopinjah (kalkulator v načinu DEG). -/
noncomputable def acd (a : ℝ) : ℝ := Real.arccos a * 180 / π
/-- arctan a v stopinjah (kalkulator v načinu DEG). -/
noncomputable def atd (a : ℝ) : ℝ := Real.arctan a * 180 / π
/-- Pomožna trditev: pretvorba stopinj v radiane je injektivna in obratna k `asd`, `acd`, `atd`.
pomozno -/
theorem st_osnove : (∀ u v, st u = st v ↔ u = v) ∧ (∀ a, st (asd a) = Real.arcsin a) ∧
    (∀ a, st (acd a) = Real.arccos a) ∧ ∀ a, st (atd a) = Real.arctan a := by
  have hp := Real.pi_ne_zero
  refine ⟨fun u v => ⟨fun h => ?_, fun h => by rw [h]⟩, fun a => ?_, fun a => ?_, fun a => ?_⟩
  · have h : u * π / 180 = v * π / 180 := h
    exact mul_right_cancel₀ hp (by linarith)
  all_goals simp only [st, asd, acd, atd]; field_simp
/-- Pomožna trditev: sin y° = sin d° natanko pri y = d + k·360 ali y = 180 − d + k·360.
pomozno -/
theorem sin_deg (y d : ℝ) : Real.sin (st y) = Real.sin (st d) ↔ ∃ k : ℤ, y = d + k * 360 ∨ y = 180 - d + k * 360 := by
  rw [eq_comm, Real.sin_eq_sin_iff]
  refine exists_congr fun k => or_congr ?_ ?_
  · rw [show 2 * k * π + st d = st (d + k * 360) by unfold st; ring, st_osnove.1]
  · rw [show (2 * k + 1) * π - st d = st (180 - d + k * 360) by unfold st; ring, st_osnove.1]
/-- Pomožna trditev: cos y° = cos d° natanko pri y = ±d + k·360.
pomozno -/
theorem cos_deg (y d : ℝ) : Real.cos (st y) = Real.cos (st d) ↔ ∃ k : ℤ, y = d + k * 360 ∨ y = -d + k * 360 := by
  rw [eq_comm, Real.cos_eq_cos_iff]
  refine exists_congr fun k => or_congr ?_ ?_
  · rw [show 2 * k * π + st d = st (d + k * 360) by unfold st; ring, st_osnove.1]
  · rw [show 2 * k * π - st d = st (-d + k * 360) by unfold st; ring, st_osnove.1]
/-- Pomožna trditev: cos y° = 0 natanko pri y = 90 + k·180.
pomozno -/
theorem cos_deg_nic (y : ℝ) : Real.cos (st y) = 0 ↔ ∃ k : ℤ, y = 90 + k * 180 := by
  rw [Real.cos_eq_zero_iff]
  refine exists_congr fun k => ?_
  rw [show (2 * k + 1) * π / 2 = st (90 + k * 180) by unfold st; ring, st_osnove.1]
/-- Pomožna trditev: celo število k z n − 1 < k < n + 2 je n ali n + 1.
pomozno -/
theorem celo2 (k n : ℤ) (h1 : (n : ℝ) - 1 < k) (h2 : (k : ℝ) < n + 2) : k = n ∨ k = n + 1 := by
  have a : n - 1 < k := by exact_mod_cast h1
  have b : k < n + 2 := by exact_mod_cast h2
  omega
/-- Pomožna trditev: vrednosti kotnih funkcij znanih kotov.
pomozno -/
theorem vrednosti_st : Real.sin (st 30) = 1 / 2 ∧ Real.cos (st 60) = 1 / 2 ∧ Real.cos (st 120) = -(1 / 2) ∧
    Real.sin (st 60) = √3 / 2 ∧ Real.cos (st 45) = √2 / 2 ∧ Real.sin (st 45) = √2 / 2 ∧ Real.tan (st 30) = √3 / 3 ∧
    Real.cos (st 30) = √3 / 2 ∧ Real.cos (st 90) = 0 ∧ Real.cos (st 0) = 1 := by
  have h3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e6 : st 30 = π / 6 := by unfold st; ring
  have e3 : st 60 = π / 3 := by unfold st; ring
  have e4 : st 45 = π / 4 := by unfold st; ring
  refine ⟨by rw [e6, Real.sin_pi_div_six], by rw [e3, Real.cos_pi_div_three], ?_, by rw [e3, Real.sin_pi_div_three],
    by rw [e4, Real.cos_pi_div_four], by rw [e4, Real.sin_pi_div_four], ?_, by rw [e6, Real.cos_pi_div_six], ?_, by simp [st]⟩
  · rw [show st 120 = π - st 60 by unfold st; ring, Real.cos_pi_sub, e3, Real.cos_pi_div_three]
  · rw [e6, Real.tan_pi_div_six]; field_simp; linarith
  · rw [show st 90 = π / 2 by unfold st; ring, Real.cos_pi_div_two]
/-- Razlaga 4 (v stopinjah): za −1 ≤ a ≤ 1 in x₁ = arcsin a je sin x = a natanko pri x = x₁ + k·360° ali
x = 180° − x₁ + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-stopinje
besedilo: »$$x = x_1 + k \cdot 360^\circ \quad \text{ali} \quad x = 180^\circ - x_1 + k \cdot 360^\circ$$« -/
theorem sin_stopinje (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.sin (st x) = a ↔ ∃ k : ℤ, x = asd a + k * 360 ∨ x = 180 - asd a + k * 360 := by
  rw [← sin_deg, st_osnove.2.1, Real.sin_arcsin h1 h2]
/-- Predpostavki trditve `sin_stopinje` se dasta izpolniti. -/
example := sin_stopinje 0.5 30 (by norm_num) (by norm_num)
/-- Razlaga 4: navpična premica skozi točko kota x seka enotsko krožnico natanko v točkah kotov x in −x; ti točki imata
enako koordinato x in nasprotni koordinati y.
trditev: MAT-SS-3/trigonometrijske-enacbe#cos-zrcalni
besedilo: »Točki sta zrcalni glede na os $x$, zato se razlikujeta le v predznaku kota.« -/
theorem cos_zrcalni (x : ℝ) : {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1 ∧ p.1 = Real.cos x} =
    {(Real.cos x, Real.sin x), (Real.cos (-x), Real.sin (-x))} ∧ Real.cos (-x) = Real.cos x ∧ Real.sin (-x) = -Real.sin x := by
  refine ⟨?_, Real.cos_neg x, Real.sin_neg x⟩
  have h := Real.sin_sq_add_cos_sq x
  rw [Real.cos_neg, Real.sin_neg]
  ext ⟨u, v⟩
  constructor
  · rintro ⟨h1, h2⟩
    have h2 : u = Real.cos x := h2
    have h1 : u ^ 2 + v ^ 2 = 1 := h1
    subst h2
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show v ^ 2 = Real.sin x ^ 2 by linarith) with e | e
    exacts [Or.inl (by rw [e]), Or.inr (by rw [e]; rfl)]
  · rintro (e | e) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exacts [⟨by show Real.cos x ^ 2 + Real.sin x ^ 2 = 1; linarith, rfl⟩,
      ⟨by show Real.cos x ^ 2 + (-Real.sin x) ^ 2 = 1; rw [neg_sq]; linarith, rfl⟩]
/-- Razlaga 4 (v stopinjah): za −1 ≤ a ≤ 1 in x₁ = arccos a je cos x = a natanko pri x = ±x₁ + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#cos-stopinje
besedilo: »$$x = \pm x_1 + k \cdot 360^\circ$$« -/
theorem cos_stopinje (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.cos (st x) = a ↔ ∃ k : ℤ, x = acd a + k * 360 ∨ x = -acd a + k * 360 := by
  rw [← cos_deg, st_osnove.2.2.1, Real.cos_arccos h1 h2]
/-- Predpostavki trditve `cos_stopinje` se dasta izpolniti. -/
example := cos_stopinje 0.5 60 (by norm_num) (by norm_num)
/-- Razlaga 4: premica y = a·x skozi izhodišče seka enotsko krožnico natanko v točkah kotov x₁ = arctan a in x₁ + 180°;
točki sta nasprotni.
trditev: MAT-SS-3/trigonometrijske-enacbe#tan-nasprotni
besedilo: »Premica skozi izhodišče z naklonom $a$ zato seka krožnico v dveh nasprotnih točkah, ki sta za $180^\circ$ narazen.« -/
theorem tan_nasprotni (a : ℝ) : {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1 ∧ p.2 = a * p.1} =
    {(Real.cos (st (atd a)), Real.sin (st (atd a))), (Real.cos (st (atd a + 180)), Real.sin (st (atd a + 180)))} ∧
    Real.cos (st (atd a + 180)) = -Real.cos (st (atd a)) ∧ Real.sin (st (atd a + 180)) = -Real.sin (st (atd a)) := by
  have e : st (atd a + 180) = st (atd a) + π := by unfold st; ring
  rw [e, Real.cos_add_pi, Real.sin_add_pi, st_osnove.2.2.2]
  refine ⟨?_, rfl, rfl⟩
  have hc := Real.cos_arctan_pos a
  have h := Real.sin_sq_add_cos_sq (Real.arctan a)
  have hs : Real.sin (Real.arctan a) = a * Real.cos (Real.arctan a) := by
    have ht := Real.tan_arctan a
    rwa [Real.tan_eq_sin_div_cos, div_eq_iff hc.ne'] at ht
  rw [hs] at h ⊢
  generalize Real.cos (Real.arctan a) = c at *
  ext ⟨u, v⟩
  constructor
  · rintro ⟨h1, h2⟩
    have h2 : v = a * u := h2
    have h1 : u ^ 2 + v ^ 2 = 1 := h1
    subst h2
    have h0 : (a ^ 2 + 1) * (u ^ 2 - c ^ 2) = 0 := by linarith
    have : u ^ 2 = c ^ 2 := by
      rcases mul_eq_zero.mp h0 with h0 | h0
      · nlinarith [sq_nonneg a]
      · linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp this with e | e
    exacts [Or.inl (by rw [e]), Or.inr (by rw [e, mul_neg]; rfl)]
  · rintro (e | e) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exacts [⟨by show u ^ 2 + (a * u) ^ 2 = 1; linarith, rfl⟩,
      ⟨by show (-c) ^ 2 + (-(a * c)) ^ 2 = 1; linarith, by show -(a * c) = a * -c; ring⟩]
/-- Razlaga 4 (v stopinjah): za vsak a in x₁ = arctan a je tan x = a (cos x ≠ 0) natanko pri x = x₁ + k·180°.
trditev: MAT-SS-3/trigonometrijske-enacbe#tan-stopinje
besedilo: »$$x = x_1 + k \cdot 180^\circ$$« -/
theorem tan_stopinje (a x : ℝ) : (Real.tan (st x) = a ∧ Real.cos (st x) ≠ 0) ↔ ∃ k : ℤ, x = atd a + k * 180 := by
  rw [tan_splosna]
  refine exists_congr fun k => ?_
  rw [← st_osnove.2.2.2, show st (atd a) + k * π = st (atd a + k * 180) by unfold st; ring, st_osnove.1]
/-- Razlaga 4 in Povzetek: za `a > 1` ali `a < −1` enačbi `sin x = a` in `cos x = a` nimata rešitev.
trditev: MAT-SS-3/trigonometrijske-enacbe#brez-resitev
besedilo: »Če je $a > 1$ ali $a < -1$, enačbi $\sin x = a$ in $\cos x = a$ **nimata rešitev**, saj premica krožnice ne seka.« -/
theorem brez_resitev (a x : ℝ) (ha : 1 < |a|) : Real.sin x ≠ a ∧ Real.cos x ≠ a := by
  constructor
  · rintro rfl; exact absurd (Real.abs_sin_le_one x) (not_le.mpr ha)
  · rintro rfl; exact absurd (Real.abs_cos_le_one x) (not_le.mpr ha)
/-- Predpostavke trditve `brez_resitev` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1:ℝ) < |1.2| := (by norm_num [abs_of_pos]); brez_resitev (ha := w)

/-! ## Krožne funkcije (Razlaga 3, Povzetek) -/

/-- Razlaga 3: `arcsin a ∈ [−90°, 90°]`, `arccos a ∈ [0°, 180°]`, `arctan a ∈ (−90°, 90°)`; za `|a| ≤ 1` je
`sin (arcsin a) = a` in `cos (arccos a) = a`, za vsak `a` pa `tan (arctan a) = a`.
trditev: MAT-SS-3/trigonometrijske-enacbe#krozne-funkcije
besedilo: »$\arcsin a$ je tisti kot med $-90^\circ$ in $90^\circ$, katerega sinus je $a$. Temu kotu rečemo **osnovna rešitev** $x_1$. Podobno je $\arccos a$ tisti kot med $0^\circ$ in $180^\circ$, katerega kosinus je $a$. Pri obeh funkcijah mora veljati $-1 \le a \le 1$. $\arctan a$ pa je tisti kot med $-90^\circ$ in $90^\circ$ (brez krajišč), katerega tangens je $a$« -/
theorem krozne_funkcije (a : ℝ) :
    (-(π / 2) ≤ Real.arcsin a ∧ Real.arcsin a ≤ π / 2) ∧ (0 ≤ Real.arccos a ∧ Real.arccos a ≤ π) ∧
    (-(π / 2) < Real.arctan a ∧ Real.arctan a < π / 2) ∧ Real.tan (Real.arctan a) = a ∧
    (-1 ≤ a → a ≤ 1 → Real.sin (Real.arcsin a) = a ∧ Real.cos (Real.arccos a) = a) :=
  ⟨⟨Real.neg_pi_div_two_le_arcsin a, Real.arcsin_le_pi_div_two a⟩,
    ⟨Real.arccos_nonneg a, Real.arccos_le_pi a⟩, ⟨Real.neg_pi_div_two_lt_arctan a, Real.arctan_lt_pi_div_two a⟩,
    Real.tan_arctan a, fun h1 h2 => ⟨Real.sin_arcsin h1 h2, Real.cos_arccos h1 h2⟩⟩
/-- Razlaga 3 in Povzetek: `arcsin(−a) = −arcsin a`, `arctan(−a) = −arctan a`, `arccos(−a) = 180° − arccos a`.
trditev: MAT-SS-3/trigonometrijske-enacbe#lihost
besedilo: »Velja $\arcsin(-a) = -\arcsin a$ in $\arctan(-a) = -\arctan a$. - Velja $\arccos(-a) = 180^\circ - \arccos a$.« -/
theorem lihost (a : ℝ) : Real.arcsin (-a) = -Real.arcsin a ∧ Real.arctan (-a) = -Real.arctan a ∧
    Real.arccos (-a) = π - Real.arccos a :=
  ⟨Real.arcsin_neg a, Real.arctan_neg a, Real.arccos_neg a⟩
/-- Razlaga 3 (in `<<RACUN`): `arcsin(√3/2) = 60°`, `arccos 0 = 90°`, `arctan 1 = 45°`, `arcsin(1/2) = 30° = π/6`,
`arcsin(−1/2) = −30°`, `arctan(−1) = −45°`, `arccos(−1/2) = 180° − 60° = 120° = 2π/3`.
trditev: MAT-SS-3/trigonometrijske-enacbe#znane-vrednosti
besedilo: »Tako je $\arcsin\frac{\sqrt{3}}{2} = 60^\circ$, $\arccos 0 = 90^\circ$ in $\arctan 1 = 45^\circ$.« -/
theorem znane_vrednosti :
    Real.arcsin (Real.sqrt 3 / 2) = π / 3 ∧ Real.arccos 0 = π / 2 ∧ Real.arctan 1 = π / 4 ∧
    Real.arcsin (1 / 2) = π / 6 ∧ Real.arcsin (-(1 / 2)) = -(π / 6) ∧ Real.arctan (-1) = -(π / 4) ∧
    Real.arccos (-(1 / 2)) = π - π / 3 ∧ π - π / 3 = 2 * π / 3 := by
  have hpi := Real.pi_pos
  have h1 : Real.arcsin (Real.sqrt 3 / 2) = π / 3 := by
    rw [← Real.sin_pi_div_three]; exact Real.arcsin_sin (by linarith) (by linarith)
  have h2 : Real.arcsin (1 / 2) = π / 6 := by
    rw [← Real.sin_pi_div_six]; exact Real.arcsin_sin (by linarith) (by linarith)
  have h3 : Real.arccos (1 / 2) = π / 3 := by
    rw [← Real.cos_pi_div_three]; exact Real.arccos_cos (by linarith) (by linarith)
  refine ⟨h1, Real.arccos_zero, Real.arctan_one, h2, by rw [Real.arcsin_neg, h2], by
    rw [Real.arctan_neg, Real.arctan_one], by rw [Real.arccos_neg, h3], by ring⟩
/-- Razlaga 3 in `<<RACUN`: v stopinjah `arcsin(√3/2)·180/π = 60`, `arccos 0·180/π = 90`, `arctan 1·180/π = 45`,
`arcsin(−1/2)·180/π = −30`, `arctan(−1)·180/π = −45`, `arccos(−1/2)·180/π = 120`.
trditev: MAT-SS-3/trigonometrijske-enacbe#znane-vrednosti-stopinje
besedilo: »Tako je $\arcsin\frac{\sqrt{3}}{2} = 60^\circ$, $\arccos 0 = 90^\circ$ in $\arctan 1 = 45^\circ$.« -/
theorem znane_vrednosti_stopinje :
    Real.arcsin (Real.sqrt 3 / 2) * 180 / π = 60 ∧ Real.arccos 0 * 180 / π = 90 ∧
    Real.arctan 1 * 180 / π = 45 ∧ Real.arcsin (-(1 / 2)) * 180 / π = -30 ∧
    Real.arctan (-1) * 180 / π = -45 ∧ Real.arccos (-(1 / 2)) * 180 / π = 120 := by
  obtain ⟨h1, h2, h3, -, h5, h6, h7, -⟩ := znane_vrednosti
  have hpi := Real.pi_pos.ne'
  rw [h1, h2, h3, h5, h6, h7]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring
/-- Primer 5 (in `<<RACUN`): `arcsin(−√3/2) = −60° = −π/3`, `arccos(−√2/2) = 180° − 45° = 135° = 3π/4`,
`arctan(−√3/3) = −30° = −π/6`; Preveri se 6: `arccos(−√3/2) = 180° − 30° = 150°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer5-tocno
besedilo: »Odgovor: $-60^\circ = -\frac{\pi}{3}$, $135^\circ = \frac{3\pi}{4}$, $-30^\circ = -\frac{\pi}{6}$« -/
theorem primer5_tocno :
    Real.arcsin (-(Real.sqrt 3 / 2)) = -(π / 3) ∧ Real.arccos (-(Real.sqrt 2 / 2)) = 3 * π / 4 ∧
    Real.arctan (-(Real.sqrt 3 / 3)) = -(π / 6) ∧ Real.arccos (-(Real.sqrt 3 / 2)) = 5 * π / 6 ∧
    Real.arccos (-(Real.sqrt 3 / 2)) * 180 / π = 150 := by
  have hpi := Real.pi_pos
  have h1 : Real.arcsin (Real.sqrt 3 / 2) = π / 3 := znane_vrednosti.1
  have h2 : Real.arccos (Real.sqrt 2 / 2) = π / 4 := by
    rw [← Real.cos_pi_div_four]; exact Real.arccos_cos (by linarith) (by linarith)
  have h3 : Real.arctan (Real.sqrt 3 / 3) = π / 6 := by
    have e : Real.sqrt 3 / 3 = 1 / Real.sqrt 3 := by
      have h3' : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
      have hs : Real.sqrt 3 ≠ 0 := by positivity
      field_simp; linarith
    rw [e, ← Real.tan_pi_div_six]; exact Real.arctan_tan (by linarith) (by linarith)
  have h4 : Real.arccos (Real.sqrt 3 / 2) = π / 6 := by
    rw [← Real.cos_pi_div_six]; exact Real.arccos_cos (by linarith) (by linarith)
  have h5 : Real.arccos (-(Real.sqrt 3 / 2)) = 5 * π / 6 := by rw [Real.arccos_neg, h4]; ring
  refine ⟨by rw [Real.arcsin_neg, h1], by rw [Real.arccos_neg, h2]; ring, by rw [Real.arctan_neg, h3], h5, ?_⟩
  rw [h5]; field_simp; ring

/-! ## Rešitve na intervalu -/

/-- Pomožna trditev: vrednosti krožnih funkcij v stopinjah pri znanih številih.
pomozno -/
theorem znane_st : asd (1 / 2) = 30 ∧ asd (-(1 / 2)) = -30 ∧ atd (-1) = -45 ∧ acd (1 / 2) = 60 ∧ acd (-(1 / 2)) = 120 ∧
    asd (-(√3 / 2)) = -60 ∧ acd (-(√2 / 2)) = 135 ∧ atd (-(√3 / 3)) = -30 ∧ acd (-(√3 / 2)) = 150 := by
  obtain ⟨-, -, -, h1, h2, h3, h4, -⟩ := znane_vrednosti
  obtain ⟨h5, h6, h7, h8, -⟩ := primer5_tocno
  have h9 : Real.arccos (1 / 2) = π - (π - π / 3) := by rw [← h4, Real.arccos_neg]; ring
  have hp := Real.pi_ne_zero
  simp only [asd, acd, atd]
  rw [h1, h2, h3, h4, h5, h6, h7, h8, h9]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> field_simp <;> ring
/-- Pomožna trditev: arcsin, arccos, arctan nasprotnega števila v stopinjah in meje vrednosti.
pomozno -/
theorem meje_st (a : ℝ) : asd (-a) = -asd a ∧ atd (-a) = -atd a ∧ acd (-a) = 180 - acd a ∧ (-90 ≤ asd a ∧ asd a ≤ 90) ∧
    (-90 < atd a ∧ atd a < 90) ∧ 0 ≤ acd a ∧ acd a ≤ 180 := by
  have hp := Real.pi_pos
  simp only [asd, acd, atd]
  rw [Real.arcsin_neg, Real.arctan_neg, Real.arccos_neg, le_div_iff₀ hp, div_le_iff₀ hp, lt_div_iff₀ hp, div_lt_iff₀ hp,
    le_div_iff₀ hp, div_le_iff₀ hp]
  have h1 := Real.neg_pi_div_two_le_arcsin a; have h2 := Real.arcsin_le_pi_div_two a
  have h3 := Real.neg_pi_div_two_lt_arctan a; have h4 := Real.arctan_lt_pi_div_two a
  have h5 := Real.arccos_nonneg a; have h6 := Real.arccos_le_pi a
  refine ⟨by ring, by ring, by field_simp, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
/-- Zakaj se tega učimo: kalkulator da za sin x = 0,5 kot 30° (arcsin 0,5), pri 6° na sekundo je to 30/6 = 5 s.
trditev: MAT-SS-3/trigonometrijske-enacbe#uvod-kalkulator
besedilo: »Kalkulator (tipka $\sin^{-1}$) za $\sin x = 0{,}5$ ponudi en sam kot, $30^\circ$, torej $5\,\text{s}$.« -/
theorem uvod_kalkulator : asd 0.5 = 30 ∧ Real.sin (st 30) = 0.5 ∧ (30 : ℝ) / 6 = 5 := by
  refine ⟨by rw [show (0.5 : ℝ) = 1 / 2 by norm_num]; exact znane_st.1, by rw [vrednosti_st.1]; norm_num, by norm_num⟩
/-- Razlaga 2 (v stopinjah): sin x = 0,5 natanko pri x = 30° + k·360° ali x = 150° + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#dve-druzini
besedilo: »$$x = 30^\circ + k \cdot 360^\circ \quad \text{ali} \quad x = 150^\circ + k \cdot 360^\circ$$« -/
theorem dve_druzini (x : ℝ) : Real.sin (st x) = 0.5 ↔ ∃ k : ℤ, x = 30 + k * 360 ∨ x = 150 + k * 360 := by
  rw [sin_stopinje 0.5 x (by norm_num) (by norm_num), uvod_kalkulator.1]; norm_num
/-- Razlaga 3, negativna števila: arcsin(−1/2) = −30°, arctan(−1) = −45°, lihost arcsin in arctan; arccos a ≥ 0 in je
nad 90° natanko pri a < 0; arccos(−a) = 180° − arccos a, arccos(−1/2) = 180° − 60° = 120°.
trditev: MAT-SS-3/trigonometrijske-enacbe#negativna-stevila
besedilo: »$\arcsin\left(-\frac{1}{2}\right) = -30^\circ$, $\arctan(-1) = -45^\circ$. Velja $\arcsin(-a) = -\arcsin a$ in $\arctan(-a) = -\arctan a$. Arkus kosinus pa nikoli ne vrne negativnega kota. Točka z negativno koordinato $x$ in kotom med $0^\circ$ in $180^\circ$ leži v II. kvadrantu, zato je $\arccos(-a) = 180^\circ - \arccos a$. Na primer $\arccos\left(-\frac{1}{2}\right) = 180^\circ - 60^\circ = 120^\circ$.« -/
theorem negativna_stevila : asd (-(1 / 2)) = -30 ∧ atd (-1) = -45 ∧ (∀ a, asd (-a) = -asd a) ∧ (∀ a, atd (-a) = -atd a) ∧
    (∀ a, 0 ≤ acd a) ∧ (∀ a, 90 < acd a ↔ a < 0) ∧ (∀ a, acd (-a) = 180 - acd a) ∧ acd (1 / 2) = 60 ∧
    acd (-(1 / 2)) = 180 - 60 ∧ (180 : ℝ) - 60 = 120 := by
  refine ⟨znane_st.2.1, znane_st.2.2.1, fun a => (meje_st a).1, fun a => (meje_st a).2.1, fun a => (meje_st a).2.2.2.2.2.1,
    fun a => ?_, fun a => (meje_st a).2.2.1, znane_st.2.2.2.1, by rw [znane_st.2.2.2.2.1]; norm_num, by norm_num⟩
  rw [← not_le, ← not_le, not_iff_not, ← Real.arccos_le_pi_div_two, acd, div_le_iff₀ Real.pi_pos]
  constructor <;> intro h <;> linarith
/-- Primer 1, obrazec: za −1 ≤ a ≤ 1 je cos x = a natanko pri x = ±x₁ + k·360°, x₁ = arccos a.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer1-obrazec
besedilo: »$\cos x = a \ \Rightarrow\ x = \pm x_1 + k \cdot 360^\circ$, $\ x_1 = \arccos a$« -/
theorem primer1_obrazec (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.cos (st x) = a ↔ ∃ k : ℤ, x = acd a + k * 360 ∨ x = -acd a + k * 360 := cos_stopinje a x h1 h2
/-- Predpostavki trditve `primer1_obrazec` se dasta izpolniti. -/
example := primer1_obrazec (-(1 / 2)) 120 (by norm_num) (by norm_num)
/-- Primer 1, korak 1: cos 60° = 1/2; kosinus je negativen v vsem drugem kvadrantu (90° < x < 180°), tudi pri 120°; arccos(−1/2) = 180° − 60° = 120°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer1-osnovna
besedilo: »Osnovna rešitev: $\cos 60^\circ = \frac{1}{2}$, kosinus je negativen v drugem kvadrantu, zato $x_1 = 180^\circ - 60^\circ = 120^\circ$.« -/
theorem primer1_osnovna : Real.cos (st 60) = 1 / 2 ∧ Real.cos (st 120) < 0 ∧ 90 < acd (-(1 / 2)) ∧
    acd (-(1 / 2)) = 180 - 60 ∧ (180 : ℝ) - 60 = 120 ∧ (∀ x : ℝ, 90 < x → x < 180 → Real.cos (st x) < 0) := by
  refine ⟨vrednosti_st.2.1, by rw [vrednosti_st.2.2.1]; norm_num, ?_, ?_, by norm_num, fun x h1 h2 => ?_⟩
  · rw [znane_st.2.2.2.2.1]; norm_num
  · rw [znane_st.2.2.2.2.1]; norm_num
  · have hp := Real.pi_pos
    exact Real.cos_neg_of_pi_div_two_lt_of_lt (by unfold st; nlinarith) (by unfold st; nlinarith)
/-- Predpostavki zadnjega dela trditve `primer1_osnovna` se dasta izpolniti (120° je v drugem kvadrantu). -/
example := primer1_osnovna.2.2.2.2.2 120 (by norm_num) (by norm_num)
/-- Primer 1, korak 2: cos x = −1/2 natanko pri x = ±120° + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer1-splosna
besedilo: »Splošna rešitev: $x = \pm 120^\circ + k \cdot 360^\circ$, $k \in \mathbb{Z}$.« -/
theorem primer1_splosna (x : ℝ) : Real.cos (st x) = -(1 / 2) ↔ ∃ k : ℤ, x = 120 + k * 360 ∨ x = -120 + k * 360 := by
  rw [← vrednosti_st.2.2.1, cos_deg]
/-- Primer 1, korak 3: 120 + k·360 je na [0, 360) samo pri k = 0, −120 + k·360 samo pri k = 1; rešitvi sta 120° in
−120° + 360° = 240°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer1-interval
besedilo: »Na intervalu: pri $+120^\circ$ vzamemo $k = 0$ in dobimo $120^\circ$. Pri $-120^\circ$ vzamemo $k = 1$ in dobimo $-120^\circ + 360^\circ = 240^\circ$.« -/
theorem primer1_interval : (∀ k : ℤ, (120 + k * 360 : ℝ) ∈ Set.Ico 0 360 ↔ k = 0) ∧
    (∀ k : ℤ, (-120 + k * 360 : ℝ) ∈ Set.Ico 0 360 ↔ k = 1) ∧ (-120 : ℝ) + 360 = 240 ∧
    {x ∈ Set.Ico (0 : ℝ) 360 | Real.cos (st x) = -(1 / 2)} = {120, 240} := by
  have h1 : ∀ k : ℤ, (120 + k * 360 : ℝ) ∈ Set.Ico 0 360 ↔ k = 0 := fun k =>
    ⟨fun h => int_med k 0 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2]), by rintro rfl; norm_num⟩
  have h2 : ∀ k : ℤ, (-120 + k * 360 : ℝ) ∈ Set.Ico 0 360 ↔ k = 1 := fun k =>
    ⟨fun h => int_med k 1 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2]), by rintro rfl; norm_num⟩
  refine ⟨h1, h2, by norm_num, ?_⟩
  ext x; constructor
  · rintro ⟨hx, h⟩
    obtain ⟨k, rfl | rfl⟩ := (primer1_splosna x).mp h
    · rw [(h1 k).mp hx]; left; norm_num
    · rw [(h2 k).mp hx]; right; norm_num
  · rintro (rfl | rfl)
    exacts [⟨by norm_num, (primer1_splosna _).mpr ⟨0, Or.inl (by norm_num)⟩⟩,
      ⟨by norm_num, (primer1_splosna _).mpr ⟨1, Or.inr (by norm_num)⟩⟩]
/-- Primer 5, obrazec: arcsin a in arctan a ležita med −90° in 90°, arccos a med 0° in 180°; arccos(−a) = 180° − arccos a.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer5-obrazec
besedilo: »$\arcsin$ in $\arctan$: kot med $-90^\circ$ in $90^\circ$; $\arccos$: kot med $0^\circ$ in $180^\circ$; $\arccos(-a) = 180^\circ - \arccos a$« -/
theorem primer5_obrazec (a : ℝ) : (-90 ≤ asd a ∧ asd a ≤ 90) ∧ (-90 < atd a ∧ atd a < 90) ∧ (0 ≤ acd a ∧ acd a ≤ 180) ∧
    acd (-a) = 180 - acd a := ⟨(meje_st a).2.2.2.1, (meje_st a).2.2.2.2.1, (meje_st a).2.2.2.2.2, (meje_st a).2.2.1⟩
/-- Primer 5, korak 1: sin 60° = √3/2, arcsin(−√3/2) = −60° = −π/3, −60° je med −90° in 90°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer5-arcsin
besedilo: »$\sin 60^\circ = \frac{\sqrt{3}}{2}$, zato je $\arcsin\left(-\frac{\sqrt{3}}{2}\right) = -60^\circ = -\frac{\pi}{3}$. Kot leži med $-90^\circ$ in $90^\circ$.« -/
theorem primer5_arcsin : Real.sin (st 60) = √3 / 2 ∧ asd (-(√3 / 2)) = -60 ∧ Real.arcsin (-(√3 / 2)) = -(π / 3) ∧
    (-90 : ℝ) < -60 ∧ (-60 : ℝ) < 90 :=
  ⟨vrednosti_st.2.2.2.1, znane_st.2.2.2.2.2.1, primer5_tocno.1, by norm_num, by norm_num⟩
/-- Primer 5, korak 2: cos 45° = √2/2, arccos(−√2/2) = 180° − 45° = 135° = 3π/4; −45° ni med 0° in 180°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer5-arccos
besedilo: »$\cos 45^\circ = \frac{\sqrt{2}}{2}$. Za negativno vrednost vzamemo kot v II. kvadrantu: $\arccos\left(-\frac{\sqrt{2}}{2}\right) = 180^\circ - 45^\circ = 135^\circ = \frac{3\pi}{4}$. Kot $-45^\circ$ bi bil napačen, ker ni med $0^\circ$ in $180^\circ$.« -/
theorem primer5_arccos : Real.cos (st 45) = √2 / 2 ∧ acd (-(√2 / 2)) = 180 - 45 ∧ (180 : ℝ) - 45 = 135 ∧
    Real.arccos (-(√2 / 2)) = 3 * π / 4 ∧ (-45 : ℝ) ∉ Set.Icc (0 : ℝ) 180 := by
  refine ⟨vrednosti_st.2.2.2.2.1, by rw [znane_st.2.2.2.2.2.2.1]; norm_num, by norm_num, primer5_tocno.2.1, ?_⟩
  rintro ⟨h, -⟩; norm_num at h
/-- Primer 5, korak 3: tan 30° = √3/3, arctan(−√3/3) = −30° = −π/6.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer5-arctan
besedilo: »$\tan 30^\circ = \frac{\sqrt{3}}{3}$, zato je $\arctan\left(-\frac{\sqrt{3}}{3}\right) = -30^\circ = -\frac{\pi}{6}$.« -/
theorem primer5_arctan : Real.tan (st 30) = √3 / 3 ∧ atd (-(√3 / 3)) = -30 ∧ Real.arctan (-(√3 / 3)) = -(π / 6) :=
  ⟨vrednosti_st.2.2.2.2.2.2.1, znane_st.2.2.2.2.2.2.2.1, primer5_tocno.2.2.1⟩
/-- Pomožna trditev: član družine `x = c·π + k·p·π` z `l·π ≤ x < h·π` zadošča `l ≤ c + k·p < h`.
pomozno -/
theorem druzina_pi (c p l h x : ℝ) (k : ℤ) (hx : x = c * π + k * (p * π)) (h1 : l * π ≤ x)
    (h2 : x < h * π) : l ≤ c + k * p ∧ c + k * p < h := by
  have hpi := Real.pi_pos
  rw [hx] at h1 h2
  constructor
  · by_contra hc; push Not at hc; nlinarith
  · by_contra hc; push Not at hc; nlinarith
/-- Razlaga 1, 2: `sin x = 1/2` natanko pri `x = 30° + k·360°` ali `x = 150° + k·360°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-pol
besedilo: »Vse rešitve zato zapišemo z dvema izrazoma: $$x = 30^\circ + k \cdot 360^\circ \quad \text{ali} \quad x = 150^\circ + k \cdot 360^\circ$$« -/
theorem sin_pol (x : ℝ) : Real.sin x = 1 / 2 ↔ ∃ k : ℤ, x = π / 6 + k * (2 * π) ∨ x = 5 * π / 6 + k * (2 * π) := by
  rw [sin_splosna _ _ (by norm_num) (by norm_num), znane_vrednosti.2.2.2.1]
  constructor
  · rintro ⟨k, hk | hk⟩
    · exact ⟨k, Or.inl hk⟩
    · exact ⟨k, Or.inr (by rw [hk]; ring)⟩
  · rintro ⟨k, hk | hk⟩
    · exact ⟨k, Or.inl hk⟩
    · exact ⟨k, Or.inr (by rw [hk]; ring)⟩
/-- Razlaga 2, tabela: `30°, 390°, 750°, −330°` (prva družina) in `150°, 510°, 870°, −210°` (druga družina) so
rešitve `sin x = 1/2`.
trditev: MAT-SS-3/trigonometrijske-enacbe#tabela-druzin
besedilo: »| $30^\circ$ | $150^\circ$ | | $390^\circ$ | $510^\circ$ | | $750^\circ$ | $870^\circ$ | | $-330^\circ$ | $-210^\circ$ |« -/
theorem tabela_druzin :
    Real.sin (30 * π / 180) = 1 / 2 ∧ Real.sin (390 * π / 180) = 1 / 2 ∧ Real.sin (750 * π / 180) = 1 / 2 ∧
    Real.sin (-330 * π / 180) = 1 / 2 ∧ Real.sin (150 * π / 180) = 1 / 2 ∧
    Real.sin (510 * π / 180) = 1 / 2 ∧ Real.sin (870 * π / 180) = 1 / 2 ∧
    Real.sin (-210 * π / 180) = 1 / 2 := by
  refine ⟨(sin_pol _).mpr ⟨0, Or.inl (by push_cast; ring)⟩, (sin_pol _).mpr ⟨1, Or.inl (by push_cast; ring)⟩,
    (sin_pol _).mpr ⟨2, Or.inl (by push_cast; ring)⟩, (sin_pol _).mpr ⟨-1, Or.inl (by push_cast; ring)⟩,
    (sin_pol _).mpr ⟨0, Or.inr (by push_cast; ring)⟩, (sin_pol _).mpr ⟨1, Or.inr (by push_cast; ring)⟩,
    (sin_pol _).mpr ⟨2, Or.inr (by push_cast; ring)⟩, (sin_pol _).mpr ⟨-1, Or.inr (by push_cast; ring)⟩⟩
/-- Razlaga 5: v radianih `sin x = 0,5` natanko pri `x = π/6 + 2kπ` ali `x = 5π/6 + 2kπ`.
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-pol-radiani
besedilo: »Za $\sin x = 0{,}5$ dobiš $x = \frac{\pi}{6} + 2k\pi$ ali $x = \frac{5\pi}{6} + 2k\pi$.« -/
theorem sin_pol_radiani (x : ℝ) :
    Real.sin x = 0.5 ↔ ∃ k : ℤ, x = π / 6 + 2 * k * π ∨ x = 5 * π / 6 + 2 * k * π := by
  rw [show (0.5:ℝ) = 1 / 2 by norm_num, sin_pol]
  constructor <;> rintro ⟨k, hk | hk⟩ <;> refine ⟨k, ?_⟩ <;> [left; right; left; right] <;>
    (rw [hk]; ring)
/-- Zakaj se tega učimo in Razlaga 2, premisli: telefon se vrti s 6° na sekundo; v prvih 120 s pokaže
`sin x = 0,5` natanko ob 5, 25, 65 in 85 s.
trditev: MAT-SS-3/trigonometrijske-enacbe#telefon
besedilo: »Ob $5\,\text{s}$, $25\,\text{s}$, $65\,\text{s}$ in $85\,\text{s}$.« -/
theorem telefon (t : ℝ) (h0 : 0 ≤ t) (h1 : t < 120) :
    Real.sin (6 * t * π / 180) = 1 / 2 ↔ t = 5 ∨ t = 25 ∨ t = 65 ∨ t = 85 := by
  rw [sin_pol]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (1 / 6) 2 0 4 (6 * t * π / 180) k (by rw [hk]; ring) (by nlinarith [Real.pi_pos])
        (by nlinarith [Real.pi_pos])
      have hk' : t = 5 + 60 * k := by
        have := mul_right_cancel₀ Real.pi_ne_zero (show (t / 30) * π = (1 / 6 + 2 * k) * π by linarith)
        linarith
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · left; rw [hk']; norm_num
      · right; right; left; rw [hk']; norm_num
    · obtain ⟨a, b⟩ := druzina_pi (5 / 6) 2 0 4 (6 * t * π / 180) k (by rw [hk]; ring) (by nlinarith [Real.pi_pos])
        (by nlinarith [Real.pi_pos])
      have hk' : t = 25 + 60 * k := by
        have := mul_right_cancel₀ Real.pi_ne_zero (show (t / 30) * π = (5 / 6 + 2 * k) * π by linarith)
        linarith
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · right; left; rw [hk']; norm_num
      · right; right; right; rw [hk']; norm_num
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨0, Or.inl (by push_cast; ring)⟩
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
    · exact ⟨1, Or.inl (by push_cast; ring)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
/-- Predpostavke trditve `telefon` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 5 ∧ (5:ℝ) < 120 := (by norm_num); telefon (h0 := w.1) (h1 := w.2)
/-- Pomožna trditev: na `[0°, 360°)` je `cos x = 0` natanko pri 90° in 270°.
pomozno -/
theorem cos_nic (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) : Real.cos x = 0 ↔ x = π / 2 ∨ x = 3 * π / 2 := by
  rw [Real.cos_eq_zero_iff]
  constructor
  · rintro ⟨k, hk⟩
    obtain ⟨a, b⟩ := druzina_pi (1 / 2) 1 0 2 (x) k (by rw [hk]; ring) (by linarith) (by linarith)
    have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
    have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
    interval_cases k
    · left; rw [hk]; ring
    · right; rw [hk]; ring
  · rintro (rfl | rfl)
    · exact ⟨0, by push_cast; ring⟩
    · exact ⟨1, by push_cast; ring⟩
/-- Pomožna trditev: na `[0°, 360°)` je `sin x = 1/2` natanko pri 30° in 150°.
pomozno -/
theorem sin_pol_int (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) :
    Real.sin x = 1 / 2 ↔ x = π / 6 ∨ x = 5 * π / 6 := by
  rw [sin_pol]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (1 / 6) 2 0 2 (x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      left; rw [hk, this]; simp
    · obtain ⟨a, b⟩ := druzina_pi (5 / 6) 2 0 2 (x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      right; rw [hk, this]; simp
  · rintro (rfl | rfl)
    · exact ⟨0, Or.inl (by simp)⟩
    · exact ⟨0, Or.inr (by simp)⟩
/-- Razlaga 5, premisli: `sin x = 1` ima na `[0°, 360°)` eno samo rešitev, 90° (`180° − 90° = 90°`).
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-ena
besedilo: »Samo eno, $x = 90^\circ$. Premica $y = 1$ se krožnice le dotakne. Druga družina da $180^\circ - 90^\circ = 90^\circ$, isti kot kot prva.« -/
theorem sin_ena (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) : Real.sin x = 1 ↔ x = π / 2 := by
  constructor
  · intro h
    have hc : Real.cos x = 0 := by
      have := Real.sin_sq_add_cos_sq x
      rw [h] at this; nlinarith [sq_nonneg (Real.cos x)]
    rcases (cos_nic x h0 h1).mp hc with h2 | h2
    · exact h2
    · rw [h2] at h
      rw [show 3 * π / 2 = π / 2 + π by ring, Real.sin_add_pi, Real.sin_pi_div_two] at h
      norm_num at h
  · rintro rfl; exact Real.sin_pi_div_two
/-- Predpostavke trditve `sin_ena` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 2 * π := ⟨le_rfl, by positivity⟩; sin_ena (h0 := w.1) (h1 := w.2)
/-- Primer 1: `cos x = −1/2` natanko pri `x = ±120° + k·360°`; na `[0°, 360°)` sta rešitvi 120° in
`−120° + 360° = 240°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer1
besedilo: »Odgovor: $x = \pm 120^\circ + k \cdot 360^\circ$; na $[0^\circ, 360^\circ)$ sta rešitvi $120^\circ$ in $240^\circ$.« -/
theorem primer1 :
    (∀ x : ℝ, Real.cos x = -(1 / 2) ↔
      ∃ k : ℤ, x = 2 * π / 3 + k * (2 * π) ∨ x = -(2 * π / 3) + k * (2 * π)) ∧
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (Real.cos x = -(1 / 2) ↔ x = 2 * π / 3 ∨ x = 4 * π / 3)) := by
  have ha : Real.arccos (-(1 / 2)) = 2 * π / 3 := by
    rw [znane_vrednosti.2.2.2.2.2.2.1]; ring
  have hg : ∀ x : ℝ, Real.cos x = -(1 / 2) ↔
      ∃ k : ℤ, x = 2 * π / 3 + k * (2 * π) ∨ x = -(2 * π / 3) + k * (2 * π) := by
    intro x; rw [cos_splosna _ _ (by norm_num) (by norm_num), ha]
  refine ⟨hg, fun x h0 h1 => ?_⟩
  rw [hg]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (2 / 3) 2 0 2 (x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      left; rw [hk, this]; simp
    · obtain ⟨a, b⟩ := druzina_pi (-(2 / 3)) 2 0 2 (x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
      right; rw [hk, this]; push_cast; ring
  · rintro (rfl | rfl)
    · exact ⟨0, Or.inl (by simp)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
/-- Primer 3, obrazec (radiani): za −1 ≤ a ≤ 1 in y = 100πt je sin y = a natanko pri y = x₁ + 2kπ ali y = π − x₁ + 2kπ.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3-obrazec
besedilo: »$\sin y = a \ \Rightarrow\ y = x_1 + 2k\pi$ ali $y = \pi - x_1 + 2k\pi$, z novo neznanko $y = 100\pi t$« -/
theorem primer3_obrazec (a t : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) : Real.sin (100 * π * t) = a ↔
    ∃ k : ℤ, 100 * π * t = Real.arcsin a + 2 * k * π ∨ 100 * π * t = π - Real.arcsin a + 2 * k * π := by
  rw [sin_splosna a _ h1 h2]
  exact exists_congr fun k => by rw [show (k : ℝ) * (2 * π) = 2 * k * π by ring]
/-- Predpostavki trditve `primer3_obrazec` se dasta izpolniti. -/
example := primer3_obrazec 0.5 0.01 (by norm_num) (by norm_num)
/-- Primer 3, korak 1: 325 sin(100πt) = 162,5 ⇔ sin(100πt) = 162,5/325 = 0,5.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3-delimo
besedilo: »Delimo z amplitudo: $\sin(100\pi t) = \dfrac{162{,}5}{325} = 0{,}5$.« -/
theorem primer3_delimo (t : ℝ) : (325 * Real.sin (100 * π * t) = 162.5 ↔ Real.sin (100 * π * t) = 162.5 / 325) ∧
    (162.5 : ℝ) / 325 = 0.5 := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, by norm_num⟩ <;> norm_num at h ⊢ <;> linarith
/-- Primer 3, korak 2: za y = 100πt je sin y = 0,5 natanko pri y = π/6 + 2kπ ali y = 5π/6 + 2kπ.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3-argument
besedilo: »Celoten argument označimo z $y = 100\pi t$ in rešimo $\sin y = 0{,}5$: $y = \dfrac{\pi}{6} + 2k\pi$ ali $y = \dfrac{5\pi}{6} + 2k\pi$.« -/
theorem primer3_argument (t y : ℝ) (hy : y = 100 * π * t) : (Real.sin (100 * π * t) = 0.5 ↔ Real.sin y = 0.5) ∧
    (Real.sin y = 0.5 ↔ ∃ k : ℤ, y = π / 6 + 2 * k * π ∨ y = 5 * π / 6 + 2 * k * π) :=
  ⟨by rw [hy], sin_pol_radiani y⟩
/-- Predpostavka trditve `primer3_argument` se da izpolniti. -/
example := primer3_argument 1 (100 * π * 1) rfl
/-- Primer 3, korak 4: 1/50 = 0,02; časa 1/600 + k/50 in 1/120 + k/50 sta v prvi periodi [0; 0,02) natanko pri k = 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3-prva-perioda
besedilo: »V prvi periodi je $k = 0$, saj že $k = 1$ prišteje celo periodo $\frac{1}{50}\,\text{s} = 0{,}02\,\text{s}$.« -/
theorem primer3_prva_perioda (k : ℤ) : (1 : ℝ) / 50 = 0.02 ∧ ((1 / 600 + k / 50 : ℝ) ∈ Set.Ico 0 0.02 ↔ k = 0) ∧
    ((1 / 120 + k / 50 : ℝ) ∈ Set.Ico 0 0.02 ↔ k = 0) := by
  refine ⟨by norm_num, ⟨fun ⟨h, h'⟩ => ?_, ?_⟩, ⟨fun ⟨h, h'⟩ => ?_, ?_⟩⟩
  · norm_num at h'; exact int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
  · rintro rfl; norm_num
  · norm_num at h'; exact int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
  · rintro rfl; norm_num
/-- Primer 3: `325 sin(100πt) = 162,5` za `0 ≤ t < 0,02` natanko pri `t = 1/600 s` in `t = 1/120 s`
(`sin(100πt) = 162,5/325 = 0,5`, `y = 100πt`); `1/600 ≈ 0,00167`, `1/120 ≈ 0,00833`, perioda `1/50 = 0,02`.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3
besedilo: »$t_1 = \dfrac{1}{600}\,\text{s} \approx 0{,}00167\,\text{s}$ in $t_2 = \dfrac{1}{120}\,\text{s} \approx 0{,}00833\,\text{s}$.« -/
theorem primer3 (t : ℝ) (h0 : 0 ≤ t) (h1 : t < 0.02) :
    ((162.5:ℝ) / 325 = 0.5 ∧ (1:ℝ) / 50 = 0.02) ∧
    (325 * Real.sin (100 * π * t) = 162.5 ↔ t = 1 / 600 ∨ t = 1 / 120) ∧
    |(1:ℝ) / 600 - 0.00167| < 0.000005 ∧ |(1:ℝ) / 120 - 0.00833| < 0.000005 := by
  refine ⟨⟨by norm_num, by norm_num⟩, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  have e : 325 * Real.sin (100 * π * t) = 162.5 ↔ Real.sin (100 * π * t) = 1 / 2 := by
    constructor <;> intro h <;> linarith
  rw [e, sin_pol]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (1 / 6) 2 0 2 (100 * π * t) k (by rw [hk]; ring) (by nlinarith [Real.pi_pos])
        (by nlinarith [Real.pi_pos])
      have hk0 := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      subst hk0
      push_cast at hk
      left
      have := mul_right_cancel₀ Real.pi_ne_zero (show (100 * t) * π = (1 / 6) * π by linarith)
      linarith
    · obtain ⟨a, b⟩ := druzina_pi (5 / 6) 2 0 2 (100 * π * t) k (by rw [hk]; ring) (by nlinarith [Real.pi_pos])
        (by nlinarith [Real.pi_pos])
      have hk0 := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      subst hk0
      push_cast at hk
      right
      have := mul_right_cancel₀ Real.pi_ne_zero (show (100 * t) * π = (5 / 6) * π by linarith)
      linarith
  · rintro (rfl | rfl)
    · exact ⟨0, Or.inl (by push_cast; ring)⟩
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
/-- Predpostavke trditve `primer3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 0.02 := (by norm_num); primer3 (h0 := w.1) (h1 := w.2)
/-- Primer 3, korak 3: iz `y = π/6 + 2kπ` ali `5π/6 + 2kπ` in `y = 100πt` sledi `t = 1/600 + k/50` ali
`t = 1/120 + k/50`.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer3-t
besedilo: »Iz $y$ izračunamo $t$, tako da delimo s $100\pi$: $t = \dfrac{1}{600} + \dfrac{k}{50}$ ali $t = \dfrac{1}{120} + \dfrac{k}{50}$ (v sekundah).« -/
theorem primer3_t (t : ℝ) (k : ℤ) :
    (100 * π * t = π / 6 + 2 * k * π ↔ t = 1 / 600 + k / 50) ∧
    (100 * π * t = 5 * π / 6 + 2 * k * π ↔ t = 1 / 120 + k / 50) := by
  have hpi := Real.pi_ne_zero
  constructor <;> constructor <;> intro h
  · have := mul_right_cancel₀ hpi (show (100 * t) * π = (1 / 6 + 2 * k) * π by linarith); linarith
  · rw [h]; ring
  · have := mul_right_cancel₀ hpi (show (100 * t) * π = (5 / 6 + 2 * k) * π by linarith); linarith
  · rw [h]; ring
/-- Primer 4, obrazec: sin 2x = 2 sin x cos x; produkt je 0 natanko tedaj, ko je vsaj en faktor 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer4-obrazec
besedilo: »$\sin 2x = 2\sin x\cos x$; produkt je $0$, ko je vsaj en faktor $0$.« -/
theorem primer4_obrazec : (∀ x, Real.sin (2 * x) = 2 * Real.sin x * Real.cos x) ∧
    ∀ u v : ℝ, u * v = 0 ↔ u = 0 ∨ v = 0 := ⟨Real.sin_two_mul, fun _ _ => mul_eq_zero⟩
/-- Primer 4, korak 1: enačba sin 2x = cos x je 2 sin x cos x = cos x.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer4-razpis
besedilo: »Dvojni kot razpišemo: $2\sin x\cos x = \cos x$.« -/
theorem primer4_razpis (x : ℝ) : Real.sin (2 * x) = Real.cos x ↔ 2 * Real.sin x * Real.cos x = Real.cos x := by
  rw [Real.sin_two_mul]
/-- Primer 4, korak 2: 2 sin x cos x = cos x ⇔ cos x (2 sin x − 1) = 0; vsak x s cos x = 0 je rešitev enačbe, deljena
enačba 2 sin x = 1 pa pri takem x (sin x = ±1) ne velja.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer4-izpostavi
besedilo: »Vse prenesemo na levo in izpostavimo: $\cos x\,(2\sin x - 1) = 0$. S $\cos x$ ne delimo, ker bi izgubili rešitve, pri katerih je $\cos x = 0$.« -/
theorem primer4_izpostavi : (∀ x, 2 * Real.sin x * Real.cos x = Real.cos x ↔ Real.cos x * (2 * Real.sin x - 1) = 0) ∧
    {x | Real.cos x = 0} ⊆ {x | 2 * Real.sin x * Real.cos x = Real.cos x} ∧
    {x | Real.cos x = 0} ∩ {x | 2 * Real.sin x = 1} = ∅ := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, fun x (h : Real.cos x = 0) => ?_, ?_⟩
  · show 2 * Real.sin x * Real.cos x = Real.cos x
    rw [h, mul_zero]
  · ext x
    refine ⟨fun ⟨(h1 : Real.cos x = 0), (h2 : 2 * Real.sin x = 1)⟩ => ?_, fun h => h.elim⟩
    have := Real.sin_sq_add_cos_sq x
    rw [h1, show Real.sin x = 1 / 2 by linarith] at this; norm_num at this
/-- Primer 4, korak 3: cos x (2 sin x − 1) = 0 ⇔ cos x = 0 ali sin x = 1/2.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer4-faktorja
besedilo: »Dobimo dve enostavni enačbi: $\cos x = 0$ ali $\sin x = \frac{1}{2}$.« -/
theorem primer4_faktorja (x : ℝ) : Real.cos x * (2 * Real.sin x - 1) = 0 ↔ Real.cos x = 0 ∨ Real.sin x = 1 / 2 := by
  rw [mul_eq_zero]; exact or_congr Iff.rfl ⟨fun h => by linarith, fun h => by linarith⟩
/-- Primer 4 (in Pogoste napake): `sin 2x = cos x` je enakovredno `cos x (2 sin x − 1) = 0`; z deljenjem s
`cos x` bi izgubili 90° in 270°; na `[0°, 360°)` so rešitve 30°, 90°, 150°, 270°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer4
besedilo: »Skupaj štiri rešitve: $30^\circ$, $90^\circ$, $150^\circ$, $270^\circ$.« -/
theorem primer4 (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) :
    (Real.sin (2 * x) = Real.cos x ↔ Real.cos x * (2 * Real.sin x - 1) = 0) ∧
    (Real.sin (2 * x) = Real.cos x ↔ x = π / 6 ∨ x = π / 2 ∨ x = 5 * π / 6 ∨ x = 3 * π / 2) := by
  have e : Real.sin (2 * x) = Real.cos x ↔ Real.cos x * (2 * Real.sin x - 1) = 0 := by
    rw [Real.sin_two_mul]; constructor <;> intro h <;> linarith
  refine ⟨e, ?_⟩
  rw [e, mul_eq_zero, cos_nic x h0 h1,
    show 2 * Real.sin x - 1 = 0 ↔ Real.sin x = 1 / 2 by constructor <;> intro h <;> linarith,
    sin_pol_int x h0 h1]
  tauto
/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 2 * π := ⟨le_rfl, by positivity⟩; primer4 (h0 := w.1) (h1 := w.2)
/-- Razlaga 6 in Primer 6, korak 1: vsota v produkt `sin α + sin β = 2 sin((α + β)/2) cos((α − β)/2)`, zato
`sin 3x + sin x = 2 sin 2x cos x`.
trditev: MAT-SS-3/trigonometrijske-enacbe#vsota-v-produkt
besedilo: »$$\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$$« -/
theorem vsota_v_produkt (α β x : ℝ) :
    Real.sin α + Real.sin β = 2 * Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) ∧
    Real.sin (3 * x) + Real.sin x = 2 * Real.sin (2 * x) * Real.cos x := by
  have key : ∀ α β : ℝ, Real.sin α + Real.sin β = 2 * Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) := by
    intro α β
    have h1 := Real.sin_add ((α + β) / 2) ((α - β) / 2)
    have h2 := Real.sin_sub ((α + β) / 2) ((α - β) / 2)
    rw [show (α + β) / 2 + (α - β) / 2 = α by ring] at h1
    rw [show (α + β) / 2 - (α - β) / 2 = β by ring] at h2
    rw [h1, h2]; ring
  refine ⟨key α β, ?_⟩
  rw [key]; congr 2 <;> ring_nf
/-- Primer 6, obrazec: vsota sinusov v produkt; produkt je 0 natanko tedaj, ko je vsaj en faktor 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6-obrazec
besedilo: »$\sin\alpha + \sin\beta = 2\sin\dfrac{\alpha + \beta}{2}\cos\dfrac{\alpha - \beta}{2}$; produkt je $0$, ko je vsaj en faktor $0$.« -/
theorem primer6_obrazec : (∀ α β, Real.sin α + Real.sin β = 2 * Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2)) ∧
    ∀ u v : ℝ, u * v = 0 ↔ u = 0 ∨ v = 0 := ⟨fun α β => (vsota_v_produkt α β 0).1, fun _ _ => mul_eq_zero⟩
/-- Primer 6, korak 1: (3x + x)/2 = 2x, (3x − x)/2 = x, zato sin 3x + sin x = 2 sin 2x cos x.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6-produkt
besedilo: »Levo stran zapišemo kot produkt. Ker je $\frac{3x + x}{2} = 2x$ in $\frac{3x - x}{2} = x$, velja $\sin 3x + \sin x = 2\sin 2x\cos x$.« -/
theorem primer6_produkt (x : ℝ) : (3 * x + x) / 2 = 2 * x ∧ (3 * x - x) / 2 = x ∧
    Real.sin (3 * x) + Real.sin x = 2 * Real.sin (2 * x) * Real.cos x :=
  ⟨by ring, by ring, (vsota_v_produkt 0 0 x).2⟩
/-- Primer 6, korak 2: sin 3x + sin x = cos x ⇔ 2 sin 2x cos x = cos x ⇔ cos x (2 sin 2x − 1) = 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6-izpostavi
besedilo: »Enačba je zdaj $2\sin 2x\cos x = \cos x$. Vse prenesemo na levo in izpostavimo: $\cos x\,(2\sin 2x - 1) = 0$.« -/
theorem primer6_izpostavi (x : ℝ) :
    (Real.sin (3 * x) + Real.sin x = Real.cos x ↔ 2 * Real.sin (2 * x) * Real.cos x = Real.cos x) ∧
    (2 * Real.sin (2 * x) * Real.cos x = Real.cos x ↔ Real.cos x * (2 * Real.sin (2 * x) - 1) = 0) :=
  ⟨by rw [(vsota_v_produkt 0 0 x).2], by constructor <;> intro h <;> linarith⟩
/-- Primer 6, korak 3: na [0°, 360°) je cos x = 0 natanko pri 90° in 270°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6-cos
besedilo: »$\cos x = 0$: $x = 90^\circ$ ali $x = 270^\circ$.« -/
theorem primer6_cos : {x ∈ Set.Ico (0 : ℝ) 360 | Real.cos (st x) = 0} = {90, 270} := by
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, h⟩
    obtain ⟨k, rfl⟩ := (cos_deg_nic x).mp h
    rcases celo2 k 0 (by push_cast; linarith) (by push_cast; linarith) with rfl | rfl
    exacts [Or.inl (by norm_num), Or.inr (by norm_num)]
  · rintro (rfl | rfl)
    exacts [⟨by norm_num, (cos_deg_nic _).mpr ⟨0, by norm_num⟩⟩, ⟨by norm_num, (cos_deg_nic _).mpr ⟨1, by norm_num⟩⟩]
/-- Primer 6: `sin 3x + sin x = cos x` je `cos x (2 sin 2x − 1) = 0`; na `[0°, 360°)` je šest rešitev:
15°, 75°, 90°, 195°, 255°, 270°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6
besedilo: »Odgovor: enačba ima na intervalu šest rešitev: $15^\circ$, $75^\circ$, $90^\circ$, $195^\circ$, $255^\circ$ in $270^\circ$.« -/
theorem primer6 (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) :
    Real.sin (3 * x) + Real.sin x = Real.cos x ↔
      x = π / 12 ∨ x = 5 * π / 12 ∨ x = π / 2 ∨ x = 13 * π / 12 ∨ x = 17 * π / 12 ∨ x = 3 * π / 2 := by
  rw [(vsota_v_produkt 0 0 x).2]
  have e : 2 * Real.sin (2 * x) * Real.cos x = Real.cos x ↔ Real.cos x * (2 * Real.sin (2 * x) - 1) = 0 := by
    constructor <;> intro h <;> linarith
  rw [e, mul_eq_zero, cos_nic x h0 h1,
    show 2 * Real.sin (2 * x) - 1 = 0 ↔ Real.sin (2 * x) = 1 / 2 by constructor <;> intro h <;> linarith,
    sin_pol]
  constructor
  · rintro ((h | h) | ⟨k, hk | hk⟩)
    · right; right; left; exact h
    · right; right; right; right; right; exact h
    · obtain ⟨a, b⟩ := druzina_pi (1 / 6) 2 0 4 (2 * x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · left; linarith
      · right; right; right; left; push_cast at hk; linarith
    · obtain ⟨a, b⟩ := druzina_pi (5 / 6) 2 0 4 (2 * x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · right; left; push_cast at hk; linarith
      · right; right; right; right; left; push_cast at hk; linarith
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl)
    · right; exact ⟨0, Or.inl (by push_cast; ring)⟩
    · right; exact ⟨0, Or.inr (by push_cast; ring)⟩
    · left; left; rfl
    · right; exact ⟨1, Or.inl (by push_cast; ring)⟩
    · right; exact ⟨1, Or.inr (by push_cast; ring)⟩
    · left; right; rfl
/-- Predpostavke trditve `primer6` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 2 * π := ⟨le_rfl, by positivity⟩; primer6 (h0 := w.1) (h1 := w.2)

/-! ## Numerične vrednosti krožnih funkcij -/

/-- Razlaga 3, Primer 5 (in `<<RACUN`): `arccos 0,3 ≈ 72,54° ≈ 1,266`, `arccos(−0,3) ≈ 107,46°`, preverba
`180° − 72,54° = 107,46°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#arccos-03
besedilo: »Kalkulator v načinu DEG: $\arccos(-0{,}3) \approx 107{,}46^\circ$. Preverba z zvezo: $180^\circ - \arccos 0{,}3 \approx 180^\circ - 72{,}54^\circ = 107{,}46^\circ$. ✓« -/
theorem arccos_03 :
    |Real.arccos 0.3 * 180 / π - 72.54| < 0.005 ∧ |Real.arccos 0.3 - 1.266| < 0.0005 ∧
    |Real.arccos (-0.3) * 180 / π - 107.46| < 0.005 ∧ (180:ℝ) - 72.54 = 107.46 := by
  obtain ⟨l1, u1⟩ := sin_meja 17.46 0.300039 0.300041 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := sin_meja 17.455 0.299956 0.299958 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arccos_med 0.3 (72.54 * π / 180) (72.545 * π / 180) (by positivity)
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [cos_v_sin]; norm_num at u2 ⊢; linarith) (by rw [cos_v_sin]; norm_num at l1 ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  have hpi1 := Real.pi_gt_d6
  have hpi2 := Real.pi_lt_d6
  have hneg : Real.arccos (-0.3) = π - Real.arccos 0.3 := Real.arccos_neg 0.3
  have hd : Real.arccos (-0.3) * 180 / π = 180 - Real.arccos 0.3 * 180 / π := by
    rw [hneg]; field_simp
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · obtain ⟨b1, b2⟩ := hb
    rw [abs_lt]; constructor <;> nlinarith
  · rw [hd, abs_lt]; constructor <;> linarith
/-- Razlaga 3, radiani: arcsin(1/2) = π/6, arccos(−1/2) = 2π/3; arccos 0,3 ≈ 72,54° ≈ 1,266.
trditev: MAT-SS-3/trigonometrijske-enacbe#radiani-kalkulator
besedilo: »V radianih je $\arcsin\frac{1}{2} = \frac{\pi}{6}$ in $\arccos\left(-\frac{1}{2}\right) = \frac{2\pi}{3}$. Kalkulator v načinu DEG vrne stopinje, v načinu RAD radiane: $\arccos 0{,}3 \approx 72{,}54^\circ \approx 1{,}266$.« -/
theorem radiani_kalkulator : Real.arcsin (1 / 2) = π / 6 ∧ Real.arccos (-(1 / 2)) = 2 * π / 3 ∧
    |acd 0.3 - 72.54| < 0.005 ∧ |Real.arccos 0.3 - 1.266| < 0.0005 :=
  ⟨znane_vrednosti.2.2.2.1, by rw [znane_vrednosti.2.2.2.2.2.2.1]; ring, arccos_03.1, arccos_03.2.1⟩
/-- Pomožna trditev: `19,471218° < arcsin(1/3) < 19,471223°`.
pomozno -/
theorem arcsin_tretjina :
    19.471218 * π / 180 < Real.arcsin (1 / 3) ∧ Real.arcsin (1 / 3) < 19.471223 * π / 180 := by
  obtain ⟨l1, u1⟩ := sin_meja 19.471218 0.333333289 0.333333291 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  obtain ⟨l2, u2⟩ := sin_meja 19.471223 0.333333371 0.333333373 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  exact arcsin_med (1 / 3) _ _ (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos]) (by linarith) (by linarith)
/-- Primer 2 (in Pogoste napake): `3 sin x + 1 = 0` je `sin x = −1/3`; `x₁ = arcsin(−1/3) ≈ −19,47°`; na
`[0°, 360°)` sta rešitvi natanko `x₁ + 360° ≈ 340,53°` in `180° − x₁ ≈ 199,47°` (napačno bi bilo
`180° − 19,47° = 160,53°`, kjer je sinus pozitiven).
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2
besedilo: »Odgovor: rešitvi na intervalu sta $x \approx 199{,}47^\circ$ in $x \approx 340{,}53^\circ$.« -/
theorem primer2 :
    (∀ x : ℝ, 3 * Real.sin x + 1 = 0 ↔ Real.sin x = -(1 / 3)) ∧
    |Real.arcsin (-(1 / 3)) * 180 / π - (-19.47)| < 0.005 ∧
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (Real.sin x = -(1 / 3) ↔
      x = Real.arcsin (-(1 / 3)) + 2 * π ∨ x = π - Real.arcsin (-(1 / 3)))) ∧
    |(Real.arcsin (-(1 / 3)) + 2 * π) * 180 / π - 340.53| < 0.005 ∧
    |(π - Real.arcsin (-(1 / 3))) * 180 / π - 199.47| < 0.005 ∧
    (180:ℝ) - (-19.47) = 199.47 ∧ (180:ℝ) - 19.47 = 160.53 ∧ 0 < Real.sin (160.53 * π / 180) := by
  obtain ⟨a1, a2⟩ := arcsin_tretjina
  have hn : Real.arcsin (-(1 / 3)) = -Real.arcsin (1 / 3) := Real.arcsin_neg _
  have hpi := Real.pi_pos
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ a1 a2
  have e1 : Real.arcsin (-(1 / 3)) * 180 / π = -(Real.arcsin (1 / 3) * 180 / π) := by rw [hn]; ring
  have e2 : (Real.arcsin (-(1 / 3)) + 2 * π) * 180 / π = 360 - Real.arcsin (1 / 3) * 180 / π := by
    rw [hn]; field_simp; ring
  have e3 : (π - Real.arcsin (-(1 / 3))) * 180 / π = 180 + Real.arcsin (1 / 3) * 180 / π := by
    rw [hn]; field_simp; ring
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by linarith⟩, ?_, fun x h0 h1 => ?_, ?_, ?_,
    by norm_num, by norm_num, ?_⟩
  · rw [e1, abs_lt]; constructor <;> linarith
  · rw [sin_splosna _ _ (by norm_num) (by norm_num), hn]
    constructor
    · rintro ⟨k, hk | hk⟩
      · left
        have hk1 : (k:ℝ) < 2 := by nlinarith
        have hk2 : (0:ℝ) < k := by nlinarith
        have : k = 1 := int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
        rw [hk, this]; push_cast; ring
      · right
        have hk1 : (k:ℝ) < 1 := by nlinarith
        have hk2 : (-1:ℝ) < k := by nlinarith
        have : k = 0 := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
        rw [hk, this]; push_cast; ring
    · rintro (h | h)
      · exact ⟨1, Or.inl (by rw [h]; push_cast; ring)⟩
      · exact ⟨0, Or.inr (by rw [h]; push_cast; ring)⟩
  · rw [e2, abs_lt]; constructor <;> linarith
  · rw [e3, abs_lt]; constructor <;> linarith
  · apply Real.sin_pos_of_pos_of_lt_pi <;> nlinarith
/-- Primer 2, obrazec: za −1 ≤ a ≤ 1 je sin x = a natanko pri x = x₁ + k·360° ali x = 180° − x₁ + k·360°, x₁ = arcsin a.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2-obrazec
besedilo: »$\sin x = a \ \Rightarrow\ x = x_1 + k \cdot 360^\circ$ ali $x = 180^\circ - x_1 + k \cdot 360^\circ$« -/
theorem primer2_obrazec (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.sin (st x) = a ↔ ∃ k : ℤ, x = asd a + k * 360 ∨ x = 180 - asd a + k * 360 := sin_stopinje a x h1 h2
/-- Predpostavki trditve `primer2_obrazec` se dasta izpolniti. -/
example := primer2_obrazec (-(1 / 3)) 0 (by norm_num) (by norm_num)
/-- Primer 2, korak 1: 3 sin x + 1 = 0 ⇔ 3 sin x = −1 ⇔ sin x = −1/3.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2-osamimo
besedilo: »Najprej osamimo sinus: $3\sin x = -1$, torej $\sin x = -\dfrac{1}{3}$.« -/
theorem primer2_osamimo (x : ℝ) : (3 * Real.sin x + 1 = 0 ↔ 3 * Real.sin x = -1) ∧
    (3 * Real.sin x = -1 ↔ Real.sin x = -(1 / 3)) := by
  constructor <;> constructor <;> intro h <;> linarith
/-- Primer 2, korak 2: x₁ = arcsin(−1/3) ≈ −19,47° je negativen; arcsin a < 0 natanko pri a < 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2-osnovna
besedilo: »Kalkulator: $x_1 = \arcsin\left(-\frac{1}{3}\right) \approx -19{,}47^\circ$. Kot je negativen, kar je pri $\arcsin$ negativnega števila pričakovano.« -/
theorem primer2_osnovna : |asd (-(1 / 3)) - (-19.47)| < 0.005 ∧ asd (-(1 / 3)) < 0 ∧ ∀ a, Real.arcsin a < 0 ↔ a < 0 := by
  have h : |asd (-(1 / 3)) - (-19.47)| < 0.005 := primer2.2.1
  exact ⟨h, by linarith [(abs_lt.mp h).2], fun a => Real.arcsin_lt_zero⟩
/-- Primer 2, korak 3: prva družina da na [0°, 360°) rešitev x₁ + 360° ≈ 340,53°.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2-prva
besedilo: »Prva družina: $-19{,}47^\circ + 360^\circ = 340{,}53^\circ$.« -/
theorem primer2_prva : Real.sin (st (asd (-(1 / 3)) + 360)) = -(1 / 3) ∧ |asd (-(1 / 3)) + 360 - 340.53| < 0.005 ∧
    (-19.47 : ℝ) + 360 = 340.53 := by
  have h := abs_lt.mp primer2_osnovna.1
  exact ⟨(sin_stopinje _ _ (by norm_num) (by norm_num)).mpr ⟨1, Or.inl (by norm_num)⟩,
    by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by norm_num⟩
/-- Primer 2, korak 4: druga družina da na [0°, 360°) rešitev 180° − x₁ ≈ 199,47°; 180 − (−19,47) = 199,47.
trditev: MAT-SS-3/trigonometrijske-enacbe#primer2-druga
besedilo: »Druga družina: $180^\circ - (-19{,}47^\circ) = 199{,}47^\circ$. Pazi na oklepaj: minus in minus dasta plus.« -/
theorem primer2_druga : Real.sin (st (180 - asd (-(1 / 3)))) = -(1 / 3) ∧ |180 - asd (-(1 / 3)) - 199.47| < 0.005 ∧
    (180 : ℝ) - (-19.47) = 199.47 := by
  have h := abs_lt.mp primer2_osnovna.1
  exact ⟨(sin_stopinje _ _ (by norm_num) (by norm_num)).mpr ⟨0, Or.inr (by norm_num)⟩,
    by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by norm_num⟩
/-- Pogoste napake: 180 − 19,47 = 160,53, a sin 160,53° > 0; pravilno je 180 − (−19,47) = 199,47 (rešitev 180° − x₁
enačbe sin x = −1/3), kjer je sinus negativen.
trditev: MAT-SS-3/trigonometrijske-enacbe#napaka-minus
besedilo: »Iz $x_1 = -19{,}47^\circ$ nekateri zapišejo $180^\circ - 19{,}47^\circ = 160{,}53^\circ$. Pravilno je $180^\circ - (-19{,}47^\circ) = 199{,}47^\circ$. Preveri predznak: $\sin 160{,}53^\circ$ je pozitiven, iskali pa smo negativnega.« -/
theorem napaka_minus : (180 : ℝ) - 19.47 = 160.53 ∧ 0 < Real.sin (st 160.53) ∧ (180 : ℝ) - (-19.47) = 199.47 ∧
    |180 - asd (-(1 / 3)) - 199.47| < 0.005 ∧ Real.sin (st (180 - asd (-(1 / 3)))) < 0 :=
  ⟨by norm_num, primer2.2.2.2.2.2.2.2, by norm_num, primer2_druga.2.1, by rw [primer2_druga.1]; norm_num⟩
/-- Pogoste napake: sinus nikoli ne preseže 1, zato sin x = 1,2 nima rešitve.
trditev: MAT-SS-3/trigonometrijske-enacbe#napaka-ne-obstaja
besedilo: »Pri $\sin x = 1{,}2$ kalkulator javi napako. To ni napaka kalkulatorja: sinus nikoli ne preseže $1$, zato enačba nima rešitev.« -/
theorem napaka_ne_obstaja : (∀ x, Real.sin x ≤ 1) ∧ {x | Real.sin x = 1.2} = ∅ := by
  refine ⟨Real.sin_le_one, ?_⟩
  ext x; exact ⟨fun (h : Real.sin x = 1.2) => by linarith [Real.sin_le_one x, h], fun h => h.elim⟩
/-- Pomožna trditev: kota z enakima sinusom in kosinusom se razlikujeta za k·360°.
pomozno -/
theorem isti_kot (x d : ℝ) (h1 : Real.sin (st x) = Real.sin (st d)) (h2 : Real.cos (st x) = Real.cos (st d)) :
    ∃ k : ℤ, x = d + k * 360 := by
  have h : Real.cos (st x - st d) = 1 := by
    rw [Real.cos_sub, h1, h2]; linarith [Real.sin_sq_add_cos_sq (st d)]
  obtain ⟨k, hk⟩ := (Real.cos_eq_one_iff _).mp h
  exact ⟨k, (st_osnove.1 _ _).mp (by rw [show st (d + k * 360) = st d + k * (2 * π) by unfold st; ring]; linarith)⟩
/-- Povzetek: prva družina x₁ + k·360° (x₁ = arcsin a, −1 ≤ a ≤ 1) so natanko rešitve sin x = a s cos x ≥ 0 (desna točka
krožnice).
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-sin-prva
besedilo: »$$x = x_1 + k \cdot 360^\circ$$« -/
theorem povzetek_sin_prva (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    (∃ k : ℤ, x = asd a + k * 360) ↔ Real.sin (st x) = a ∧ 0 ≤ Real.cos (st x) := by
  have hs : Real.sin (st (asd a)) = a := by rw [st_osnove.2.1, Real.sin_arcsin h1 h2]
  have hc : 0 ≤ Real.cos (st (asd a)) := by rw [st_osnove.2.1]; exact Real.cos_arcsin_nonneg a
  constructor
  · rintro ⟨k, rfl⟩
    have e : st (asd a + k * 360) = st (asd a) + k * (2 * π) := by unfold st; ring
    rw [e, Real.sin_add_int_mul_two_pi, Real.cos_add_int_mul_two_pi]; exact ⟨hs, hc⟩
  · rintro ⟨h, h'⟩
    refine isti_kot _ _ (by rw [h, hs]) ?_
    have e1 := Real.sin_sq_add_cos_sq (st x); have e2 := Real.sin_sq_add_cos_sq (st (asd a))
    rw [h] at e1; rw [hs] at e2
    exact (sq_eq_sq₀ h' hc).mp (by linarith)
/-- Predpostavki trditve `povzetek_sin_prva` se dasta izpolniti. -/
example := povzetek_sin_prva 0.5 30 (by norm_num) (by norm_num)
/-- Povzetek: druga družina 180° − x₁ + k·360° so natanko rešitve sin x = a s cos x ≤ 0 (leva točka krožnice).
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-sin-druga
besedilo: »$$x = 180^\circ - x_1 + k \cdot 360^\circ$$« -/
theorem povzetek_sin_druga (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    (∃ k : ℤ, x = 180 - asd a + k * 360) ↔ Real.sin (st x) = a ∧ Real.cos (st x) ≤ 0 := by
  have h := povzetek_sin_prva a (180 - x) h1 h2
  rw [show st (180 - x) = π - st x by unfold st; ring, Real.sin_pi_sub, Real.cos_pi_sub, neg_nonneg] at h
  rw [← h]
  exact ⟨fun ⟨k, hk⟩ => ⟨-k, by rw [hk]; push_cast; ring⟩, fun ⟨k, hk⟩ => ⟨-k, by push_cast; linarith⟩⟩
/-- Predpostavki trditve `povzetek_sin_druga` se dasta izpolniti. -/
example := povzetek_sin_druga 0.5 150 (by norm_num) (by norm_num)
/-- Povzetek: cos x = a (−1 ≤ a ≤ 1) natanko pri x = ±x₁ + k·360°, x₁ = arccos a.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-cos
besedilo: »$$x = \pm x_1 + k \cdot 360^\circ$$« -/
theorem povzetek_cos (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    (∃ k : ℤ, x = acd a + k * 360 ∨ x = -acd a + k * 360) ↔ Real.cos (st x) = a := (cos_stopinje a x h1 h2).symm
/-- Predpostavki trditve `povzetek_cos` se dasta izpolniti. -/
example := povzetek_cos 0.5 60 (by norm_num) (by norm_num)
/-- Povzetek: tan x = a (cos x ≠ 0) natanko pri x = x₁ + k·180°, x₁ = arctan a.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-tan
besedilo: »$$x = x_1 + k \cdot 180^\circ$$« -/
theorem povzetek_tan (a x : ℝ) : (∃ k : ℤ, x = atd a + k * 180) ↔ Real.tan (st x) = a ∧ Real.cos (st x) ≠ 0 :=
  (tan_stopinje a x).symm
/-- Povzetek: pri |a| > 1 sta množici rešitev enačb sin x = a in cos x = a prazni.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-brez
besedilo: »Za $|a| > 1$ enačbi s sinusom in kosinusom nimata rešitev.« -/
theorem povzetek_brez (a : ℝ) (ha : 1 < |a|) : {x | Real.sin x = a} = ∅ ∧ {x | Real.cos x = a} = ∅ :=
  ⟨Set.eq_empty_of_forall_notMem fun x => (brez_resitev a x ha).1, Set.eq_empty_of_forall_notMem fun x => (brez_resitev a x ha).2⟩
/-- Predpostavka trditve `povzetek_brez` se da izpolniti. -/
example := povzetek_brez (-2) (by norm_num)
/-- Povzetek: arcsin in arctan sta lihi funkciji.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-lihost
besedilo: »Velja $\arcsin(-a) = -\arcsin a$ in $\arctan(-a) = -\arctan a$.« -/
theorem povzetek_lihost (a : ℝ) : Real.arcsin (-a) = -Real.arcsin a ∧ Real.arctan (-a) = -Real.arctan a :=
  ⟨Real.arcsin_neg a, Real.arctan_neg a⟩
/-- Povzetek: arccos(−a) = 180° − arccos a.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-arccos
besedilo: »Velja $\arccos(-a) = 180^\circ - \arccos a$.« -/
theorem povzetek_arccos (a : ℝ) : acd (-a) = 180 - acd a := (meje_st a).2.2.1
/-- Povzetek: sin(bx) = a (b ≠ 0, −1 ≤ a ≤ 1) najprej rešimo za bx, nato delimo z b; deli se tudi korak 360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#povzetek-bx
besedilo: »Pri $\sin(bx) = a$ najprej reši za $bx$, nato deli z $b$.« -/
theorem povzetek_bx (a b x : ℝ) (hb : b ≠ 0) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    (Real.sin (st (b * x)) = a ↔ ∃ k : ℤ, b * x = asd a + k * 360 ∨ b * x = 180 - asd a + k * 360) ∧
    (Real.sin (st (b * x)) = a ↔ ∃ k : ℤ, x = (asd a + k * 360) / b ∨ x = (180 - asd a + k * 360) / b) := by
  refine ⟨sin_stopinje a _ h1 h2, (sin_stopinje a _ h1 h2).trans (exists_congr fun k => or_congr ?_ ?_)⟩ <;>
    rw [eq_div_iff hb, mul_comm]
/-- Predpostavke trditve `povzetek_bx` se dajo izpolniti. -/
example := povzetek_bx 0.5 2 15 two_ne_zero (by norm_num) (by norm_num)
/-- Ponovitev: vse rešitve sin x = a (−1 ≤ a ≤ 1) so x₁ + k·360° in 180° − x₁ + k·360°; prva družina sama so rešitve.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-sin
besedilo: »$\sin x = a$: $x = x_1 + k \cdot 360^\circ$ (na pamet)« -/
theorem ponovitev_sin (a : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) : (∀ k : ℤ, Real.sin (st (asd a + k * 360)) = a) ∧
    {x | Real.sin (st x) = a} = {x | ∃ k : ℤ, x = asd a + k * 360} ∪ {x | ∃ k : ℤ, x = 180 - asd a + k * 360} :=
  ⟨fun k => (sin_stopinje a _ h1 h2).mpr ⟨k, Or.inl rfl⟩,
    Set.ext fun x => (sin_stopinje a x h1 h2).trans exists_or⟩
/-- Predpostavki trditve `ponovitev_sin` se dasta izpolniti. -/
example := ponovitev_sin 0.5 (by norm_num) (by norm_num)
/-- Ponovitev: rešitev sin x = a, ki ni v prvi družini, je v drugi: x = 180° − x₁ + k·360°; vsi členi druge družine so
rešitve.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-sin-druga
besedilo: »ali $x = 180^\circ - x_1 + k \cdot 360^\circ$ (na pamet)« -/
theorem ponovitev_sin_druga (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) : (∀ k : ℤ, Real.sin (st (180 - asd a + k * 360)) = a) ∧
    (Real.sin (st x) = a ↔ (∃ k : ℤ, x = asd a + k * 360) ∨ ∃ k : ℤ, x = 180 - asd a + k * 360) :=
  ⟨fun k => (sin_stopinje a _ h1 h2).mpr ⟨k, Or.inr rfl⟩, (sin_stopinje a x h1 h2).trans exists_or⟩
/-- Predpostavki trditve `ponovitev_sin_druga` se dasta izpolniti. -/
example := ponovitev_sin_druga 0.5 30 (by norm_num) (by norm_num)
/-- Ponovitev: cos x = a (−1 ≤ a ≤ 1) natanko pri x = ±x₁ + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-cos
besedilo: »$\cos x = a$: $x = \pm x_1 + k \cdot 360^\circ$ (na pamet)« -/
theorem ponovitev_cos (a x : ℝ) (h1 : -1 ≤ a) (h2 : a ≤ 1) :
    Real.cos (st x) = a ↔ ∃ k : ℤ, x = acd a + k * 360 ∨ x = -acd a + k * 360 := cos_stopinje a x h1 h2
/-- Predpostavki trditve `ponovitev_cos` se dasta izpolniti. -/
example := ponovitev_cos 0.5 60 (by norm_num) (by norm_num)
/-- Ponovitev: tan x = a (cos x ≠ 0) natanko pri x = x₁ + k·180°.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-tan
besedilo: »$\tan x = a$: $x = x_1 + k \cdot 180^\circ$ (na pamet)« -/
theorem ponovitev_tan (a x : ℝ) : (Real.tan (st x) = a ∧ Real.cos (st x) ≠ 0) ↔ ∃ k : ℤ, x = atd a + k * 180 :=
  tan_stopinje a x
/-- Ponovitev: pri |a| > 1 enačbi sin x = a in cos x = a nimata rešitev.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-brez
besedilo: »$|a| > 1$: $\sin x = a$ in $\cos x = a$ nimata rešitev (na pamet)« -/
theorem ponovitev_brez (a : ℝ) (ha : 1 < |a|) : (¬ ∃ x, Real.sin x = a) ∧ ¬ ∃ x, Real.cos x = a :=
  ⟨fun ⟨x, h⟩ => (brez_resitev a x ha).1 h, fun ⟨x, h⟩ => (brez_resitev a x ha).2 h⟩
/-- Predpostavka trditve `ponovitev_brez` se da izpolniti. -/
example := ponovitev_brez 1.2 (by norm_num [abs_of_pos])
/-- Ponovitev: vsota sinusov v produkt za vsaka α, β.
trditev: MAT-SS-3/trigonometrijske-enacbe#ponovitev-vsota
besedilo: »(višja raven) $\sin\alpha + \sin\beta = 2\sin\frac{\alpha + \beta}{2}\cos\frac{\alpha - \beta}{2}$« -/
theorem ponovitev_vsota : ∀ α β, Real.sin α + Real.sin β = 2 * Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) :=
  primer6_obrazec.1
/-- Ponovitev, Postopek 2: sin x = a oziroma cos x = a ima rešitev natanko tedaj, ko je |a| ≤ 1.
trditev: MAT-SS-3/trigonometrijske-enacbe#postopek-obstoj
besedilo: »Preveri, ali je $|a| \le 1$ (pri sinusu in kosinusu).« -/
theorem postopek_obstoj (a : ℝ) : ((∃ x, Real.sin x = a) ↔ |a| ≤ 1) ∧ ((∃ x, Real.cos x = a) ↔ |a| ≤ 1) := by
  refine ⟨⟨?_, fun h => ⟨_, Real.sin_arcsin (abs_le.mp h).1 (abs_le.mp h).2⟩⟩,
    ⟨?_, fun h => ⟨_, Real.cos_arccos (abs_le.mp h).1 (abs_le.mp h).2⟩⟩⟩ <;> rintro ⟨x, rfl⟩
  exacts [Real.abs_sin_le_one x, Real.abs_cos_le_one x]
/-- Ponovitev, Postopek 5: sin(bx) = a (b > 0) na intervalu [0°, 360°): x je rešitev natanko tedaj, ko je bx = y na
[0°, b·360°) rešitev enačbe sin y = a; x = y/b.
trditev: MAT-SS-3/trigonometrijske-enacbe#postopek-bx
besedilo: »Pri $\sin(bx) = a$ reši za $bx$, nato deli z $b$; izberi rešitve na danem intervalu.« -/
theorem postopek_bx (a b : ℝ) (hb : 0 < b) : {x ∈ Set.Ico (0 : ℝ) 360 | Real.sin (st (b * x)) = a} =
    (fun y => y / b) '' {y ∈ Set.Ico (0 : ℝ) (b * 360) | Real.sin (st y) = a} := by
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, h⟩
    exact ⟨b * x, ⟨⟨by positivity, by nlinarith⟩, h⟩, by field_simp⟩
  · rintro ⟨y, ⟨⟨h0, h1⟩, h⟩, rfl⟩
    exact ⟨⟨by positivity, by rw [div_lt_iff₀ hb]; linarith⟩, by rw [mul_div_cancel₀ y hb.ne']; exact h⟩
/-- Predpostavka trditve `postopek_bx` se da izpolniti. -/
example := postopek_bx 0.5 2 two_pos
/-- Pomožna trditev: `arccos(1/3) = 90° − arcsin(1/3)` in `arccos(−1/3) = 180° − arccos(1/3)`, zato
`109,471218° < arccos(−1/3) < 109,471223°`.
pomozno -/
theorem arccos_minus_tretjina :
    109.471218 < Real.arccos (-(1 / 3)) * 180 / π ∧ Real.arccos (-(1 / 3)) * 180 / π < 109.471223 := by
  obtain ⟨a1, a2⟩ := arcsin_tretjina
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ a1 a2
  have h : Real.arccos (-(1 / 3)) * 180 / π = 90 + Real.arcsin (1 / 3) * 180 / π := by
    rw [Real.arccos_neg, Real.arccos_eq_pi_div_two_sub_arcsin]; field_simp; ring
  rw [h]; constructor <;> linarith
/-- Korak za korakom: `sin x = 0,8`, `x₁ = arcsin 0,8 ≈ 53,13°`, druga točka `180° − 53,13° = 126,87°`; na
`[0°, 720°)` so rešitve natanko `x₁`, `180° − x₁`, `x₁ + 360°`, `540° − x₁` (≈ 53,13°, 126,87°, 413,13°,
486,87°).
trditev: MAT-SS-3/trigonometrijske-enacbe#sin-08
besedilo: »na $[0^\circ, 720^\circ)$ so to $53{,}13^\circ$; $126{,}87^\circ$; $413{,}13^\circ$ in $486{,}87^\circ$.« -/
theorem sin_08 :
    |Real.arcsin 0.8 * 180 / π - 53.13| < 0.005 ∧ |(π - Real.arcsin 0.8) * 180 / π - 126.87| < 0.005 ∧
    |(Real.arcsin 0.8 + 2 * π) * 180 / π - 413.13| < 0.005 ∧
    |(3 * π - Real.arcsin 0.8) * 180 / π - 486.87| < 0.005 ∧ (180:ℝ) - 53.13 = 126.87 ∧
    ∀ x : ℝ, 0 ≤ x → x < 4 * π → (Real.sin x = 0.8 ↔ x = Real.arcsin 0.8 ∨ x = π - Real.arcsin 0.8 ∨
      x = Real.arcsin 0.8 + 2 * π ∨ x = 3 * π - Real.arcsin 0.8) := by
  obtain ⟨l1, u1⟩ := sin_meja 53.13 0.7999985 0.7999993 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := sin_meja 53.135 0.8000509 0.8000517 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  have hb := arcsin_med 0.8 (53.13 * π / 180) (53.135 * π / 180) (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos]) (by linarith) (by linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  have hpi := Real.pi_pos
  have e2 : (π - Real.arcsin 0.8) * 180 / π = 180 - Real.arcsin 0.8 * 180 / π := by
    field_simp
  have e3 : (Real.arcsin 0.8 + 2 * π) * 180 / π = Real.arcsin 0.8 * 180 / π + 360 := by
    field_simp; ring
  have e4 : (3 * π - Real.arcsin 0.8) * 180 / π = 540 - Real.arcsin 0.8 * 180 / π := by
    field_simp; ring
  obtain ⟨b1, b2⟩ := hb
  refine ⟨?_, ?_, ?_, ?_, by norm_num, fun x h0 h1 => ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [e2, abs_lt]; constructor <;> linarith
  · rw [e3, abs_lt]; constructor <;> linarith
  · rw [e4, abs_lt]; constructor <;> linarith
  · rw [sin_splosna _ _ (by norm_num) (by norm_num)]
    constructor
    · rintro ⟨k, hk | hk⟩
      · have hk1 : (k:ℝ) < 2 := by nlinarith
        have hk2 : (-1:ℝ) < k := by nlinarith
        have e1 : -1 < k := by exact_mod_cast hk2
        have e2 : k < 2 := by exact_mod_cast hk1
        interval_cases k
        · left; rw [hk]; push_cast; ring
        · right; right; left; rw [hk]; push_cast; ring
      · have hk1 : (k:ℝ) < 2 := by nlinarith
        have hk2 : (-1:ℝ) < k := by nlinarith
        have e1 : -1 < k := by exact_mod_cast hk2
        have e2 : k < 2 := by exact_mod_cast hk1
        interval_cases k
        · right; left; rw [hk]; push_cast; ring
        · right; right; right; rw [hk]; push_cast; ring
    · rintro (h | h | h | h)
      · exact ⟨0, Or.inl (by rw [h]; push_cast; ring)⟩
      · exact ⟨0, Or.inr (by rw [h]; push_cast; ring)⟩
      · exact ⟨1, Or.inl (by rw [h]; push_cast; ring)⟩
      · exact ⟨1, Or.inr (by rw [h]; push_cast; ring)⟩
/-- Korak za korakom, korak 3: x₁ = arcsin 0,8 ≈ 53,13° je rešitev enačbe sin x = 0,8.
trditev: MAT-SS-3/trigonometrijske-enacbe#korak-osnovna
besedilo: »$x_1 = \arcsin 0{,}8 \approx 53{,}13^\circ$.« -/
theorem korak_osnovna : |asd 0.8 - 53.13| < 0.005 ∧ Real.sin (st (asd 0.8)) = 0.8 :=
  ⟨sin_08.1, by rw [st_osnove.2.1, Real.sin_arcsin (by norm_num) (by norm_num)]⟩
/-- Korak za korakom, korak 4: druga točka krožnice z enakim sinusom je pri 180° − x₁ ≈ 180° − 53,13° = 126,87°.
trditev: MAT-SS-3/trigonometrijske-enacbe#korak-druga
besedilo: »$180^\circ - 53{,}13^\circ = 126{,}87^\circ$.« -/
theorem korak_druga : (180 : ℝ) - 53.13 = 126.87 ∧ |180 - asd 0.8 - 126.87| < 0.005 ∧
    Real.sin (st (180 - asd 0.8)) = 0.8 := by
  have h := abs_lt.mp korak_osnovna.1
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [h.1, h.2],
    (sin_stopinje 0.8 _ (by norm_num) (by norm_num)).mpr ⟨0, Or.inr (by norm_num)⟩⟩
/-- Korak za korakom, korak 5: vse rešitve so x₁ + k·360° in 180° − x₁ + k·360° z x₁ ≈ 53,13° in 180° − x₁ ≈ 126,87°.
trditev: MAT-SS-3/trigonometrijske-enacbe#korak-perioda
besedilo: »$x = 53{,}13^\circ + k \cdot 360^\circ$ ali $x = 126{,}87^\circ + k \cdot 360^\circ$.« -/
theorem korak_perioda : ∃ u v : ℝ, |u - 53.13| < 0.005 ∧ |v - 126.87| < 0.005 ∧
    ∀ x, Real.sin (st x) = 0.8 ↔ ∃ k : ℤ, x = u + k * 360 ∨ x = v + k * 360 :=
  ⟨asd 0.8, 180 - asd 0.8, korak_osnovna.1, korak_druga.2.1, fun x => sin_stopinje 0.8 x (by norm_num) (by norm_num)⟩
/-- Preveri se 2: najmanjša pozitivna rešitev `cos x = 0,1` je `arccos 0,1 ≈ 84,26°` (približno 84°, ne 6° ali
96°).
trditev: MAT-SS-3/trigonometrijske-enacbe#arccos-01
besedilo: »Kosinus je pri $90^\circ$ enak $0$, malo pred tem pa malo pozitiven. Natančno $\arccos 0{,}1 \approx 84{,}26^\circ$.« -/
theorem arccos_01 : |Real.arccos 0.1 * 180 / π - 84.26| < 0.005 ∧ 0 < Real.arccos 0.1 ∧
    (∀ x : ℝ, 0 < x → Real.cos x = 0.1 → Real.arccos 0.1 ≤ x) ∧
    Real.cos (96 * π / 180) < 0 := by
  obtain ⟨l1, u1⟩ := sin_meja 5.74 0.1000143 0.1000145 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, u2⟩ := sin_meja 5.735 0.0999275 0.0999277 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num)
  have hb := arccos_med 0.1 (84.26 * π / 180) (84.265 * π / 180) (by positivity)
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos])
    (by rw [cos_v_sin]; norm_num at u2 ⊢; linarith) (by rw [cos_v_sin]; norm_num at l1 ⊢; linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  have hpi := Real.pi_pos
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by nlinarith [hb.1], fun x hx h => ?_, ?_⟩
  · obtain ⟨k, hk | hk⟩ := (cos_splosna 0.1 x (by norm_num) (by norm_num)).mp h
    · have : (-1:ℝ) < k := by nlinarith [Real.arccos_le_pi 0.1]
      have hk0 : 0 ≤ k := by
        have : -1 < k := by exact_mod_cast this
        omega
      have : (0:ℝ) ≤ k := by exact_mod_cast hk0
      nlinarith
    · have : (0:ℝ) < k := by nlinarith [Real.arccos_le_pi 0.1]
      have hk1 : 1 ≤ k := by
        have : 0 < k := by exact_mod_cast this
        omega
      have : (1:ℝ) ≤ k := by exact_mod_cast hk1
      nlinarith [Real.arccos_le_pi 0.1, hb.2]
  · apply Real.cos_neg_of_pi_div_two_lt_of_lt <;> nlinarith
/-- Pomožna trditev: `arccos(1/2) = 60° = π/3`.
pomozno -/
theorem znane_vrednosti_arccos_pol : Real.arccos (1 / 2) = π / 3 := by
  have hpi := Real.pi_pos
  rw [← Real.cos_pi_div_three]; exact Real.arccos_cos (by linarith) (by linarith)
/-- Pomožna trditev: `arccos(−1/2) = 120° = 2π/3`.
pomozno -/
theorem znane_vrednosti_arccos_minus_pol : Real.arccos (-(1 / 2)) = 2 * π / 3 := by
  rw [Real.arccos_neg, znane_vrednosti_arccos_pol]; ring

/-! ## Polovični koti (Razlaga 6, Ustno vprašanje 3) -/

/-- Razlaga 6, Naloga 3 c), Ustno vprašanje 3 (in `<<RACUN`): `1 + cos x = 2 cos²(x/2)`.
trditev: MAT-SS-3/trigonometrijske-enacbe#polovicni
besedilo: »$1 + \cos x = 2\cos^2\frac{x}{2}$« -/
theorem polovicni (x : ℝ) : 1 + Real.cos x = 2 * Real.cos (x / 2) ^ 2 := by
  have := Real.cos_sq (x / 2)
  rw [show 2 * (x / 2) = x by ring] at this
  linarith
/-- Pomožna trditev: `cos y = 0` natanko pri `y = 90° + k·180°`.
pomozno -/
theorem cos_nic_splosna (y : ℝ) : Real.cos y = 0 ↔ ∃ k : ℤ, y = π / 2 + k * π := by
  rw [Real.cos_eq_zero_iff]
  constructor <;> rintro ⟨k, hk⟩ <;> exact ⟨k, by rw [hk]; ring⟩
/-- Razlaga 6 (in `<<RACUN`): `1 + cos x = cos(x/2)` je `cos(x/2)(2cos(x/2) − 1) = 0`, rešitve so
`x = 180° + k·360°` in `x = ±120° + k·720°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#razlaga6
besedilo: »Iz $\cos\frac{x}{2} = 0$ sledi $\frac{x}{2} = 90^\circ + k \cdot 180^\circ$, torej $x = 180^\circ + k \cdot 360^\circ$. Iz $\cos\frac{x}{2} = \frac{1}{2}$ sledi $\frac{x}{2} = \pm 60^\circ + k \cdot 360^\circ$, torej $x = \pm 120^\circ + k \cdot 720^\circ$.« -/
theorem razlaga6 (x : ℝ) :
    (1 + Real.cos x = Real.cos (x / 2) ↔ Real.cos (x / 2) * (2 * Real.cos (x / 2) - 1) = 0) ∧
    (1 + Real.cos x = Real.cos (x / 2) ↔
      ∃ k : ℤ, x = π + k * (2 * π) ∨ x = 2 * π / 3 + k * (4 * π) ∨ x = -(2 * π / 3) + k * (4 * π)) := by
  have e : 1 + Real.cos x = Real.cos (x / 2) ↔ Real.cos (x / 2) * (2 * Real.cos (x / 2) - 1) = 0 := by
    rw [polovicni]; constructor <;> intro h <;> nlinarith
  refine ⟨e, ?_⟩
  rw [e, mul_eq_zero, cos_nic_splosna,
    show 2 * Real.cos (x / 2) - 1 = 0 ↔ Real.cos (x / 2) = 1 / 2 by constructor <;> intro h <;> linarith,
    cos_splosna _ _ (by norm_num) (by norm_num), znane_vrednosti_arccos_pol]
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk | hk⟩)
    · exact ⟨k, Or.inl (by linarith)⟩
    · exact ⟨k, Or.inr (Or.inl (by linarith))⟩
    · exact ⟨k, Or.inr (Or.inr (by linarith))⟩
  · rintro ⟨k, hk | hk | hk⟩
    · exact Or.inl ⟨k, by rw [hk]; ring⟩
    · exact Or.inr ⟨k, Or.inl (by rw [hk]; ring)⟩
    · exact Or.inr ⟨k, Or.inr (by rw [hk]; ring)⟩
/-- Primer 6 (in `<<RACUN`): splošna rešitev `sin 3x + sin x = cos x` je `x = π/2 + kπ`, `x = π/12 + kπ` ali
`x = 5π/12 + kπ` (iz `2x = 30° + k·360°` ali `150° + k·360°`).
trditev: MAT-SS-3/trigonometrijske-enacbe#primer6-splosna
besedilo: »torej $x = 15^\circ + k \cdot 180^\circ$ ali $x = 75^\circ + k \cdot 180^\circ$« -/
theorem primer6_splosna (x : ℝ) :
    Real.sin (3 * x) + Real.sin x = Real.cos x ↔
      ∃ k : ℤ, x = π / 2 + k * π ∨ x = π / 12 + k * π ∨ x = 5 * π / 12 + k * π := by
  rw [(vsota_v_produkt 0 0 x).2]
  have e : 2 * Real.sin (2 * x) * Real.cos x = Real.cos x ↔ Real.cos x * (2 * Real.sin (2 * x) - 1) = 0 := by
    constructor <;> intro h <;> linarith
  rw [e, mul_eq_zero, cos_nic_splosna,
    show 2 * Real.sin (2 * x) - 1 = 0 ↔ Real.sin (2 * x) = 1 / 2 by constructor <;> intro h <;> linarith,
    sin_pol]
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk | hk⟩)
    · exact ⟨k, Or.inl hk⟩
    · exact ⟨k, Or.inr (Or.inl (by linarith))⟩
    · exact ⟨k, Or.inr (Or.inr (by linarith))⟩
  · rintro ⟨k, hk | hk | hk⟩
    · exact Or.inl ⟨k, hk⟩
    · exact Or.inr ⟨k, Or.inl (by rw [hk]; ring)⟩
    · exact Or.inr ⟨k, Or.inr (by rw [hk]; ring)⟩

/-! ## Za maturo -/

/-- Naloga 1 (in `<<RACUN`): `2 cos(x − π/6) = 1` je `x − π/6 = ±π/3 + 2kπ`, torej `x = π/2 + 2kπ` ali
`x = −π/6 + 2kπ`; na `[0, 2π)` natanko `x = π/2` in `x = 11π/6`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura1
besedilo: »Odgovor: rešitvi sta $x = \dfrac{\pi}{2}$ in $x = \dfrac{11\pi}{6}$.« -/
theorem matura1 :
    (∀ x : ℝ, 2 * Real.cos (x - π / 6) = 1 ↔
      ∃ k : ℤ, x = π / 2 + k * (2 * π) ∨ x = -(π / 6) + k * (2 * π)) ∧
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (2 * Real.cos (x - π / 6) = 1 ↔ x = π / 2 ∨ x = 11 * π / 6)) := by
  have hg : ∀ x : ℝ, 2 * Real.cos (x - π / 6) = 1 ↔
      ∃ k : ℤ, x = π / 2 + k * (2 * π) ∨ x = -(π / 6) + k * (2 * π) := by
    intro x
    rw [show 2 * Real.cos (x - π / 6) = 1 ↔ Real.cos (x - π / 6) = 1 / 2 by
      constructor <;> intro h <;> linarith, cos_splosna _ _ (by norm_num) (by norm_num),
      znane_vrednosti_arccos_pol]
    constructor
    · rintro ⟨k, hk | hk⟩
      · exact ⟨k, Or.inl (by linarith)⟩
      · exact ⟨k, Or.inr (by linarith)⟩
    · rintro ⟨k, hk | hk⟩
      · exact ⟨k, Or.inl (by rw [hk]; ring)⟩
      · exact ⟨k, Or.inr (by rw [hk]; ring)⟩
  refine ⟨hg, fun x h0 h1 => ?_⟩
  rw [hg]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (1 / 2) 2 0 2 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      left; rw [hk, this]; simp
    · obtain ⟨a, b⟩ := druzina_pi (-(1 / 6)) 2 0 2 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
      right; rw [hk, this]; push_cast; ring
  · rintro (rfl | rfl)
    · exact ⟨0, Or.inl (by simp)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
/-- Naloga 1, korak 1: 2 cos(x − π/6) = 1 ⇔ cos(x − π/6) = 1/2 = cos(π/3) ⇔ x − π/6 = ±π/3 + 2kπ.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura1-osamimo
besedilo: »Osamimo kosinus: $\cos\left(x - \frac{\pi}{6}\right) = \frac{1}{2}$. Ker je $\cos\frac{\pi}{3} = \frac{1}{2}$, velja $x - \frac{\pi}{6} = \pm\frac{\pi}{3} + 2k\pi$, $k \in \mathbb{Z}$.« -/
theorem matura1_osamimo (x : ℝ) : (2 * Real.cos (x - π / 6) = 1 ↔ Real.cos (x - π / 6) = 1 / 2) ∧
    Real.cos (π / 3) = 1 / 2 ∧ (Real.cos (x - π / 6) = 1 / 2 ↔
      ∃ k : ℤ, x - π / 6 = π / 3 + 2 * k * π ∨ x - π / 6 = -(π / 3) + 2 * k * π) := by
  refine ⟨by constructor <;> intro h <;> linarith, Real.cos_pi_div_three, ?_⟩
  rw [cos_splosna _ _ (by norm_num) (by norm_num), znane_vrednosti_arccos_pol]
  exact exists_congr fun k => by rw [show (k : ℝ) * (2 * π) = 2 * k * π by ring]
/-- Naloga 1, korak 2: x − π/6 = π/3 + 2kπ ⇔ x = π/2 + 2kπ; x − π/6 = −π/3 + 2kπ ⇔ x = −π/6 + 2kπ.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura1-pristejemo
besedilo: »Prištejemo $\frac{\pi}{6}$: $x = \frac{\pi}{6} + \frac{\pi}{3} + 2k\pi = \frac{\pi}{2} + 2k\pi$ ali $x = \frac{\pi}{6} - \frac{\pi}{3} + 2k\pi = -\frac{\pi}{6} + 2k\pi$.« -/
theorem matura1_pristejemo (x : ℝ) (k : ℤ) : (x - π / 6 = π / 3 + 2 * k * π ↔ x = π / 6 + π / 3 + 2 * k * π) ∧
    π / 6 + π / 3 + 2 * k * π = π / 2 + 2 * k * π ∧ (x - π / 6 = -(π / 3) + 2 * k * π ↔ x = π / 6 - π / 3 + 2 * k * π) ∧
    π / 6 - π / 3 + 2 * k * π = -(π / 6) + 2 * k * π := by
  refine ⟨?_, by ring, ?_, by ring⟩ <;> constructor <;> intro h <;> linarith
/-- Naloga 1, korak 3: π/2 + 2kπ je na [0, 2π) samo pri k = 0, −π/6 + 2kπ samo pri k = 1 (−π/6 + 2π = 11π/6); rešitvi sta
π/2 in 11π/6.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura1-interval
besedilo: »Na intervalu $[0, 2\pi)$: iz prve družine $k = 0$ da $\frac{\pi}{2}$, iz druge $k = 1$ da $-\frac{\pi}{6} + 2\pi = \frac{11\pi}{6}$.« -/
theorem matura1_interval : (∀ k : ℤ, π / 2 + 2 * k * π ∈ Set.Ico 0 (2 * π) ↔ k = 0) ∧
    (∀ k : ℤ, -(π / 6) + 2 * k * π ∈ Set.Ico 0 (2 * π) ↔ k = 1) ∧ -(π / 6) + 2 * π = 11 * π / 6 ∧
    {x ∈ Set.Ico 0 (2 * π) | 2 * Real.cos (x - π / 6) = 1} = {π / 2, 11 * π / 6} := by
  have hp := Real.pi_pos
  refine ⟨fun k => ⟨fun h => ?_, ?_⟩, fun k => ⟨fun h => ?_, ?_⟩, by ring, ?_⟩
  · obtain ⟨a, b⟩ := druzina_pi (1 / 2) 2 0 2 _ k (by ring) (by linarith [h.1]) h.2
    exact int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
  · rintro rfl; constructor <;> push_cast <;> linarith
  · obtain ⟨a, b⟩ := druzina_pi (-(1 / 6)) 2 0 2 _ k (by ring) (by linarith [h.1]) h.2
    exact int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
  · rintro rfl; constructor <;> push_cast <;> linarith
  · ext x
    refine ⟨fun h => (matura1.2 x h.1.1 h.1.2).mp h.2, fun h => ?_⟩
    have hx : x ∈ Set.Ico 0 (2 * π) := by rcases h with rfl | rfl <;> constructor <;> linarith
    exact ⟨hx, (matura1.2 x hx.1 hx.2).mpr h⟩
/-- Naloga 2 a): `h = 20 − 18 cos 135° = 20 + 9√2 ≈ 32,7279 m ≈ 32,73 m`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2a
besedilo: »$h = 20 - 18\cos 135^\circ = 20 + 9\sqrt{2} \approx 32{,}7279\,\mathrm{m} \approx 32{,}73\,\mathrm{m}$« -/
theorem matura2a :
    20 - 18 * Real.cos (135 * π / 180) = 20 + 9 * Real.sqrt 2 ∧
    |20 + 9 * Real.sqrt 2 - 32.7279| < 0.00005 ∧ |20 + 9 * Real.sqrt 2 - 32.73| < 0.005 := by
  have hc : Real.cos (135 * π / 180) = -(Real.sqrt 2 / 2) := by
    rw [show 135 * π / 180 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]
  obtain ⟨l, u⟩ := sqrt_med 2 1.41421356 1.41421357 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [hc]; ring, ?_, ?_⟩ <;> (rw [abs_lt]; constructor <;> linarith)
/-- Naloga 2 b) (in `<<RACUN`): `20 − 18 cos x = 26` je `cos x = −1/3`, splošno `x = ±arccos(−1/3) + 2kπ`;
v prvem obratu natanko `x₁ = arccos(−1/3) ≈ 109,4712° ≈ 109,47°` in `360° − x₁ ≈ 250,5288° ≈ 250,53°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2b
besedilo: »b) V prvem obratu: $x \approx 109{,}47^\circ$ in $x \approx -109{,}4712^\circ + 360^\circ = 250{,}5288^\circ \approx 250{,}53^\circ$.« -/
theorem matura2b :
    (∀ x : ℝ, 20 - 18 * Real.cos x = 26 ↔ Real.cos x = -(1 / 3)) ∧
    (∀ x : ℝ, 20 - 18 * Real.cos x = 26 ↔
      ∃ k : ℤ, x = Real.arccos (-(1 / 3)) + k * (2 * π) ∨ x = -Real.arccos (-(1 / 3)) + k * (2 * π)) ∧
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (20 - 18 * Real.cos x = 26 ↔
      x = Real.arccos (-(1 / 3)) ∨ x = 2 * π - Real.arccos (-(1 / 3)))) ∧
    |Real.arccos (-(1 / 3)) * 180 / π - 109.4712| < 0.00005 ∧
    |Real.arccos (-(1 / 3)) * 180 / π - 109.47| < 0.005 ∧
    |(2 * π - Real.arccos (-(1 / 3))) * 180 / π - 250.5288| < 0.00005 ∧
    |(2 * π - Real.arccos (-(1 / 3))) * 180 / π - 250.53| < 0.005 := by
  have e : ∀ x : ℝ, 20 - 18 * Real.cos x = 26 ↔ Real.cos x = -(1 / 3) := fun x => by
    constructor <;> intro h <;> linarith
  obtain ⟨d1, d2⟩ := arccos_minus_tretjina
  have hpi := Real.pi_pos
  have hA1 : π / 2 < Real.arccos (-(1 / 3)) := by
    by_contra hc; push Not at hc
    have : 0 ≤ Real.cos (Real.arccos (-(1 / 3))) :=
      Real.cos_nonneg_of_mem_Icc ⟨by linarith [Real.arccos_nonneg (-(1 / 3))], hc⟩
    rw [Real.cos_arccos (by norm_num) (by norm_num)] at this; norm_num at this
  have hA2 := Real.arccos_le_pi (-(1 / 3))
  have e2 : (2 * π - Real.arccos (-(1 / 3))) * 180 / π = 360 - Real.arccos (-(1 / 3)) * 180 / π := by
    field_simp; ring
  refine ⟨e, fun x => by rw [e, cos_splosna _ _ (by norm_num) (by norm_num)], fun x h0 h1 => ?_, ?_, ?_, ?_, ?_⟩
  · rw [e, cos_splosna _ _ (by norm_num) (by norm_num)]
    constructor
    · rintro ⟨k, hk | hk⟩
      · left
        have hk1 : (k:ℝ) < 1 := by nlinarith
        have hk2 : (-1:ℝ) < k := by nlinarith
        have : k = 0 := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
        rw [hk, this]; simp
      · right
        have hk1 : (k:ℝ) < 2 := by nlinarith
        have hk2 : (0:ℝ) < k := by nlinarith
        have : k = 1 := int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
        rw [hk, this]; push_cast; ring
    · rintro (h | h)
      · exact ⟨0, Or.inl (by rw [h]; simp)⟩
      · exact ⟨1, Or.inr (by rw [h]; push_cast; ring)⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [e2, abs_lt]; constructor <;> linarith
  · rw [e2, abs_lt]; constructor <;> linarith
/-- Naloga 2, korak 2: 20 − 18 cos x = 26 ⇔ −18 cos x = 6 ⇔ cos x = −1/3.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2-enacba
besedilo: »Iz $20 - 18\cos x = 26$ sledi $-18\cos x = 6$, torej $\cos x = -\frac{1}{3}$.« -/
theorem matura2_enacba (x : ℝ) : (20 - 18 * Real.cos x = 26 ↔ -18 * Real.cos x = 6) ∧
    (-18 * Real.cos x = 6 ↔ Real.cos x = -(1 / 3)) := by constructor <;> constructor <;> intro h <;> linarith
/-- Naloga 2, korak 3: x₁ = arccos(−1/3) ≈ 109,4712°; višina je 26 m natanko pri x = ±x₁ + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2-osnovna
besedilo: »Osnovna rešitev: $x_1 = \arccos\left(-\frac{1}{3}\right) \approx 109{,}4712^\circ$. Splošna rešitev: $x = \pm 109{,}4712^\circ + k \cdot 360^\circ$.« -/
theorem matura2_osnovna : |acd (-(1 / 3)) - 109.4712| < 0.00005 ∧ ∀ x, 20 - 18 * Real.cos (st x) = 26 ↔
    ∃ k : ℤ, x = acd (-(1 / 3)) + k * 360 ∨ x = -acd (-(1 / 3)) + k * 360 :=
  ⟨matura2b.2.2.2.1, fun x => (matura2b.1 _).trans (cos_stopinje _ x (by norm_num) (by norm_num))⟩
/-- Naloga 2 c): v prvem obratu je sedež više od 26 m (`cos x < −1/3`) natanko med `x₁ = arccos(−1/3)` in
`360° − x₁`; lok `360° − 2x₁ ≈ 141,0576°`, obrat 720 s (2 s na stopinjo), čas `≈ 282,12 s ≈ 282 s`
(4 min 42 s).
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2c
besedilo: »c) En obrat ($360^\circ$) traja $720\,\mathrm{s}$, torej $2\,\mathrm{s}$ za vsako stopinjo: $t = 141{,}0576 \cdot 2\,\mathrm{s} \approx 282{,}12\,\mathrm{s}$.« -/
theorem matura2c :
    (∀ x : ℝ, 0 ≤ x → x < 2 * π → (26 < 20 - 18 * Real.cos x ↔
      Real.arccos (-(1 / 3)) < x ∧ x < 2 * π - Real.arccos (-(1 / 3)))) ∧
    |360 - 2 * (Real.arccos (-(1 / 3)) * 180 / π) - 141.0576| < 0.00005 ∧ (720:ℝ) / 360 = 2 ∧
    |(360 - 2 * (Real.arccos (-(1 / 3)) * 180 / π)) * 2 - 282.12| < 0.005 ∧
    |(360 - 2 * (Real.arccos (-(1 / 3)) * 180 / π)) * 2 - 282| < 0.5 ∧ (4:ℝ) * 60 + 42 = 282 := by
  obtain ⟨d1, d2⟩ := arccos_minus_tretjina
  have hpi := Real.pi_pos
  set A := Real.arccos (-(1 / 3)) with hAdef
  have hA0 := Real.arccos_nonneg (-(1 / 3))
  have hA2 := Real.arccos_le_pi (-(1 / 3))
  have hcA : Real.cos A = -(1 / 3) := Real.cos_arccos (by norm_num) (by norm_num)
  have hA1 : A < π := by
    by_contra hc; push Not at hc
    have : A = π := le_antisymm hA2 hc
    rw [this, Real.cos_pi] at hcA; norm_num at hcA
  refine ⟨fun x h0 h1 => ?_, ?_, by norm_num, ?_, ?_, by norm_num⟩
  · have e : 26 < 20 - 18 * Real.cos x ↔ Real.cos x < -(1 / 3) := by
      constructor <;> intro h <;> linarith
    rw [e, ← hcA]
    by_cases hx : x ≤ π
    · constructor
      · intro h
        refine ⟨?_, by linarith⟩
        by_contra hc; push Not at hc
        have := Real.cos_le_cos_of_nonneg_of_le_pi h0 hA2 hc
        linarith
      · rintro ⟨h2, -⟩
        exact Real.cos_lt_cos_of_nonneg_of_le_pi hA0 hx h2
    · push Not at hx
      have hcx : Real.cos x = Real.cos (2 * π - x) := by
        rw [Real.cos_two_pi_sub]
      rw [hcx]
      constructor
      · intro h
        refine ⟨by linarith, ?_⟩
        by_contra hc; push Not at hc
        have := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) hA2 (show 2 * π - x ≤ A by linarith)
        linarith
      · rintro ⟨-, h2⟩
        exact Real.cos_lt_cos_of_nonneg_of_le_pi hA0 (by linarith) (by linarith)
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Naloga 2, korak 5: sedež je v prvem obratu više od 26 m natanko na (x₁, 360° − x₁), x₁ = arccos(−1/3), kjer je tudi
180°; višina nad 26 pomeni cos x < −1/3; lok je ≈ 250,5288° − 109,4712° = 141,0576°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura2-lok
besedilo: »Sedež je više od $26\,\mathrm{m}$, ko je $\cos x < -\frac{1}{3}$, torej med obema kotoma iz b) (okoli najvišje lege pri $180^\circ$). To je lok $250{,}5288^\circ - 109{,}4712^\circ = 141{,}0576^\circ$.« -/
theorem matura2_lok : (∀ x, 26 < 20 - 18 * Real.cos x ↔ Real.cos x < -(1 / 3)) ∧
    {x ∈ Set.Ico (0 : ℝ) 360 | 26 < 20 - 18 * Real.cos (st x)} = Set.Ioo (acd (-(1 / 3))) (360 - acd (-(1 / 3))) ∧
    180 ∈ Set.Ioo (acd (-(1 / 3))) (360 - acd (-(1 / 3))) ∧ (250.5288 : ℝ) - 109.4712 = 141.0576 ∧
    |360 - acd (-(1 / 3)) - 250.5288| < 0.00005 ∧ |(360 - acd (-(1 / 3))) - acd (-(1 / 3)) - 141.0576| < 0.00005 := by
  have hp := Real.pi_pos
  obtain ⟨h1, h2⟩ : 109.471218 < acd (-(1 / 3)) ∧ acd (-(1 / 3)) < 109.471223 := arccos_minus_tretjina
  have lt : ∀ u v, st u < st v ↔ u < v := fun u v => by
    unfold st; rw [div_lt_div_iff_of_pos_right (by norm_num), mul_lt_mul_iff_left₀ hp]
  have e : ∀ x, (Real.arccos (-(1 / 3)) < st x ∧ st x < 2 * π - Real.arccos (-(1 / 3))) ↔
      x ∈ Set.Ioo (acd (-(1 / 3))) (360 - acd (-(1 / 3))) := fun x => by
    rw [← st_osnove.2.2.1, show 2 * π - st (acd (-(1 / 3))) = st (360 - acd (-(1 / 3))) by unfold st; ring, lt, lt]; rfl
  have i : ∀ x ∈ Set.Ico (0 : ℝ) 360, 0 ≤ st x ∧ st x < 2 * π := fun x hx =>
    ⟨by have := hx.1; unfold st; positivity, by rw [show 2 * π = st 360 by unfold st; ring, lt]; exact hx.2⟩
  refine ⟨fun x => by constructor <;> intro h <;> linarith, ?_, ⟨by linarith, by linarith⟩, by norm_num,
    by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
  ext x; constructor
  · rintro ⟨hx, h⟩; exact (e x).mp ((matura2c.1 _ (i x hx).1 (i x hx).2).mp h)
  · intro h
    have hx : x ∈ Set.Ico (0 : ℝ) 360 := ⟨by linarith [h.1], by linarith [h.2]⟩
    exact ⟨hx, (matura2c.1 _ (i x hx).1 (i x hx).2).mpr ((e x).mpr h)⟩
/-- Naloga 3 a): z adicijskima izrekoma `cos(2x + x) = cos 2x cos x − sin 2x sin x`,
`cos(2x − x) = cos 2x cos x + sin 2x sin x`, vsota `cos 3x + cos x = 2 cos 2x cos x`; enako za `x/2`:
`cos(3x/2) + cos(x/2) = 2 cos x cos(x/2)`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3a
besedilo: »Seštejemo: člena s sinusi se odštejeta, zato $\cos 3x + \cos x = 2\cos 2x\cos x$.« -/
theorem matura3a (x : ℝ) :
    Real.cos (2 * x + x) = Real.cos (2 * x) * Real.cos x - Real.sin (2 * x) * Real.sin x ∧
    Real.cos (2 * x - x) = Real.cos (2 * x) * Real.cos x + Real.sin (2 * x) * Real.sin x ∧
    Real.cos (3 * x) + Real.cos x = 2 * Real.cos (2 * x) * Real.cos x ∧
    Real.cos (3 * x / 2) + Real.cos (x / 2) = 2 * Real.cos x * Real.cos (x / 2) := by
  have key : ∀ y : ℝ, Real.cos (3 * y) + Real.cos y = 2 * Real.cos (2 * y) * Real.cos y := by
    intro y
    have h1 := Real.cos_add (2 * y) y
    have h2 := Real.cos_sub (2 * y) y
    rw [show 2 * y + y = 3 * y by ring] at h1
    rw [show 2 * y - y = y by ring] at h2
    rw [h1]; nth_rewrite 2 [h2]; ring
  refine ⟨Real.cos_add _ _, Real.cos_sub _ _, key x, ?_⟩
  have := key (x / 2)
  rw [show 3 * (x / 2) = 3 * x / 2 by ring, show 2 * (x / 2) = x by ring] at this
  exact this
/-- Naloga 3, korak 1: 3x = 2x + x, x = 2x − x in adicijska izreka za cos(2x + x), cos(2x − x).
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-adicija
besedilo: »Zapišemo $3x = 2x + x$ in $x = 2x - x$. Po adicijskem izreku je $\cos(2x + x) = \cos 2x\cos x - \sin 2x\sin x$ in $\cos(2x - x) = \cos 2x\cos x + \sin 2x\sin x$.« -/
theorem matura3_adicija (x : ℝ) : 3 * x = 2 * x + x ∧ x = 2 * x - x ∧
    Real.cos (2 * x + x) = Real.cos (2 * x) * Real.cos x - Real.sin (2 * x) * Real.sin x ∧
    Real.cos (2 * x - x) = Real.cos (2 * x) * Real.cos x + Real.sin (2 * x) * Real.sin x :=
  ⟨by ring, by ring, (matura3a x).1, (matura3a x).2.1⟩
/-- Naloga 3, korak 3: cos 3x + cos x = cos 2x ⇔ 2 cos 2x cos x = cos 2x ⇔ cos 2x (2 cos x − 1) = 0.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-izpostavi
besedilo: »Po a) je enačba $2\cos 2x\cos x = \cos 2x$. Vse prenesemo na levo in izpostavimo (s $\cos 2x$ ne delimo): $\cos 2x\,(2\cos x - 1) = 0$.« -/
theorem matura3_izpostavi (x : ℝ) :
    (Real.cos (3 * x) + Real.cos x = Real.cos (2 * x) ↔ 2 * Real.cos (2 * x) * Real.cos x = Real.cos (2 * x)) ∧
    (2 * Real.cos (2 * x) * Real.cos x = Real.cos (2 * x) ↔ Real.cos (2 * x) * (2 * Real.cos x - 1) = 0) :=
  ⟨by rw [(matura3a x).2.2.1], by constructor <;> intro h <;> linarith⟩
/-- Naloga 3, korak 4: cos 2x = 0 ⇔ 2x = 90° + k·180° ⇔ x = 45° + k·90°; na [0°, 360°) so to 45°, 135°, 225°, 315°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-cos2x
besedilo: »$\cos 2x = 0$: $2x = 90^\circ + k \cdot 180^\circ$, torej $x = 45^\circ + k \cdot 90^\circ$. Na intervalu: $45^\circ$, $135^\circ$, $225^\circ$, $315^\circ$.« -/
theorem matura3_cos2x : (∀ x, Real.cos (st (2 * x)) = 0 ↔ ∃ k : ℤ, 2 * x = 90 + k * 180) ∧
    (∀ x, Real.cos (st (2 * x)) = 0 ↔ ∃ k : ℤ, x = 45 + k * 90) ∧
    {x ∈ Set.Ico (0 : ℝ) 360 | Real.cos (st (2 * x)) = 0} = {45, 135, 225, 315} := by
  have h : ∀ x, Real.cos (st (2 * x)) = 0 ↔ ∃ k : ℤ, x = 45 + k * 90 := fun x =>
    (cos_deg_nic _).trans (exists_congr fun k => ⟨fun h => by linarith, fun h => by linarith⟩)
  refine ⟨fun x => cos_deg_nic _, h, ?_⟩
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl⟩ := (h x).mp hx
    have e1 : -1 < k := by exact_mod_cast (show (-1 : ℝ) < k by linarith)
    have e2 : k < 4 := by exact_mod_cast (show (k : ℝ) < 4 by linarith)
    interval_cases k
    exacts [Or.inl (by norm_num), Or.inr (Or.inl (by norm_num)), Or.inr (Or.inr (Or.inl (by norm_num))),
      Or.inr (Or.inr (Or.inr (by norm_num)))]
  · rintro (rfl | rfl | rfl | rfl)
    exacts [⟨by norm_num, (h _).mpr ⟨0, by norm_num⟩⟩, ⟨by norm_num, (h _).mpr ⟨1, by norm_num⟩⟩,
      ⟨by norm_num, (h _).mpr ⟨2, by norm_num⟩⟩, ⟨by norm_num, (h _).mpr ⟨3, by norm_num⟩⟩]
/-- Naloga 3, korak 5: cos x = 1/2 ⇔ x = ±60° + k·360°; na [0°, 360°) sta to 60° in 300°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-cosx
besedilo: »$\cos x = \frac{1}{2}$: $x = \pm 60^\circ + k \cdot 360^\circ$. Na intervalu: $60^\circ$ in $300^\circ$.« -/
theorem matura3_cosx : (∀ x, Real.cos (st x) = 1 / 2 ↔ ∃ k : ℤ, x = 60 + k * 360 ∨ x = -60 + k * 360) ∧
    {x ∈ Set.Ico (0 : ℝ) 360 | Real.cos (st x) = 1 / 2} = {60, 300} := by
  have h : ∀ x, Real.cos (st x) = 1 / 2 ↔ ∃ k : ℤ, x = 60 + k * 360 ∨ x = -60 + k * 360 := fun x => by
    rw [← vrednosti_st.2.1, cos_deg]
  refine ⟨h, ?_⟩
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl | rfl⟩ := (h x).mp hx
    · rw [int_med k 0 (by push_cast; linarith) (by push_cast; linarith)]; left; norm_num
    · rw [int_med k 1 (by push_cast; linarith) (by push_cast; linarith)]; right; norm_num
  · rintro (rfl | rfl)
    exacts [⟨by norm_num, (h _).mpr ⟨0, Or.inl (by norm_num)⟩⟩, ⟨by norm_num, (h _).mpr ⟨1, Or.inr (by norm_num)⟩⟩]
/-- Naloga 3, korak 6: 2·(x/2) = x, 3·(x/2) = 3x/2, zato cos(3x/2) + cos(x/2) = 2 cos x cos(x/2).
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-polovicni
besedilo: »Zvezo iz a) zapišemo za kot $\frac{x}{2}$ (takrat je $2 \cdot \frac{x}{2} = x$ in $3 \cdot \frac{x}{2} = \frac{3x}{2}$): leva stran je $\cos\frac{3x}{2} + \cos\frac{x}{2} = 2\cos x\cos\frac{x}{2}$.« -/
theorem matura3_polovicni (x : ℝ) : 2 * (x / 2) = x ∧ 3 * (x / 2) = 3 * x / 2 ∧
    Real.cos (3 * x / 2) + Real.cos (x / 2) = 2 * Real.cos x * Real.cos (x / 2) :=
  ⟨by ring, by ring, (matura3a x).2.2.2⟩
/-- Naloga 3, korak 8: cos(x/2) = 0 ⇔ x/2 = 90° + k·180° ⇔ x = 180° + k·360°; na [0°, 720°) sta to 180° in 540°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-cos-nic
besedilo: »$\cos\frac{x}{2} = 0$: $\frac{x}{2} = 90^\circ + k \cdot 180^\circ$, torej $x = 180^\circ + k \cdot 360^\circ$. Na intervalu: $180^\circ$ in $540^\circ$.« -/
theorem matura3_cos_nic : (∀ x, Real.cos (st (x / 2)) = 0 ↔ ∃ k : ℤ, x / 2 = 90 + k * 180) ∧
    (∀ x, Real.cos (st (x / 2)) = 0 ↔ ∃ k : ℤ, x = 180 + k * 360) ∧
    {x ∈ Set.Ico (0 : ℝ) 720 | Real.cos (st (x / 2)) = 0} = {180, 540} := by
  have h : ∀ x, Real.cos (st (x / 2)) = 0 ↔ ∃ k : ℤ, x = 180 + k * 360 := fun x =>
    (cos_deg_nic _).trans (exists_congr fun k => ⟨fun h => by linarith, fun h => by linarith⟩)
  refine ⟨fun x => cos_deg_nic _, h, ?_⟩
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl⟩ := (h x).mp hx
    rcases celo2 k 0 (by push_cast; linarith) (by push_cast; linarith) with rfl | rfl
    exacts [Or.inl (by norm_num), Or.inr (by norm_num)]
  · rintro (rfl | rfl)
    exacts [⟨by norm_num, (h _).mpr ⟨0, by norm_num⟩⟩, ⟨by norm_num, (h _).mpr ⟨1, by norm_num⟩⟩]
/-- Naloga 3, korak 10: cos(x/2) = 1 ⇔ x/2 = k·360° ⇔ x = k·720°, na [0°, 720°) samo 0°; cos(x/2) = −1/2 ⇔
x/2 = ±120° + k·360° ⇔ x = ±240° + k·720°, na [0°, 720°) 240° in −240° + 720° = 480°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3-cos-ena
besedilo: »$\cos\frac{x}{2} = 1$: $\frac{x}{2} = k \cdot 360^\circ$, torej $x = k \cdot 720^\circ$; na intervalu je to $0^\circ$. $\cos\frac{x}{2} = -\frac{1}{2}$: $\frac{x}{2} = \pm 120^\circ + k \cdot 360^\circ$, torej $x = \pm 240^\circ + k \cdot 720^\circ$; na intervalu sta to $240^\circ$ in $-240^\circ + 720^\circ = 480^\circ$.« -/
theorem matura3_cos_ena : (∀ x, Real.cos (st (x / 2)) = 1 ↔ ∃ k : ℤ, x / 2 = k * 360) ∧
    (∀ x, Real.cos (st (x / 2)) = 1 ↔ ∃ k : ℤ, x = k * 720) ∧ {x ∈ Set.Ico (0 : ℝ) 720 | Real.cos (st (x / 2)) = 1} = {0} ∧
    (∀ x, Real.cos (st (x / 2)) = -(1 / 2) ↔ ∃ k : ℤ, x / 2 = 120 + k * 360 ∨ x / 2 = -120 + k * 360) ∧
    (∀ x, Real.cos (st (x / 2)) = -(1 / 2) ↔ ∃ k : ℤ, x = 240 + k * 720 ∨ x = -240 + k * 720) ∧
    (-240 : ℝ) + 720 = 480 ∧ {x ∈ Set.Ico (0 : ℝ) 720 | Real.cos (st (x / 2)) = -(1 / 2)} = {240, 480} := by
  have a : ∀ x, Real.cos (st (x / 2)) = 1 ↔ ∃ k : ℤ, x / 2 = k * 360 := fun x => by
    rw [← vrednosti_st.2.2.2.2.2.2.2.2.2, cos_deg]
    exact exists_congr fun k => by rw [neg_zero, zero_add, or_self]
  have b : ∀ x, Real.cos (st (x / 2)) = 1 ↔ ∃ k : ℤ, x = k * 720 := fun x =>
    (a x).trans (exists_congr fun k => ⟨fun h => by linarith, fun h => by linarith⟩)
  have c : ∀ x, Real.cos (st (x / 2)) = -(1 / 2) ↔ ∃ k : ℤ, x / 2 = 120 + k * 360 ∨ x / 2 = -120 + k * 360 :=
    fun x => primer1_splosna _
  have d : ∀ x, Real.cos (st (x / 2)) = -(1 / 2) ↔ ∃ k : ℤ, x = 240 + k * 720 ∨ x = -240 + k * 720 := fun x =>
    (c x).trans (exists_congr fun k => or_congr ⟨fun h => by linarith, fun h => by linarith⟩
      ⟨fun h => by linarith, fun h => by linarith⟩)
  refine ⟨a, b, ?_, c, d, by norm_num, ?_⟩ <;> ext x <;> constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl⟩ := (b x).mp hx
    rw [int_med k 0 (by push_cast; linarith) (by push_cast; linarith)]
    show ((0 : ℤ) : ℝ) * 720 = 0; norm_num
  · rintro rfl; exact ⟨by norm_num, (b _).mpr ⟨0, by norm_num⟩⟩
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl | rfl⟩ := (d x).mp hx
    · rw [int_med k 0 (by push_cast; linarith) (by push_cast; linarith)]; left; norm_num
    · rw [int_med k 1 (by push_cast; linarith) (by push_cast; linarith)]; right; norm_num
  · rintro (rfl | rfl)
    exacts [⟨by norm_num, (d _).mpr ⟨0, Or.inl (by norm_num)⟩⟩, ⟨by norm_num, (d _).mpr ⟨1, Or.inr (by norm_num)⟩⟩]
/-- Naloga 3 b): `cos 3x + cos x = cos 2x` je `cos 2x (2 cos x − 1) = 0`; na `[0°, 360°)` so rešitve
45°, 60°, 135°, 225°, 300°, 315°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3b
besedilo: »b) $x \in \{45^\circ, 60^\circ, 135^\circ, 225^\circ, 300^\circ, 315^\circ\}$« -/
theorem matura3b (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 2 * π) :
    Real.cos (3 * x) + Real.cos x = Real.cos (2 * x) ↔
      x = π / 4 ∨ x = π / 3 ∨ x = 3 * π / 4 ∨ x = 5 * π / 4 ∨ x = 5 * π / 3 ∨ x = 7 * π / 4 := by
  rw [(matura3a x).2.2.1]
  have e : 2 * Real.cos (2 * x) * Real.cos x = Real.cos (2 * x) ↔
      Real.cos (2 * x) * (2 * Real.cos x - 1) = 0 := by constructor <;> intro h <;> linarith
  have hc : 2 * Real.cos x - 1 = 0 ↔ Real.cos x = 1 / 2 := by constructor <;> intro h <;> linarith
  rw [e, mul_eq_zero, cos_nic_splosna, hc, cos_splosna _ _ (by norm_num) (by norm_num),
    znane_vrednosti_arccos_pol]
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk | hk⟩)
    · obtain ⟨a, b⟩ := druzina_pi (1 / 2) 1 0 4 (2 * x) k (by rw [hk]; ring) (by linarith) (by linarith)
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 4 := by exact_mod_cast (show (k:ℝ) < 4 by linarith)
      interval_cases k
      · left; push_cast at hk; linarith
      · right; right; left; push_cast at hk; linarith
      · right; right; right; left; push_cast at hk; linarith
      · right; right; right; right; right; push_cast at hk; linarith
    · obtain ⟨a, b⟩ := druzina_pi (1 / 3) 2 0 2 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 0 (by push_cast; linarith) (by push_cast; linarith)
      right; left; rw [hk, this]; simp
    · obtain ⟨a, b⟩ := druzina_pi (-(1 / 3)) 2 0 2 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have := int_med k 1 (by push_cast; linarith) (by push_cast; linarith)
      right; right; right; right; left; rw [hk, this]; push_cast; ring
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl)
    · exact Or.inl ⟨0, by push_cast; ring⟩
    · exact Or.inr ⟨0, Or.inl (by simp)⟩
    · exact Or.inl ⟨1, by push_cast; ring⟩
    · exact Or.inl ⟨2, by push_cast; ring⟩
    · exact Or.inr ⟨1, Or.inr (by push_cast; ring)⟩
    · exact Or.inl ⟨3, by push_cast; ring⟩
/-- Predpostavke trditve `matura3b` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 2 * π := ⟨le_rfl, by positivity⟩; matura3b (h0 := w.1) (h1 := w.2)
/-- Naloga 3 c), korak 9 (in `<<RACUN`): `2z² − z − 1 = (2z + 1)(z − 1) = 0` natanko pri `z = 1` ali
`z = −1/2`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3c-z
besedilo: »$2z^2 - z - 1 = (2z + 1)(z - 1) = 0$, torej $z = 1$ ali $z = -\frac{1}{2}$.« -/
theorem matura3c_z (z : ℝ) : 2 * z ^ 2 - z - 1 = (2 * z + 1) * (z - 1) ∧
    (2 * z ^ 2 - z - 1 = 0 ↔ z = 1 ∨ z = -(1 / 2)) := by
  refine ⟨by ring, ?_⟩
  constructor
  · intro h
    have h' : (2 * z + 1) * (z - 1) = 0 := by rw [← h]; ring
    rcases mul_eq_zero.mp h' with h1 | h1
    · right; linarith
    · left; linarith
  · rintro (rfl | rfl) <;> norm_num
/-- Naloga 3 c): `cos(3x/2) + cos(x/2) = 1 + cos x` je `2cos(x/2)(cos x − cos(x/2)) = 0`; na `[0°, 720°)` so
rešitve natanko 0°, 180°, 240°, 480°, 540°.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3c
besedilo: »c) $x \in \{0^\circ, 180^\circ, 240^\circ, 480^\circ, 540^\circ\}$.« -/
theorem matura3c (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 4 * π) :
    (Real.cos (3 * x / 2) + Real.cos (x / 2) = 1 + Real.cos x ↔
      2 * Real.cos (x / 2) * (Real.cos x - Real.cos (x / 2)) = 0) ∧
    (Real.cos (3 * x / 2) + Real.cos (x / 2) = 1 + Real.cos x ↔
      x = 0 ∨ x = π ∨ x = 4 * π / 3 ∨ x = 8 * π / 3 ∨ x = 3 * π) := by
  have hp := polovicni x
  have hd : Real.cos x = 2 * Real.cos (x / 2) ^ 2 - 1 := by linarith
  have e : Real.cos (3 * x / 2) + Real.cos (x / 2) = 1 + Real.cos x ↔
      2 * Real.cos (x / 2) * (Real.cos x - Real.cos (x / 2)) = 0 := by
    rw [(matura3a x).2.2.2, hp]; constructor <;> intro h <;> nlinarith
  refine ⟨e, ?_⟩
  have e2 : 2 * Real.cos (x / 2) * (Real.cos x - Real.cos (x / 2)) = 0 ↔
      Real.cos (x / 2) = 0 ∨ Real.cos (x / 2) = 1 ∨ Real.cos (x / 2) = -(1 / 2) := by
    rw [hd, ← (matura3c_z (Real.cos (x / 2))).2]
    constructor
    · intro h
      rcases mul_eq_zero.mp h with h' | h'
      · left; linarith
      · right; linarith
    · rintro (h | h)
      · rw [h]; ring
      · rw [show 2 * Real.cos (x / 2) ^ 2 - 1 - Real.cos (x / 2) = 2 * Real.cos (x / 2) ^ 2 -
          Real.cos (x / 2) - 1 by ring, h]; ring
  have hpi := Real.pi_pos
  have hy0 : 0 ≤ x / 2 := by linarith
  have hy1 : x / 2 < 2 * π := by linarith
  rw [e, e2, cos_nic (x / 2) hy0 hy1,
    cos_splosna 1 (x / 2) (by norm_num) (by norm_num), Real.arccos_one,
    cos_splosna _ (x / 2) (by norm_num) (by norm_num), znane_vrednosti_arccos_minus_pol]
  constructor
  · rintro ((h | h) | ⟨k, hk | hk⟩ | ⟨k, hk | hk⟩)
    · right; left; linarith
    · right; right; right; right; linarith
    · have := int_med k 0 (by push_cast; nlinarith) (by push_cast; nlinarith)
      left; rw [this] at hk; push_cast at hk; linarith
    · have := int_med k 0 (by push_cast; nlinarith) (by push_cast; nlinarith)
      left; rw [this] at hk; push_cast at hk; linarith
    · have := int_med k 0 (by push_cast; nlinarith) (by push_cast; nlinarith)
      right; right; left; rw [this] at hk; push_cast at hk; linarith
    · have := int_med k 1 (by push_cast; nlinarith) (by push_cast; nlinarith)
      right; right; right; left; rw [this] at hk; push_cast at hk; linarith
  · rintro (rfl | rfl | rfl | rfl | rfl)
    · exact Or.inr (Or.inl ⟨0, Or.inl (by simp)⟩)
    · exact Or.inl (Or.inl (by ring))
    · exact Or.inr (Or.inr ⟨0, Or.inl (by push_cast; ring)⟩)
    · exact Or.inr (Or.inr ⟨1, Or.inr (by push_cast; ring)⟩)
    · exact Or.inl (Or.inr (by ring))
/-- Predpostavke trditve `matura3c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 4 * π := ⟨le_rfl, by positivity⟩; matura3c (h0 := w.1) (h1 := w.2)
/-- `<<RACUN`: splošna rešitev `cos 3x + cos x = cos 2x` je `x = π/4 + kπ`, `3π/4 + kπ`, `π/3 + 2kπ` ali
`−π/3 + 2kπ`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3b-splosna
besedilo: »torej $x = 45^\circ + k \cdot 90^\circ$. Na intervalu: $45^\circ$, $135^\circ$, $225^\circ$, $315^\circ$. 5. b) $\cos x = \frac{1}{2}$: $x = \pm 60^\circ + k \cdot 360^\circ$.« -/
theorem matura3b_splosna (x : ℝ) :
    Real.cos (3 * x) + Real.cos x = Real.cos (2 * x) ↔ ∃ k : ℤ, x = π / 4 + k * π ∨
      x = 3 * π / 4 + k * π ∨ x = π / 3 + k * (2 * π) ∨ x = -(π / 3) + k * (2 * π) := by
  rw [(matura3a x).2.2.1]
  have e : 2 * Real.cos (2 * x) * Real.cos x = Real.cos (2 * x) ↔
      Real.cos (2 * x) * (2 * Real.cos x - 1) = 0 := by constructor <;> intro h <;> linarith
  have hc : 2 * Real.cos x - 1 = 0 ↔ Real.cos x = 1 / 2 := by constructor <;> intro h <;> linarith
  rw [e, mul_eq_zero, cos_nic_splosna, hc, cos_splosna _ _ (by norm_num) (by norm_num),
    znane_vrednosti_arccos_pol]
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk | hk⟩)
    · obtain ⟨m, rfl | rfl⟩ := Int.even_or_odd' k
      · exact ⟨m, Or.inl (by push_cast at hk; linarith)⟩
      · exact ⟨m, Or.inr (Or.inl (by push_cast at hk; linarith))⟩
    · exact ⟨k, Or.inr (Or.inr (Or.inl hk))⟩
    · exact ⟨k, Or.inr (Or.inr (Or.inr hk))⟩
  · rintro ⟨k, hk | hk | hk | hk⟩
    · exact Or.inl ⟨2 * k, by rw [hk]; push_cast; ring⟩
    · exact Or.inl ⟨2 * k + 1, by rw [hk]; push_cast; ring⟩
    · exact Or.inr ⟨k, Or.inl hk⟩
    · exact Or.inr ⟨k, Or.inr hk⟩
/-- `<<RACUN`: splošna rešitev `cos(3x/2) + cos(x/2) = 1 + cos x` je `x = 4kπ`, `π + 2kπ`, `4π/3 + 4kπ` ali
`−4π/3 + 4kπ`.
trditev: MAT-SS-3/trigonometrijske-enacbe#matura3c-splosna
besedilo: »torej $x = 180^\circ + k \cdot 360^\circ$. Na intervalu: $180^\circ$ in $540^\circ$. 9. c) Enačba $\cos x = \cos\frac{x}{2}$: s $\cos x = 2\cos^2\frac{x}{2} - 1$ in $z = \cos\frac{x}{2}$ dobimo $2z^2 - z - 1 = (2z + 1)(z - 1) = 0$, torej $z = 1$ ali $z = -\frac{1}{2}$. 10. c) $\cos\frac{x}{2} = 1$: $\frac{x}{2} = k \cdot 360^\circ$, torej $x = k \cdot 720^\circ$; na intervalu je to $0^\circ$. $\cos\frac{x}{2} = -\frac{1}{2}$: $\frac{x}{2} = \pm 120^\circ + k \cdot 360^\circ$, torej $x = \pm 240^\circ + k \cdot 720^\circ$« -/
theorem matura3c_splosna (x : ℝ) :
    Real.cos (3 * x / 2) + Real.cos (x / 2) = 1 + Real.cos x ↔ ∃ k : ℤ, x = k * (4 * π) ∨
      x = π + k * (2 * π) ∨ x = 4 * π / 3 + k * (4 * π) ∨ x = -(4 * π / 3) + k * (4 * π) := by
  have hp := polovicni x
  have hd : Real.cos x = 2 * Real.cos (x / 2) ^ 2 - 1 := by linarith
  have e : Real.cos (3 * x / 2) + Real.cos (x / 2) = 1 + Real.cos x ↔
      Real.cos (x / 2) = 0 ∨ Real.cos (x / 2) = 1 ∨ Real.cos (x / 2) = -(1 / 2) := by
    rw [(matura3a x).2.2.2, hp, hd]
    constructor
    · intro h
      have h' : Real.cos (x / 2) * ((2 * Real.cos (x / 2) + 1) * (Real.cos (x / 2) - 1)) = 0 := by
        nlinarith
      rcases mul_eq_zero.mp h' with h1 | h1
      · exact Or.inl h1
      · rcases mul_eq_zero.mp h1 with h2 | h2
        · right; right; linarith
        · right; left; linarith
    · rintro (h | h | h) <;> rw [h] <;> ring
  rw [e, cos_nic_splosna, cos_splosna 1 (x / 2) (by norm_num) (by norm_num), Real.arccos_one,
    cos_splosna _ (x / 2) (by norm_num) (by norm_num), znane_vrednosti_arccos_minus_pol]
  constructor
  · rintro (⟨k, hk⟩ | ⟨k, hk | hk⟩ | ⟨k, hk | hk⟩)
    · exact ⟨k, Or.inr (Or.inl (by linarith))⟩
    · exact ⟨k, Or.inl (by linarith)⟩
    · exact ⟨k, Or.inl (by linarith)⟩
    · exact ⟨k, Or.inr (Or.inr (Or.inl (by linarith)))⟩
    · exact ⟨k, Or.inr (Or.inr (Or.inr (by linarith)))⟩
  · rintro ⟨k, hk | hk | hk | hk⟩
    · exact Or.inr (Or.inl ⟨k, Or.inl (by rw [hk]; ring)⟩)
    · exact Or.inl ⟨k, by rw [hk]; ring⟩
    · exact Or.inr (Or.inr ⟨k, Or.inl (by rw [hk]; ring)⟩)
    · exact Or.inr (Or.inr ⟨k, Or.inr (by rw [hk]; ring)⟩)

/-! ## Razlaga 1, ustna vprašanja, pogoste napake -/

/-- Razlaga 1: premica `y = 0,5` seka krožnico pri 30° in `180° − 30° = 150°`; točki sta zrcalni glede na os
`y` (`cos 150° = −cos 30°`, `sin 150° = sin 30°`).
trditev: MAT-SS-3/trigonometrijske-enacbe#dve-tocki
besedilo: »Seka jo v **dveh** točkah: pri $30^\circ$ in pri $180^\circ - 30^\circ = 150^\circ$. Točki sta zrcalni glede na os $y$.« -/
theorem dve_tocki :
    Real.sin (30 * π / 180) = 0.5 ∧ Real.sin (150 * π / 180) = 0.5 ∧
    Real.cos (150 * π / 180) = -Real.cos (30 * π / 180) := by
  have h1 : Real.sin (30 * π / 180) = 0.5 := by
    rw [show 30 * π / 180 = π / 6 by ring, Real.sin_pi_div_six]; norm_num
  refine ⟨h1, ?_, ?_⟩
  · rw [show 150 * π / 180 = π - 30 * π / 180 by ring, Real.sin_pi_sub, h1]
  · rw [show 150 * π / 180 = π - 30 * π / 180 by ring, Real.cos_pi_sub]
/-- Ustno vprašanje 1: sin x = a ima rešitev natanko pri −1 ≤ a ≤ 1; tedaj so vse rešitve x₁ + k·360° in 180° − x₁ + k·360°;
premica y = a = sin x seka enotsko krožnico natanko v točkah kotov x in 180° − x (nasprotni koordinati x); perioda je 360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#ustno1
besedilo: »Enačba $\sin x = a$ ima rešitve natanko tedaj, ko je $-1 \le a \le 1$, saj je $\sin x$ koordinata $y$ točke na enotski krožnici. Če je $x_1 = \arcsin a$, so vse rešitve $x = x_1 + k \cdot 360^\circ$ ali $x = 180^\circ - x_1 + k \cdot 360^\circ$, kjer je $k$ poljubno celo število. Družini sta dve, ker vodoravna premica $y = a$ seka enotsko krožnico v dveh točkah, ki sta zrcalni glede na os $y$. Korak $360^\circ$ je perioda sinusa.« -/
theorem ustno1 (a : ℝ) : ((∃ x, Real.sin (st x) = a) ↔ -1 ≤ a ∧ a ≤ 1) ∧
    (-1 ≤ a ∧ a ≤ 1 ↔ ∀ x, Real.sin (st x) = a ↔ ∃ k : ℤ, x = asd a + k * 360 ∨ x = 180 - asd a + k * 360) ∧
    (∀ x, {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1 ∧ p.2 = Real.sin x} =
      {(Real.cos x, Real.sin x), (Real.cos (π - x), Real.sin (π - x))} ∧ Real.cos (π - x) = -Real.cos x) ∧
    ∀ x, Real.sin (st (x + 360)) = Real.sin (st x) := by
  have h (h' : ∃ x, Real.sin (st x) = a) : -1 ≤ a ∧ a ≤ 1 := by
    obtain ⟨x, rfl⟩ := h'; exact ⟨Real.neg_one_le_sin _, Real.sin_le_one _⟩
  refine ⟨⟨h, fun h => ⟨asd a, by rw [st_osnove.2.1, Real.sin_arcsin h.1 h.2]⟩⟩,
    ⟨fun h x => sin_stopinje a x h.1 h.2, fun h' => h ⟨asd a, (h' _).mpr ⟨0, Or.inl (by simp)⟩⟩⟩, fun x => ⟨?_, Real.cos_pi_sub x⟩,
    fun x => by rw [show st (x + 360) = st x + 2 * π by unfold st; ring, Real.sin_add_two_pi]⟩
  have hs := Real.sin_sq_add_cos_sq x
  rw [Real.cos_pi_sub, Real.sin_pi_sub]
  ext ⟨u, v⟩; constructor
  · rintro ⟨h1, h2⟩
    have h2 : v = Real.sin x := h2
    have h1 : u ^ 2 + v ^ 2 = 1 := h1
    subst h2
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp (show u ^ 2 = Real.cos x ^ 2 by linarith) with e | e
    exacts [Or.inl (by rw [e]), Or.inr (by rw [e]; rfl)]
  · rintro (e | e) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exacts [⟨by show Real.cos x ^ 2 + Real.sin x ^ 2 = 1; linarith, rfl⟩,
      ⟨by show (-Real.cos x) ^ 2 + Real.sin x ^ 2 = 1; rw [neg_sq]; linarith, rfl⟩]
/-- Ustno vprašanje 2: `sin 2x = sin x` je `sin x (2 cos x − 1) = 0`, torej `sin x = 0` ali `cos x = 1/2`; z
deljenjem s `sin x` bi izgubili rešitve `x = k·180°`.
trditev: MAT-SS-3/trigonometrijske-enacbe#ustno2
besedilo: »Če jo delimo s $\sin x$, izgubimo vse rešitve, pri katerih je $\sin x = 0$, torej $x = k \cdot 180^\circ$. Pravilno je vse prenesti na eno stran in izpostaviti: $\sin x\,(2\cos x - 1) = 0$.« -/
theorem ustno2 (x : ℝ) :
    (Real.sin (2 * x) = Real.sin x ↔ Real.sin x = 0 ∨ Real.cos x = 1 / 2) ∧
    ∀ k : ℤ, Real.sin (2 * (k * π)) = Real.sin (k * π) := by
  refine ⟨?_, fun k => ?_⟩
  · rw [Real.sin_two_mul]
    constructor
    · intro h
      have h' : Real.sin x * (2 * Real.cos x - 1) = 0 := by linarith
      rcases mul_eq_zero.mp h' with h1 | h1
      · exact Or.inl h1
      · right; linarith
    · rintro (h | h) <;> rw [h] <;> ring
  · rw [Real.sin_int_mul_pi, show 2 * ((k:ℝ) * π) = ((2 * k : ℤ) : ℝ) * π by push_cast; ring,
      Real.sin_int_mul_pi]
/-- Pogoste napake (napačna perioda): korak 180° pri sinusu spremeni predznak, `sin(x + 180°) = −sin x`
(npr. `sin 225° < 0`, `sin 315° < 0`); pri tangensu pa je perioda 180°, `tan(x + 180°) = tan x`
(Preveri se 3: točki `x₁` in `x₁ + 180°` sta nasprotni).
trditev: MAT-SS-3/trigonometrijske-enacbe#perioda
besedilo: »Tako dobi kote, kjer ima sinus nasprotni predznak. Pri sinusu in kosinusu je korak $360^\circ$, pri tangensu $180^\circ$.« -/
theorem perioda (x : ℝ) :
    Real.sin (x + π) = -Real.sin x ∧ Real.cos (x + π) = -Real.cos x ∧ Real.tan (x + π) = Real.tan x ∧
    Real.sin (225 * π / 180) < 0 ∧ Real.sin (315 * π / 180) < 0 := by
  have hpi := Real.pi_pos
  refine ⟨Real.sin_add_pi x, Real.cos_add_pi x, Real.tan_periodic x, ?_, ?_⟩
  · rw [show 225 * π / 180 = (225 * π / 180 - 2 * π) + 2 * π by ring, Real.sin_add_two_pi]
    apply Real.sin_neg_of_neg_of_neg_pi_lt <;> nlinarith
  · rw [show 315 * π / 180 = (315 * π / 180 - 2 * π) + 2 * π by ring, Real.sin_add_two_pi]
    apply Real.sin_neg_of_neg_of_neg_pi_lt <;> nlinarith
/-- Pogoste napake (deljenje s kotno funkcijo): 90° in 270° rešita `2 sin x cos x = cos x`, a bi se izgubila
pri deljenju s `cos x` (tam je `cos x = 0`).
trditev: MAT-SS-3/trigonometrijske-enacbe#napaka-deljenje
besedilo: »Če enačbo $2\sin x\cos x = \cos x$ deliš s $\cos x$, izgubiš rešitvi $90^\circ$ in $270^\circ$.« -/
theorem napaka_deljenje :
    2 * Real.sin (π / 2) * Real.cos (π / 2) = Real.cos (π / 2) ∧
    2 * Real.sin (3 * π / 2) * Real.cos (3 * π / 2) = Real.cos (3 * π / 2) ∧
    Real.cos (π / 2) = 0 ∧ Real.cos (3 * π / 2) = 0 := by
  have h3 : Real.cos (3 * π / 2) = 0 := by
    rw [show 3 * π / 2 = π / 2 + π by ring, Real.cos_add_pi, Real.cos_pi_div_two]; ring
  refine ⟨by rw [Real.cos_pi_div_two]; ring, by rw [h3]; ring, Real.cos_pi_div_two, h3⟩

/-! ## Preveri se -/

/-- Kot zgodba: pogoj »kot je arcsin 0,5« velja za en sam kot, 30°, čeprav je sin x = 0,5 tudi pri 150°.
trditev: MAT-SS-3/trigonometrijske-enacbe#zgodba-prva
besedilo: »Telefon zavibrira enkrat, pri $30^\circ$, in potem nikoli več.« -/
theorem zgodba_prva : {x | x = asd 0.5} = {30} ∧ Real.sin (st 30) = 0.5 ∧ Real.sin (st 150) = 0.5 :=
  ⟨by rw [uvod_kalkulator.1]; rfl, uvod_kalkulator.2.1, (dve_druzini 150).mpr ⟨0, Or.inr (by norm_num)⟩⟩
/-- Kot zgodba: 180° − 30° = 150°; rešitve sin x = 0,5 so natanko 30° + k·360° in 150° + k·360°; na [0°, 720°) so to 30°,
150°, 390°, 510°.
trditev: MAT-SS-3/trigonometrijske-enacbe#zgodba-druga
besedilo: »$180^\circ - 30^\circ = 150^\circ$. Zdaj telefon zavibrira pri $30^\circ$, $150^\circ$, $390^\circ$, $510^\circ$ … Maja je s tem v kodo zapisala splošno rešitev: dve družini, vsaka s korakom $360^\circ$.« -/
theorem zgodba_druga : (180 : ℝ) - 30 = 150 ∧
    (∀ x, Real.sin (st x) = 0.5 ↔ ∃ k : ℤ, x = 30 + k * 360 ∨ x = 150 + k * 360) ∧
    {x ∈ Set.Ico (0 : ℝ) 720 | Real.sin (st x) = 0.5} = {30, 150, 390, 510} := by
  refine ⟨by norm_num, dve_druzini, ?_⟩
  ext x; constructor
  · rintro ⟨⟨h0, h1⟩, hx⟩
    obtain ⟨k, rfl | rfl⟩ := (dve_druzini x).mp hx <;>
      rcases celo2 k 0 (by push_cast; linarith) (by push_cast; linarith) with rfl | rfl
    exacts [Or.inl (by norm_num), Or.inr (Or.inr (Or.inl (by norm_num))), Or.inr (Or.inl (by norm_num)),
      Or.inr (Or.inr (Or.inr (by norm_num)))]
  · rintro (rfl | rfl | rfl | rfl)
    exacts [⟨by norm_num, (dve_druzini _).mpr ⟨0, Or.inl (by norm_num)⟩⟩, ⟨by norm_num, (dve_druzini _).mpr ⟨0, Or.inr (by norm_num)⟩⟩,
      ⟨by norm_num, (dve_druzini _).mpr ⟨1, Or.inl (by norm_num)⟩⟩, ⟨by norm_num, (dve_druzini _).mpr ⟨1, Or.inr (by norm_num)⟩⟩]
/-- Preveri se 1: `sin x = √2/2` ima na `[0°, 720°)` natanko rešitve 45°, 135°, 405°, 495°.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz1
besedilo: »Družini sta $45^\circ + k \cdot 360^\circ$ in $135^\circ + k \cdot 360^\circ$; na intervalu sta $k = 0$ in $k = 1$.« -/
theorem kviz1 (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 4 * π) :
    Real.sin x = Real.sqrt 2 / 2 ↔ x = π / 4 ∨ x = 3 * π / 4 ∨ x = 9 * π / 4 ∨ x = 11 * π / 4 := by
  have hpi := Real.pi_pos
  have ha : Real.arcsin (Real.sqrt 2 / 2) = π / 4 := by
    rw [← Real.sin_pi_div_four]; exact Real.arcsin_sin (by linarith) (by linarith)
  have hs2 : Real.sqrt 2 / 2 ≤ 1 := by
    have : Real.sqrt 2 < 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
    linarith
  rw [sin_splosna _ _ (by linarith [Real.sqrt_nonneg 2]) hs2, ha]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (1 / 4) 2 0 4 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · left; rw [hk]; push_cast; ring
      · right; right; left; rw [hk]; push_cast; ring
    · obtain ⟨a, b⟩ := druzina_pi (3 / 4) 2 0 4 x k (by rw [hk]; ring) (by linarith) (by linarith)
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · right; left; rw [hk]; push_cast; ring
      · right; right; right; rw [hk]; push_cast; ring
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨0, Or.inl (by push_cast; ring)⟩
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
    · exact ⟨1, Or.inl (by push_cast; ring)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
/-- Predpostavke trditve `kviz1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 0 ∧ (0:ℝ) < 4 * π := ⟨le_rfl, by positivity⟩; kviz1 (h0 := w.1) (h1 := w.2)
/-- Preveri se 1, razlaga: 45° + k·360° da na [0°, 720°) le 45° in 405°; druga družina se začne pri 180° − 45° = 135°, ki
je tudi rešitev sin x = √2/2.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz1-manjka
besedilo: »To je le osnovna rešitev s periodo. Manjka druga družina $180^\circ - 45^\circ = 135^\circ$.« -/
theorem kviz1_manjka : {x ∈ Set.Ico (0 : ℝ) 720 | ∃ k : ℤ, x = 45 + k * 360} = {45, 405} ∧ (180 : ℝ) - 45 = 135 ∧
    Real.sin (st 45) = √2 / 2 ∧ Real.sin (st 135) = √2 / 2 := by
  refine ⟨?_, by norm_num, vrednosti_st.2.2.2.2.2.1, ?_⟩
  · ext x; constructor
    · rintro ⟨⟨h0, h1⟩, k, rfl⟩
      rcases celo2 k 0 (by push_cast; linarith) (by push_cast; linarith) with rfl | rfl
      exacts [Or.inl (by norm_num), Or.inr (by norm_num)]
    · rintro (rfl | rfl)
      exacts [⟨by norm_num, 0, by norm_num⟩, ⟨by norm_num, 1, by norm_num⟩]
  · rw [← vrednosti_st.2.2.2.2.2.1, sin_deg]; exact ⟨0, Or.inr (by norm_num)⟩
/-- Preveri se 4: splošno rešitev `x = ±60° + k·360°` ima `cos x = 1/2`; pri `−60°` je sinus negativen
(`sin x = √3/2` ne velja), `tan(−60°) = −√3 ≠ √3`.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz4
besedilo: »Zapis $\pm x_1$ je značilen za kosinus. $\cos 60^\circ = \cos(-60^\circ) = \frac{1}{2}$.« -/
theorem kviz4 :
    (∀ x : ℝ, Real.cos x = 1 / 2 ↔ ∃ k : ℤ, x = π / 3 + k * (2 * π) ∨ x = -(π / 3) + k * (2 * π)) ∧
    Real.sin (-(π / 3)) < 0 ∧ Real.tan (-(π / 3)) = -Real.sqrt 3 := by
  refine ⟨fun x => by rw [cos_splosna _ _ (by norm_num) (by norm_num), znane_vrednosti_arccos_pol],
    ?_, ?_⟩
  · rw [Real.sin_neg, Real.sin_pi_div_three]; have : 0 < Real.sqrt 3 := by positivity
    linarith
  · rw [Real.tan_neg, Real.tan_pi_div_three]
/-- Preveri se 4, razlaga: osnovna rešitev cos x = −1/2 je 120°, splošna x = ±120° + k·360°.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz4-minus
besedilo: »Ta ima osnovno rešitev $120^\circ$, torej $x = \pm 120^\circ + k \cdot 360^\circ$.« -/
theorem kviz4_minus : acd (-(1 / 2)) = 120 ∧
    ∀ x, Real.cos (st x) = -(1 / 2) ↔ ∃ k : ℤ, x = 120 + k * 360 ∨ x = -120 + k * 360 :=
  ⟨znane_st.2.2.2.2.1, primer1_splosna⟩
/-- Preveri se 5: telefon s 30° na sekundo pokaže `sin x = −0,5` v prvih 24 s natanko ob 7, 11, 19, 23 s
(`x = 210°, 330°, 570°, 690°`).
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz5
besedilo: »$\sin x = -0{,}5$ da $x = 210^\circ$, $330^\circ$, $570^\circ$, $690^\circ$. Deljeno s $30^\circ$ na sekundo: $7$, $11$, $19$ in $23\,\text{s}$.« -/
theorem kviz5 (t : ℝ) (h0 : 0 ≤ t) (h1 : t < 24) :
    Real.sin (30 * t * π / 180) = -(1 / 2) ↔ t = 7 ∨ t = 11 ∨ t = 19 ∨ t = 23 := by
  have hpi := Real.pi_pos
  rw [sin_splosna _ _ (by norm_num) (by norm_num), Real.arcsin_neg, znane_vrednosti.2.2.2.1]
  constructor
  · rintro ⟨k, hk | hk⟩
    · obtain ⟨a, b⟩ := druzina_pi (-(1 / 6)) 2 0 4 (30 * t * π / 180) k (by rw [hk]; ring)
        (by nlinarith) (by nlinarith)
      have hk' : t = -1 + 12 * k := by
        have := mul_right_cancel₀ Real.pi_ne_zero
          (show (t / 6) * π = (-(1 / 6) + 2 * k) * π by linarith)
        linarith
      have e1 : 0 < k := by exact_mod_cast (show (0:ℝ) < k by linarith)
      have e2 : k < 3 := by exact_mod_cast (show (k:ℝ) < 3 by linarith)
      interval_cases k
      · right; left; rw [hk']; norm_num
      · right; right; right; rw [hk']; norm_num
    · obtain ⟨a, b⟩ := druzina_pi (7 / 6) 2 0 4 (30 * t * π / 180) k (by rw [hk]; ring)
        (by nlinarith) (by nlinarith)
      have hk' : t = 7 + 12 * k := by
        have := mul_right_cancel₀ Real.pi_ne_zero
          (show (t / 6) * π = (7 / 6 + 2 * k) * π by linarith)
        linarith
      have e1 : -1 < k := by exact_mod_cast (show (-1:ℝ) < k by linarith)
      have e2 : k < 2 := by exact_mod_cast (show (k:ℝ) < 2 by linarith)
      interval_cases k
      · left; rw [hk']; norm_num
      · right; right; left; rw [hk']; norm_num
  · rintro (rfl | rfl | rfl | rfl)
    · exact ⟨0, Or.inr (by push_cast; ring)⟩
    · exact ⟨1, Or.inl (by push_cast; ring)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
    · exact ⟨2, Or.inl (by push_cast; ring)⟩
/-- Predpostavke trditve `kviz5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0:ℝ) ≤ 7 ∧ (7:ℝ) < 24 := (by norm_num); kviz5 (h0 := w.1) (h1 := w.2)
/-- Preveri se 6: cos 30° = √3/2, zato je arccos(−√3/2) = 180° − 30° = 150°.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz6
besedilo: »$\cos 30^\circ = \frac{\sqrt{3}}{2}$, zato je $\arccos\left(-\frac{\sqrt{3}}{2}\right) = 180^\circ - 30^\circ = 150^\circ$.« -/
theorem kviz6 : Real.cos (st 30) = √3 / 2 ∧ acd (-(√3 / 2)) = 180 - 30 ∧ (180 : ℝ) - 30 = 150 :=
  ⟨vrednosti_st.2.2.2.2.2.2.2.1, by rw [znane_st.2.2.2.2.2.2.2.2]; norm_num, by norm_num⟩
/-- Preveri se 7: `tan x = −1` ima splošno rešitev `x = −45° + k·180°`; najmanjša pozitivna je 135°
(`−45°` ni pozitivna, `315°` ni najmanjša, `tan 45° = 1`).
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz7
besedilo: »$\arctan(-1) = -45^\circ$, splošna rešitev je $x = -45^\circ + k \cdot 180^\circ$. Najmanjša pozitivna je pri $k = 1$: $x = 135^\circ$.« -/
theorem kviz7 :
    (∀ x : ℝ, (Real.tan x = -1 ∧ Real.cos x ≠ 0) ↔ ∃ k : ℤ, x = -(π / 4) + k * π) ∧
    IsLeast {x : ℝ | 0 < x ∧ Real.tan x = -1 ∧ Real.cos x ≠ 0} (3 * π / 4) ∧ Real.tan (π / 4) = 1 := by
  have hpi := Real.pi_pos
  have ha : Real.arctan (-1) = -(π / 4) := znane_vrednosti.2.2.2.2.2.1
  have hg : ∀ x : ℝ, (Real.tan x = -1 ∧ Real.cos x ≠ 0) ↔ ∃ k : ℤ, x = -(π / 4) + k * π := fun x => by
    rw [tan_splosna, ha]
  refine ⟨hg, ⟨?_, ?_⟩, Real.tan_pi_div_four⟩
  · refine ⟨by positivity, (hg _).mpr ⟨1, by push_cast; ring⟩⟩
  · rintro x ⟨hx, h⟩
    obtain ⟨k, hk⟩ := (hg x).mp h
    have : (0:ℝ) < k := by nlinarith
    have hk1 : 1 ≤ k := by
      have : 0 < k := by exact_mod_cast this
      omega
    have : (1:ℝ) ≤ k := by exact_mod_cast hk1
    rw [hk]; nlinarith

/-! ## Razlage napačnih odgovorov -/

/-- Korak za korakom, korak 6 (preizkus): `sin 126,87° = sin 53,13° ≈ 0,8`.
trditev: MAT-SS-3/trigonometrijske-enacbe#preizkus-126-87
besedilo: »Kalkulator: $\sin 126{,}87^\circ \approx 0{,}8$.« -/
theorem preizkus_126_87 : |Real.sin (126.87 * π / 180) - 0.8| < 0.05 := by
  obtain ⟨l1, u1⟩ := sin_meja 53.13 0.7999985 0.7999993 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show 126.87 * π / 180 = π - 53.13 * π / 180 by ring, Real.sin_pi_sub, abs_lt]
  constructor <;> linarith
/-- Preveri se 2, razlaga napačnega odgovora 6°: najmanjša pozitivna rešitev `sin x = 0,1` je `arcsin 0,1 ≈ 6°`
(natančneje med 5,7° in 5,8°).
pomozno – razlaga napačnega odgovora (»To bi veljalo za sin x = 0,1«) števila 6° ne navede -/
theorem kviz2_napacni : 5.7 < Real.arcsin 0.1 * 180 / π ∧ Real.arcsin 0.1 * 180 / π < 5.8 ∧
    |Real.arcsin 0.1 * 180 / π - 6| < 0.5 := by
  obtain ⟨-, u1⟩ := sin_meja 5.7 (-1) 0.0994 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l2, -⟩ := sin_meja 5.8 0.101 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hb := arcsin_med 0.1 (5.7 * π / 180) (5.8 * π / 180) (by nlinarith [Real.pi_pos])
    (by nlinarith [Real.pi_pos]) (by nlinarith [Real.pi_pos]) (by linarith) (by linarith)
  obtain ⟨d1, d2⟩ := v_stopinje _ _ _ hb.1 hb.2
  refine ⟨d1, d2, ?_⟩
  rw [abs_lt]; constructor <;> linarith
/-- Preveri se 2, razlaga: najmanjša pozitivna rešitev sin x = 0,1 je arcsin 0,1 ≈ 6°; kosinus je 0 pri 90°, pri 0° je 1.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz2-sinus
besedilo: »To bi veljalo za $\sin x = 0{,}1$. Kosinus je blizu $0$ pri kotih blizu $90^\circ$, ne $0^\circ$.« -/
theorem kviz2_sinus : IsLeast {x | 0 < x ∧ Real.sin (st x) = 0.1} (asd 0.1) ∧ |asd 0.1 - 6| < 0.5 ∧
    Real.cos (st 90) = 0 ∧ Real.cos (st 0) = 1 := by
  obtain ⟨h1, h2, h3⟩ : 5.7 < asd 0.1 ∧ asd 0.1 < 5.8 ∧ |asd 0.1 - 6| < 0.5 := kviz2_napacni
  refine ⟨⟨⟨by linarith, by rw [st_osnove.2.1, Real.sin_arcsin (by norm_num) (by norm_num)]⟩, fun x hx => ?_⟩, h3,
    vrednosti_st.2.2.2.2.2.2.2.2⟩
  obtain ⟨k, hk | hk⟩ := (sin_stopinje 0.1 x (by norm_num) (by norm_num)).mp hx.2
  all_goals
    have h0 := hx.1
    have : (-1 : ℝ) < k := by linarith
    have : (-1 : ℤ) < k := by exact_mod_cast this
    have : (0 : ℝ) ≤ k := by exact_mod_cast (show 0 ≤ k by omega)
    linarith
/-- Preveri se 4, razlage napačnih odgovorov: `sin x = √3/2` ima rešitvi 60° in 120°; `tan x = √3` ima rešitvi
60° in 240°.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz4-napacni
besedilo: »Sinus ima rešitvi $60^\circ$ in $120^\circ$,« -/
theorem kviz4_napacni :
    Real.sin (π / 3) = Real.sqrt 3 / 2 ∧ Real.sin (2 * π / 3) = Real.sqrt 3 / 2 ∧
    Real.tan (π / 3) = Real.sqrt 3 ∧ Real.tan (4 * π / 3) = Real.sqrt 3 := by
  refine ⟨Real.sin_pi_div_three, ?_, Real.tan_pi_div_three, ?_⟩
  · rw [show 2 * π / 3 = π - π / 3 by ring, Real.sin_pi_sub, Real.sin_pi_div_three]
  · rw [show 4 * π / 3 = π / 3 + π by ring, Real.tan_add_pi, Real.tan_pi_div_three]
/-- Preveri se 6, razlaga napačnega odgovora 210: `cos 210° = −√3/2`, a 210° ni med 0° in 180°.
trditev: MAT-SS-3/trigonometrijske-enacbe#kviz6-napacni
besedilo: »Tudi $\cos 210^\circ = -\frac{\sqrt{3}}{2}$, a $210^\circ$ ni med $0^\circ$ in $180^\circ$.« -/
theorem kviz6_napacni : Real.cos (210 * π / 180) = -(Real.sqrt 3 / 2) ∧ ¬(210 * π / 180 ≤ π) := by
  have hpi := Real.pi_pos
  refine ⟨?_, by intro h; nlinarith⟩
  rw [show 210 * π / 180 = π / 6 + π by ring, Real.cos_add_pi, Real.cos_pi_div_six]
/-- Predpostavki trditve `krozne_funkcije` se dasta izpolniti (a = 1/2). -/
example := (krozne_funkcije (1 / 2)).2.2.2.2 (by norm_num) (by norm_num)
/-- Predpostavki trditve `primer1` se dasta izpolniti (x = 0). -/
example := primer1.2 0 le_rfl (by positivity)
/-- Predpostavki trditve `arccos_01` se dasta izpolniti (x = arccos 0,1). -/
example := arccos_01.2.2.1 (Real.arccos 0.1) arccos_01.2.1 (Real.cos_arccos (by norm_num) (by norm_num))
/-- Predpostavki trditve `matura1` se dasta izpolniti (x = 0). -/
example := matura1.2 0 le_rfl (by positivity)
/-- Predpostavki trditve `matura2b` se dasta izpolniti (x = 0). -/
example := matura2b.2.2.1 0 le_rfl (by positivity)
/-- Predpostavki trditve `matura2c` se dasta izpolniti (x = 0). -/
example := matura2c.1 0 le_rfl (by positivity)

end Evklid.Lekcije.MAT_SS_3.TrigonometrijskeEnacbe
