/-
vir: content/lessons/MAT-SS-2/mesane-naloge-1-in-2-letnika.md
sha256: 25b0a13799b3c7ef540b48ca7830591999cad71f2120f22804ee025f96981701
Model: enote (h, mg/L, m) so izpuščene. Količina zdravila po n urah je zaporedje z : ℕ → ℝ z z(n + 1) = q·z(n) (vsako uro
ostane isti delež q). n-ti koren iz x ≥ 0 je tisti y ≥ 0, za katerega je yⁿ = x; zapisan je kot x^(1/n). Klančina je v ravnini ℂ
(spodnji konec 0, vznožje 6, vrh 6 + 0,45i). »log« brez osnove je desetiški logaritem (`logb 10`).
Ni v Leanu: zgodovina (Napier, Kepler), risbe, simulacija, preglednica »v besedilu → orodje« (dokazani so formula za teme
−b/(2a), presečišče grafov in podobnost; »nad mejo« je le zapis neenačbe f > M) in postopek štirih korakov (navodila),
analogija z zdravnikom, Preveri se 5 (vrstni red korakov), besedila nalog, vprašanja in ponujeni odgovori (tudi koraki
dijaka v Preveri se 4), točkovanje, razpredelnica simbolov; trditev iz Premisli 1, da 0,15 »ne znamo zapisati« kot
potenco števila 1/2 (pedagoška, ne matematična); trditev »ekvivalentni so koraki, ki jih lahko obrneš« (opis).
Lean definira log x = log |x| za x ≠ 0 in log 0 = 0, zato so logaritemske enačbe zapisane le na definicijskem
območju (npr. x > 2), kjer jih lekcija rešuje. Koti so v radianih (θ° = θ·π/180), »≈ a« na k decimalk je
|vrednost − a| < ½·10⁻ᵏ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.MesaneNaloge1In2Letnika

open Real Set

/-! ## Pomožne numerične ocene (Taylorjev polinom stopnje 9 z ostankom, kot v `MAT_SS_3`) -/

/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x`
oddaljena od Taylorjevih polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq
  have h4 : Complex.I ^ 4 = 1 := Complex.I_pow_four
  have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_mul Complex.I 4 2, h4, one_pow]
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have e : Complex.exp ((x : ℂ) * Complex.I) - ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) * Complex.I := by
    rw [Complex.exp_ofReal_mul_I]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9, Nat.factorial]
    push_cast; ring
  have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [e, hn, show |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) by norm_num [Nat.factorial]] at hb
  have r := (Complex.abs_re_le_norm _).trans hb
  have i := (Complex.abs_im_le_norm _).trans hb
  rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero] at r
  rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add] at i
  exact ⟨r, i⟩

/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20
  have h2 := pi_lt_d20
  rw [abs_le]; constructor <;> norm_num at * <;> linarith

/-- Pomožna trditev: kot θ° v radianih (`0 ≤ θ ≤ 57`) je blizu `q = θ·3,1415926536/180 ∈ [0, 1]`.
pomozno -/
theorem kot_blizu (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |q| = q ∧ |q| ≤ 1 ∧ |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  refine ⟨abs_of_nonneg hq0, by rw [abs_of_nonneg hq0, hq]; linarith, ?_⟩
  rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
    abs_of_nonneg (by positivity)]
  exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)

/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  obtain ⟨a, b, d⟩ := kot_blizu θ q hq h0 h1
  have h := (taylor_sin_cos q b).1
  rw [a] at h
  have e := (abs_cos_sub_cos_le (θ * π / 180) q).trans d
  rw [abs_le] at *; constructor <;> linarith [e.1, e.2, h.1, h.2]

/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  obtain ⟨a, b, d⟩ := kot_blizu θ q hq h0 h1
  have h := (taylor_sin_cos q b).2
  rw [a] at h
  have e := (abs_sin_sub_sin_le (θ * π / 180) q).trans d
  rw [abs_le] at *; constructor <;> linarith [e.1, e.2, h.1, h.2]

/-- Pomožna trditev: spodnja in zgornja meja za `sin θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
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

/-- Pomožna trditev: spodnja in zgornja meja za `cos θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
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

/-- Pomožna trditev: če je tan lo° < v < tan hi° (zapisano kot sin lo° < v·cos lo° in v·cos hi° < sin hi°) za
0 ≤ lo ≤ hi ≤ 57, je lo < arctan v · 180/π < hi (kot v stopinjah).
pomozno -/
theorem arctan_stopinj (v lo hi : ℝ) (h0 : 0 ≤ lo) (hlh : lo ≤ hi) (h1 : hi ≤ 57)
    (hs1 : Real.sin (lo * π / 180) < v * Real.cos (lo * π / 180))
    (hs2 : v * Real.cos (hi * π / 180) < Real.sin (hi * π / 180)) :
    lo < Real.arctan v * 180 / π ∧ Real.arctan v * 180 / π < hi := by
  have hp := Real.pi_pos
  have k : ∀ θ : ℝ, 0 ≤ θ → θ ≤ 57 → 0 < Real.cos (θ * π / 180) ∧ Real.arctan (Real.tan (θ * π / 180)) = θ * π / 180 :=
    fun θ a b => ⟨Real.cos_pos_of_mem_Ioo ⟨by nlinarith, by nlinarith⟩, Real.arctan_tan (by nlinarith) (by nlinarith)⟩
  obtain ⟨c1, d1⟩ := k lo h0 (hlh.trans h1)
  obtain ⟨c2, d2⟩ := k hi (h0.trans hlh) h1
  have a1 := Real.arctan_strictMono (show Real.tan (lo * π / 180) < v by
    rwa [Real.tan_eq_sin_div_cos, div_lt_iff₀ c1])
  have a2 := Real.arctan_strictMono (show v < Real.tan (hi * π / 180) by
    rwa [Real.tan_eq_sin_div_cos, lt_div_iff₀ c2])
  rw [d1] at a1; rw [d2] at a2
  exact ⟨by rw [lt_div_iff₀ hp]; linarith, by rw [div_lt_iff₀ hp]; linarith⟩

/-- Pomožna trditev: primerjava b^e z v prek n-te potence, kadar je e·n = p naravno število.
pomozno -/
theorem rpow_vs (b v e : ℝ) (n p : ℕ) (hb : 0 < b) (hv : 0 < v) (hn : n ≠ 0) (he : e * n = p) :
    (b ^ e < v ↔ b ^ p < v ^ n) ∧ (v < b ^ e ↔ v ^ n < b ^ p) := by
  have key : (b ^ e) ^ n = b ^ p := by
    rw [← Real.rpow_natCast (b ^ e) n, ← Real.rpow_mul hb.le, he, Real.rpow_natCast]
  have h1 : 0 ≤ b ^ e := Real.rpow_nonneg hb.le e
  constructor
  · rw [← key]; exact (pow_lt_pow_iff_left₀ h1 hv.le hn).symm
  · rw [← key]; exact (pow_lt_pow_iff_left₀ hv.le h1 hn).symm

/-- Pomožna trditev: za 0 < b < 1 je b^x = b^y natanko tedaj, ko je x = y, in b^y < b^x ⟺ x < y (pada).
pomozno -/
theorem pada (b : ℝ) (h0 : 0 < b) (h1 : b < 1) (x y : ℝ) : (b ^ x = b ^ y ↔ x = y) ∧ (b ^ y < b ^ x ↔ x < y) := by
  refine ⟨⟨fun h => le_antisymm ?_ ?_, fun h => by rw [h]⟩, Real.rpow_lt_rpow_left_iff_of_base_lt_one h0 h1⟩
  · exact (Real.rpow_le_rpow_left_iff_of_base_lt_one h0 h1).mp h.ge
  · exact (Real.rpow_le_rpow_left_iff_of_base_lt_one h0 h1).mp h.le

/-- Pomožna trditev: za b > 1 je b^x = b^y natanko tedaj, ko je x = y, in b^x < b^y ⟺ x < y (narašča).
pomozno -/
theorem narasca (b : ℝ) (h1 : 1 < b) (x y : ℝ) : (b ^ x = b ^ y ↔ x = y) ∧ (b ^ x < b ^ y ↔ x < y) := by
  refine ⟨⟨fun h => le_antisymm ?_ ?_, fun h => by rw [h]⟩, Real.rpow_lt_rpow_left_iff h1⟩
  · exact (Real.rpow_le_rpow_left_iff h1).mp h.le
  · exact (Real.rpow_le_rpow_left_iff h1).mp h.ge

/-- Pomožna trditev: b^(n : ℝ) = bⁿ za naravni n, zapisan kot ulomek (npr. 12/6 = 2).
pomozno -/
theorem rpow_nar (b r : ℝ) (n : ℕ) (h : r = n) : b ^ r = b ^ n := by rw [h, Real.rpow_natCast]

/-! ## Razlaga: zdravilo -/

/-- Razlaga, tabela: c(t) = 80·(1/2)^(t/6) da c(0) = 80, c(6) = 40, c(12) = 20, c(18) = 10, c(24) = 5.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#tabela
besedilo: »| $0$ | $80$ | | $6$ | $40$ | | $12$ | $20$ | | $18$ | $10$ | | $24$ | $5$ |« -/
theorem tabela :
    80 * (1 / 2 : ℝ) ^ ((0:ℝ) / 6) = 80 ∧ 80 * (1 / 2 : ℝ) ^ ((6:ℝ) / 6) = 40 ∧
    80 * (1 / 2 : ℝ) ^ ((12:ℝ) / 6) = 20 ∧ 80 * (1 / 2 : ℝ) ^ ((18:ℝ) / 6) = 10 ∧
    80 * (1 / 2 : ℝ) ^ ((24:ℝ) / 6) = 5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [rpow_nar _ _ 0 (by norm_num)]; norm_num
  · rw [rpow_nar _ _ 1 (by norm_num)]; norm_num
  · rw [rpow_nar _ _ 2 (by norm_num)]; norm_num
  · rw [rpow_nar _ _ 3 (by norm_num)]; norm_num
  · rw [rpow_nar _ _ 4 (by norm_num)]; norm_num

/-- Razlaga: d(k) je koncentracija po k korakih po 6 ur; če je d(0) = 80 in se vsak korak pomnoži z 1/2, je po
t = 6k urah korakov t/6 = k in je d(k) = 80·(1/2)^(t/6).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#korak-polovica
besedilo: »V vsakem koraku se koncentracija pomnoži z $\frac{1}{2}$. Po $t$ urah je takih korakov $\frac{t}{6}$« -/
theorem korak_polovica (d : ℕ → ℝ) (h0 : d 0 = 80) (h : ∀ k, d (k + 1) = 1 / 2 * d k) (k : ℕ) :
    (6 * k : ℝ) / 6 = k ∧ d k = 80 * (1 / 2 : ℝ) ^ ((6 * k : ℝ) / 6) := by
  have e : (6 * k : ℝ) / 6 = k := by ring
  refine ⟨e, ?_⟩
  rw [e, Real.rpow_natCast]
  induction k with
  | zero => simpa using h0
  | succ n ih => rw [h, ih (by ring), pow_succ]; ring

/-- Razlaga: med funkcijami c(t) = c₀·q^t (q > 0) ima c(0) = 80 in vsakih 6 ur (od kateregakoli t) polovico prejšnje
vrednosti natanko funkcija c(t) = 80·(1/2)^(t/6).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#model
besedilo: »$$c(t) = 80 \cdot \left(\frac{1}{2}\right)^{t/6}$$« -/
theorem model (c₀ q : ℝ) (hq : 0 < q) :
    (c₀ * q ^ (0:ℝ) = 80 ∧ ∀ t : ℝ, c₀ * q ^ (t + 6) = c₀ * q ^ t / 2) ↔
      ∀ t : ℝ, c₀ * q ^ t = 80 * (1 / 2 : ℝ) ^ (t / 6) := by
  constructor
  · rintro ⟨h0, h⟩ t
    rw [Real.rpow_zero, mul_one] at h0
    have h6 : q ^ (6:ℝ) = 1 / 2 := by
      have := h 0; rw [h0, zero_add, Real.rpow_zero] at this; linarith
    rw [h0, ← h6, ← Real.rpow_mul hq.le, show (6:ℝ) * (t / 6) = t by ring]
  · intro h
    refine ⟨by rw [h]; norm_num, fun t => ?_⟩
    rw [h, h, show (t + 6) / 6 = t / 6 + 1 by ring, Real.rpow_add (by norm_num), Real.rpow_one]; ring

/-- Razlaga: koncentracija je vedno pozitivna (graf nikoli ne pade na nič) in strogo pada; zato enačba q^t = b
z b ≤ 0 nima rešitve (simulacija).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#pozitivna-pada
besedilo: »Opazi, da graf pada, a ostane nad osjo $x$; zato enačba $q^t = b$ z negativnim $b$ nima rešitve.« -/
theorem pozitivna_pada :
    (∀ t : ℝ, 0 < 80 * (1 / 2 : ℝ) ^ (t / 6)) ∧
    (∀ t₁ t₂ : ℝ, t₁ < t₂ → 80 * (1 / 2 : ℝ) ^ (t₂ / 6) < 80 * (1 / 2 : ℝ) ^ (t₁ / 6)) ∧
    (∀ q b t : ℝ, 0 < q → b ≤ 0 → q ^ t ≠ b) := by
  refine ⟨fun t => by positivity, fun t₁ t₂ h => ?_, fun q b t hq hb h => ?_⟩
  · have := ((pada (1 / 2) (by norm_num) (by norm_num) (t₁ / 6) (t₂ / 6)).2).mpr (by linarith)
    linarith
  · have := Real.rpow_pos_of_pos hq t; linarith

/-- Razlaga »na grafu pada vse počasneje«: v enako dolgem časovnem intervalu h > 0 koncentracija c(t) =
80·(1/2)^(t/6) pade za c(t) − c(t + h) = c(t)·(1 − (1/2)^(h/6)) > 0, pozneje (t₂ > t₁) pa za manj kot prej.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#pada-vse-pocasneje
besedilo: »Na grafu pada vse počasneje« -/
theorem pada_vse_pocasneje (t₁ t₂ h : ℝ) (ht : t₁ < t₂) (hh : 0 < h) :
    80 * (1 / 2 : ℝ) ^ ((t₂ + h) / 6) < 80 * (1 / 2 : ℝ) ^ (t₂ / 6) ∧
    80 * (1 / 2 : ℝ) ^ (t₂ / 6) - 80 * (1 / 2 : ℝ) ^ ((t₂ + h) / 6) <
      80 * (1 / 2 : ℝ) ^ (t₁ / 6) - 80 * (1 / 2 : ℝ) ^ ((t₁ + h) / 6) := by
  have e : ∀ t : ℝ, 80 * (1 / 2 : ℝ) ^ (t / 6) - 80 * (1 / 2 : ℝ) ^ ((t + h) / 6) =
      80 * (1 / 2 : ℝ) ^ (t / 6) * (1 - (1 / 2 : ℝ) ^ (h / 6)) := by
    intro t; rw [show (t + h) / 6 = t / 6 + h / 6 by ring, Real.rpow_add (by norm_num)]; ring
  have q : (1 / 2 : ℝ) ^ (h / 6) < 1 := Real.rpow_lt_one (by norm_num) (by norm_num) (by positivity)
  have m : (1 / 2 : ℝ) ^ (t₂ / 6) < (1 / 2 : ℝ) ^ (t₁ / 6) :=
    Real.rpow_lt_rpow_of_exponent_gt (by norm_num) (by norm_num) (by linarith)
  have p : (0:ℝ) < (1 / 2 : ℝ) ^ (t₂ / 6) := by positivity
  constructor
  · have := e t₂; nlinarith
  · rw [e, e]; apply mul_lt_mul_of_pos_right (by linarith) (by linarith)

/-- Razlaga: 80·(1/2)^(t/6) = 10 ⟺ (1/2)^(t/6) = 1/8 = (1/2)³ ⟺ t/6 = 3 ⟺ t = 18; za t > 18 je koncentracija
pod mejo 10 (naslednji odmerek po 18 urah).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#razpolovitev
besedilo: »Delimo z $80$ in dobimo $\left(\frac{1}{2}\right)^{t/6} = \frac{1}{8} = \left(\frac{1}{2}\right)^{3}$. Osnovi sta enaki, zato sta enaka tudi eksponenta: $\frac{t}{6} = 3$ in $t = 18\,\mathrm{h}$. Ker funkcija pada, je koncentracija za $t > 18$ pod mejo.« -/
theorem razpolovitev (t : ℝ) :
    (80 * (1 / 2 : ℝ) ^ (t / 6) = 10 ↔ (1 / 2 : ℝ) ^ (t / 6) = 1 / 8) ∧ (1 / 8 : ℝ) = (1 / 2) ^ (3:ℝ) ∧
    ((1 / 2 : ℝ) ^ (t / 6) = (1 / 2) ^ (3:ℝ) ↔ t / 6 = 3) ∧ (t / 6 = 3 ↔ t = 18) ∧
    (18 < t → 80 * (1 / 2 : ℝ) ^ (t / 6) < 10) := by
  have e3 : (1 / 8 : ℝ) = (1 / 2) ^ (3:ℝ) := by rw [rpow_nar _ _ 3 (by norm_num)]; norm_num
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, e3,
    (pada (1 / 2) (by norm_num) (by norm_num) _ _).1, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun h => ?_⟩
  have := ((pada (1 / 2) (by norm_num) (by norm_num) (3:ℝ) (t / 6)).2).mpr (by linarith)
  rw [← e3] at this; linarith

/-- Razlaga, Premisli 1 (in blok RACUN): pri meji 12 mg/L je 12/80 = 0,15; enačba 80·(1/2)^(t/6) = 12 ima natanko
eno rešitev t = 6·log_{1/2} 0,15 in ta je ≈ 16,4 h.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#meja12
besedilo: »Tu nastopi logaritem: $\frac{t}{6} = \log_{1/2} 0{,}15$, torej $t \approx 16{,}4\,\mathrm{h}$.« -/
theorem meja12 :
    (12:ℝ) / 80 = 0.15 ∧ 80 * (1 / 2 : ℝ) ^ (6 * Real.logb (1 / 2) 0.15 / 6) = 12 ∧
    ∀ t : ℝ, 80 * (1 / 2 : ℝ) ^ (t / 6) = 12 → t = 6 * Real.logb (1 / 2) 0.15 ∧ |t - 16.4| < 0.05 := by
  have ex : 80 * (1 / 2 : ℝ) ^ (6 * Real.logb (1 / 2) 0.15 / 6) = 12 := by
    rw [show 6 * Real.logb (1 / 2) 0.15 / 6 = Real.logb (1 / 2) 0.15 by ring,
      Real.rpow_logb (by norm_num) (by norm_num) (by norm_num)]; norm_num
  refine ⟨by norm_num, ex, fun t ht => ⟨?_, ?_⟩⟩
  · have := (pada (1 / 2) (by norm_num) (by norm_num) (t / 6) (6 * Real.logb (1 / 2) 0.15 / 6)).1.mp
      (by linarith)
    linarith
  · -- (1/2)^(16,35/6) > 0,15 > (1/2)^(16,45/6), funkcija pada
    have a : (0.15 : ℝ) < (1 / 2) ^ ((16.35 : ℝ) / 6) :=
      ((rpow_vs (1 / 2) 0.15 (16.35 / 6) 40 109 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2).mpr
        (by norm_num)
    have b : (1 / 2 : ℝ) ^ ((16.44 : ℝ) / 6) < 0.15 :=
      ((rpow_vs (1 / 2) 0.15 (16.44 / 6) 50 137 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1).mpr
        (by norm_num)
    have h15 : (1 / 2 : ℝ) ^ (t / 6) = 0.15 := by linarith
    have l : 16.35 < t := by
      have := (pada (1 / 2) (by norm_num) (by norm_num) (16.35 / 6) (t / 6)).2.mp (by rw [h15]; exact a)
      linarith
    have u : t < 16.44 := by
      have := (pada (1 / 2) (by norm_num) (by norm_num) (t / 6) (16.44 / 6)).2.mp (by rw [h15]; exact b)
      linarith
    rw [abs_lt]; constructor <;> linarith

/-- Preglednica: točka (x, y) leži na grafih funkcij f in g hkrati natanko tedaj, ko x reši enačbo f(x) = g(x) in je
y = f(x).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#presecisce
besedilo: »| presečišče | enačba: $f = g$ |« -/
theorem presecisce (f g : ℝ → ℝ) (x y : ℝ) :
    (x, y) ∈ {T : ℝ × ℝ | T.2 = f T.1} ∩ {T : ℝ × ℝ | T.2 = g T.1} ↔ f x = g x ∧ y = f x := by
  simp only [mem_inter_iff, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1.symm.trans h2, h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨h2, h2.trans h1⟩

/-- Preglednica (senca, merilo): trikotnika, ki se ujemata v dveh kotih, imata vse stranice v istem razmerju k > 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#podobnost
besedilo: »| senca, merilo | podobnost: $a' = ka$ |« -/
theorem podobnost {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    (A B C A' B' C' : P) (hn : ¬ Collinear ℝ {A, B, C})
    (h1 : EuclideanGeometry.angle A B C = EuclideanGeometry.angle A' B' C')
    (h2 : EuclideanGeometry.angle B C A = EuclideanGeometry.angle B' C' A') :
    ∃ k : ℝ, 0 < k ∧ dist A' B' = k * dist A B ∧ dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A := by
  obtain ⟨r, hr, h⟩ := similar_iff_exists_pos_dist_eq.1 (EuclideanGeometry.similar_of_angle_angle hn h1 h2).symm
  exact ⟨r, hr, h 0 1, h 1 2, h 2 0⟩

/-- Razlaga, Premisli 2: log₂(x + 1) = 3 (pogoj x + 1 > 0) ⟺ x + 1 = 2³ = 8 ⟺ x = 7.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#premisli2
besedilo: »Presečišče grafov je enačba $\log_2 (x + 1) = 3$; logaritem odpraviš po definiciji, $x + 1 = 2^3 = 8$, torej $x = 7$.« -/
theorem premisli2 (x : ℝ) (hx : 0 < x + 1) : Real.logb 2 (x + 1) = 3 ↔ x = 7 := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hx, rpow_nar _ _ 3 (by norm_num)]
  constructor
  · intro h; norm_num at h; linarith
  · intro h; rw [h]; norm_num

/-- Preglednica (»največ / najmanj: teme −b/(2a)«): za a ≠ 0 je ax² + bx + c = a(x + b/(2a))² + c − b²/(4a), zato
je teme pri x = −b/(2a).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#teme
besedilo: »| najmanj | teme: $-\frac{b}{2a}$ |« -/
theorem teme (a b c x : ℝ) (ha : a ≠ 0) :
    a * x ^ 2 + b * x + c = a * (x - (-b / (2 * a))) ^ 2 + (c - b ^ 2 / (4 * a)) := by
  field_simp; ring

/-! ## Rešeni primeri -/

/-- Pomožna trditev: za x, y ≥ 0 in n ≠ 0 je yⁿ = x natanko tedaj, ko je y = x^(1/n) (n-ti koren).
pomozno -/
theorem koren_n (n : ℕ) (hn : n ≠ 0) (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) : y ^ n = x ↔ y = x ^ (1 / (n:ℝ)) := by
  rw [one_div]
  constructor
  · rintro rfl; exact (Real.pow_rpow_inv_natCast hy hn).symm
  · rintro rfl; exact Real.rpow_inv_natCast_pow hx hn

/-- Povzetek in Ponovitev: n-ti koren iz aᵐ (a ≥ 0, n ≠ 0), to je edini y ≥ 0 z yⁿ = aᵐ, je a^(m/n).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#koren-potenca
besedilo: »$\sqrt[n]{a^m} = a^{m/n}$« -/
theorem koren_potenca (a : ℝ) (ha : 0 ≤ a) (m n : ℕ) (hn : n ≠ 0) (y : ℝ) (hy : 0 ≤ y) :
    y ^ n = a ^ m ↔ y = a ^ ((m:ℝ) / n) := by
  rw [koren_n n hn _ y (pow_nonneg ha m) hy, ← Real.rpow_natCast a m, ← Real.rpow_mul ha, mul_one_div]

/-- Primer 1, formule: koren kot potenca (a > 0), množenje in deljenje potenc z isto osnovo a > 0, log₂ 2^r = r.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer1-formule
besedilo: »$\sqrt[n]{a^m} = a^{m/n}$, $\;\dfrac{a^r \cdot a^s}{a^u} = a^{r + s - u}$, $\;\log_2 2^r = r$« -/
theorem primer1_formule (a r s u y : ℝ) (ha : 0 < a) (m n : ℕ) (hn : n ≠ 0) (hy : 0 ≤ y) :
    (y ^ n = a ^ m ↔ y = a ^ ((m:ℝ) / n)) ∧ a ^ r * a ^ s / a ^ u = a ^ (r + s - u) ∧
    Real.logb 2 ((2:ℝ) ^ r) = r :=
  ⟨koren_potenca a ha.le m n hn y hy, by rw [Real.rpow_sub ha, Real.rpow_add ha],
    Real.logb_rpow (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 1: 8 = 2³, √2 = 2^(1/2), ∛4 (edini y ≥ 0 z y³ = 4) je 2^(2/3).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer1-potence
besedilo: »Vsa števila zapišemo kot potence števila $2$, ker je osnova logaritma $2$: $8 = 2^3$, $\sqrt{2} = 2^{1/2}$, $\sqrt[3]{4} = 2^{2/3}$.« -/
theorem primer1_potence : (8:ℝ) = 2 ^ 3 ∧ √2 = (2:ℝ) ^ (1 / 2 : ℝ) ∧
    ∀ y : ℝ, 0 ≤ y → (y ^ 3 = 4 ↔ y = (2:ℝ) ^ (2 / 3 : ℝ)) := by
  refine ⟨by norm_num, Real.sqrt_eq_rpow 2, fun y hy => ?_⟩
  have := koren_potenca 2 (by norm_num) 2 3 (by norm_num) y hy
  norm_num at this ⊢; exact this

/-- Primer 1, korak 2: pri množenju potenc se eksponenti seštejejo, pri deljenju odštejejo; 3 + 1/2 − 2/3 = 17/6.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer1-eksponenti
besedilo: »Pri množenju potenc z isto osnovo eksponente seštejemo, pri deljenju odštejemo: $3 + \frac{1}{2} - \frac{2}{3} = \frac{17}{6}$.« -/
theorem primer1_eksponenti : (∀ r s : ℝ, (2:ℝ) ^ r * 2 ^ s = 2 ^ (r + s)) ∧ (∀ r s : ℝ, (2:ℝ) ^ r / 2 ^ s = 2 ^ (r - s)) ∧
    (2:ℝ) ^ (3:ℝ) * 2 ^ (1 / 2 : ℝ) / 2 ^ (2 / 3 : ℝ) = 2 ^ (3 + 1 / 2 - 2 / 3 : ℝ) ∧ (3 + 1 / 2 - 2 / 3 : ℝ) = 17 / 6 := by
  refine ⟨fun r s => (Real.rpow_add (by norm_num) r s).symm, fun r s => (Real.rpow_sub (by norm_num) r s).symm, ?_,
    by norm_num⟩
  rw [Real.rpow_sub (by norm_num), Real.rpow_add (by norm_num)]

/-- Primer 1 (in blok RACUN): 8 = 2³, √2 = 2^(1/2), ∛4 = 4^(1/3) = 2^(2/3), 3 + 1/2 − 2/3 = 17/6, torej
8√2/∛4 = 2^(17/6) in log₂(8√2/∛4) = 17/6.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer1
besedilo: »$\log_2 \dfrac{8\sqrt{2}}{\sqrt[3]{4}} = \dfrac{17}{6}$« -/
theorem primer1 :
    (8:ℝ) = 2 ^ (3:ℝ) ∧ √2 = (2:ℝ) ^ (1 / 2 : ℝ) ∧ (4:ℝ) ^ (1 / 3 : ℝ) = 2 ^ (2 / 3 : ℝ) ∧
    (3:ℝ) + 1 / 2 - 2 / 3 = 17 / 6 ∧ 8 * √2 / (4:ℝ) ^ (1 / 3 : ℝ) = 2 ^ (17 / 6 : ℝ) ∧
    Real.logb 2 (8 * √2 / (4:ℝ) ^ (1 / 3 : ℝ)) = 17 / 6 := by
  have e8 : (8:ℝ) = 2 ^ (3:ℝ) := by rw [rpow_nar _ _ 3 (by norm_num)]; norm_num
  have e2 : √2 = (2:ℝ) ^ (1 / 2 : ℝ) := Real.sqrt_eq_rpow 2
  have e4 : (4:ℝ) ^ (1 / 3 : ℝ) = 2 ^ (2 / 3 : ℝ) := by
    rw [show (4:ℝ) = 2 ^ (2:ℝ) by rw [rpow_nar _ _ 2 (by norm_num)]; norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  have e : 8 * √2 / (4:ℝ) ^ (1 / 3 : ℝ) = 2 ^ (17 / 6 : ℝ) := by
    rw [e8, e2, e4, ← Real.rpow_add (by norm_num), ← Real.rpow_sub (by norm_num)]; norm_num
  refine ⟨e8, e2, e4, by norm_num, e, ?_⟩
  rw [e, Real.logb_rpow (by norm_num) (by norm_num)]

/-- Primer 1, korak 3: ulomek 8√2/∛4 je 2^(17/6), log₂ pa od potence 2^r vrne eksponent r.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer1-ulomek
besedilo: »Ulomek je torej $2^{17/6}$, logaritem pa vrne eksponent.« -/
theorem primer1_ulomek : 8 * √2 / (4:ℝ) ^ (1 / 3 : ℝ) = 2 ^ (17 / 6 : ℝ) ∧ ∀ r : ℝ, Real.logb 2 ((2:ℝ) ^ r) = r :=
  ⟨primer1.2.2.2.2.1, fun _ => Real.logb_rpow (by norm_num) (by norm_num)⟩

/-- Primer 2: 4^x = (2^x)², 2^(x+1) = 2·2^x, zato je enačba (2^x)² − 6·2^x + 8 = 0; s² − 6s + 8 = (s − 2)(s − 4); iz
2^x = 2 je x = 1, iz 2^x = 4 je x = 2; preizkus 4 − 12 + 8 = 0 in 16 − 24 + 8 = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-koraki
besedilo: »Vse potence izrazimo z $2^x$: $\left(2^x\right)^2 - 6 \cdot 2^x + 8 = 0$. 2. Uvedemo $s = 2^x$ in dobimo kvadratno enačbo $s^2 - 6s + 8 = 0$, ki se razstavi v $(s - 2)(s - 4) = 0$. 3. Rešitvi sta $s_1 = 2$ in $s_2 = 4$; obe sta pozitivni, zato obe ustrezata pogoju $2^x > 0$. 4. Vrnemo se k $x$: iz $2^x = 2$ sledi $x = 1$, iz $2^x = 4$ sledi $x = 2$. 5. Preizkus: $4 - 12 + 8 = 0$ in $16 - 24 + 8 = 0$.« -/
theorem primer2_koraki (x : ℝ) :
    (4:ℝ) ^ x = ((2:ℝ) ^ x) ^ 2 ∧ (2:ℝ) ^ (x + 1) = 2 * 2 ^ x ∧
    ((4:ℝ) ^ x - 3 * 2 ^ (x + 1) + 8 = ((2:ℝ) ^ x) ^ 2 - 6 * 2 ^ x + 8) ∧
    (∀ s : ℝ, s ^ 2 - 6 * s + 8 = (s - 2) * (s - 4)) ∧ ((2:ℝ) ^ x = 2 ↔ x = 1) ∧ ((2:ℝ) ^ x = 4 ↔ x = 2) ∧
    (4:ℝ) - 12 + 8 = 0 ∧ (16:ℝ) - 24 + 8 = 0 := by
  have e4 : (4:ℝ) ^ x = ((2:ℝ) ^ x) ^ 2 := by
    rw [show (4:ℝ) = 2 ^ (2:ℝ) by rw [rpow_nar _ _ 2 (by norm_num)]; norm_num, ← Real.rpow_mul (by norm_num),
      ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
    congr 1; push_cast; ring
  have e2 : (2:ℝ) ^ (x + 1) = 2 * 2 ^ x := by rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring
  refine ⟨e4, e2, by rw [e4, e2]; ring, fun s => by ring, ?_, ?_, by norm_num, by norm_num⟩
  · rw [show ((2:ℝ) ^ x = 2) ↔ ((2:ℝ) ^ x = 2 ^ (1:ℝ)) by rw [Real.rpow_one]]
    exact (narasca 2 (by norm_num) x 1).1
  · rw [show (4:ℝ) = 2 ^ (2:ℝ) by rw [rpow_nar _ _ 2 (by norm_num)]; norm_num]
    exact (narasca 2 (by norm_num) x 2).1

/-- Primer 2, formule: 4^x = (2^x)², 2^(x+1) = 2·2^x, nova neznanka 2^x je pozitivna.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-formule
besedilo: »$4^x = \left(2^x\right)^2$, $\;2^{x+1} = 2 \cdot 2^x$, nova neznanka $s = 2^x > 0$« -/
theorem primer2_formule (x : ℝ) : (4:ℝ) ^ x = ((2:ℝ) ^ x) ^ 2 ∧ (2:ℝ) ^ (x + 1) = 2 * 2 ^ x ∧ (0:ℝ) < 2 ^ x :=
  ⟨(primer2_koraki x).1, (primer2_koraki x).2.1, by positivity⟩

/-- Primer 2, korak 1: enačba 4^x − 3·2^(x+1) + 8 = 0 je ista kot (2^x)² − 6·2^x + 8 = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-k1
besedilo: »Vse potence izrazimo z $2^x$: $\left(2^x\right)^2 - 6 \cdot 2^x + 8 = 0$.« -/
theorem primer2_k1 (x : ℝ) : (4:ℝ) ^ x - 3 * 2 ^ (x + 1) + 8 = 0 ↔ ((2:ℝ) ^ x) ^ 2 - 6 * 2 ^ x + 8 = 0 := by
  rw [(primer2_koraki x).2.2.1]

/-- Primer 2, korak 2: s = 2^x je enačba natanko s² − 6s + 8 = 0 oziroma (s − 2)(s − 4) = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-k2
besedilo: »Uvedemo $s = 2^x$ in dobimo kvadratno enačbo $s^2 - 6s + 8 = 0$, ki se razstavi v $(s - 2)(s - 4) = 0$.« -/
theorem primer2_k2 (x s : ℝ) (hs : s = 2 ^ x) : ((4:ℝ) ^ x - 3 * 2 ^ (x + 1) + 8 = 0 ↔ s ^ 2 - 6 * s + 8 = 0) ∧
    (s ^ 2 - 6 * s + 8 = 0 ↔ (s - 2) * (s - 4) = 0) := by
  refine ⟨by rw [primer2_k1, hs], by rw [show s ^ 2 - 6 * s + 8 = (s - 2) * (s - 4) by ring]⟩

/-- Primer 2, korak 4: 2^x = 2 ⟺ x = 1 in 2^x = 4 ⟺ x = 2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-k4
besedilo: »Vrnemo se k $x$: iz $2^x = 2$ sledi $x = 1$, iz $2^x = 4$ sledi $x = 2$.« -/
theorem primer2_k4 (x : ℝ) : ((2:ℝ) ^ x = 2 ↔ x = 1) ∧ ((2:ℝ) ^ x = 4 ↔ x = 2) :=
  ⟨(primer2_koraki x).2.2.2.2.1, (primer2_koraki x).2.2.2.2.2.1⟩

/-- Primer 2, korak 5: leva stran enačbe je pri x = 1 enaka 4 − 12 + 8 = 0, pri x = 2 pa 16 − 24 + 8 = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2-preizkus
besedilo: »Preizkus: $4 - 12 + 8 = 0$ in $16 - 24 + 8 = 0$.« -/
theorem primer2_preizkus :
    (4:ℝ) ^ (1:ℝ) - 3 * 2 ^ ((1:ℝ) + 1) + 8 = 4 - 12 + 8 ∧ (4:ℝ) - 12 + 8 = 0 ∧
    (4:ℝ) ^ (2:ℝ) - 3 * 2 ^ ((2:ℝ) + 1) + 8 = 16 - 24 + 8 ∧ (16:ℝ) - 24 + 8 = 0 := by
  refine ⟨?_, by norm_num, ?_, by norm_num⟩
  · rw [rpow_nar _ _ 1 (by norm_num), rpow_nar _ _ 2 (by norm_num)]; norm_num
  · rw [rpow_nar _ _ 2 (by norm_num), rpow_nar _ _ 3 (by norm_num)]; norm_num

/-- Primer 2 in Primer 4 (blok RACUN): s² − 6s + 8 = 0 ⟺ s = 2 ali s = 4; x² − 2x − 8 = 0 ⟺ x = −2 ali x = 4.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kvadratni
besedilo: »Rešitvi sta $s_1 = 2$ in $s_2 = 4$« -/
theorem kvadratni :
    (∀ s : ℝ, s ^ 2 - 6 * s + 8 = 0 ↔ s = 2 ∨ s = 4) ∧ (∀ x : ℝ, x ^ 2 - 2 * x - 8 = 0 ↔ x = -2 ∨ x = 4) := by
  refine ⟨fun s => ?_, fun x => ?_⟩
  · rw [show s ^ 2 - 6 * s + 8 = (s - 2) * (s - 4) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  · rw [show x ^ 2 - 2 * x - 8 = (x + 2) * (x - 4) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

/-- Primer 2: 4^x − 3·2^(x+1) + 8 = 0 ⟺ x = 1 ali x = 2 (obe rešitvi za s = 2^x > 0 sta pozitivni).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer2
besedilo: »Odgovor: rešitvi enačbe sta $x = 1$ in $x = 2$.« -/
theorem primer2 (x : ℝ) : (4:ℝ) ^ x - 3 * 2 ^ (x + 1) + 8 = 0 ↔ x = 1 ∨ x = 2 := by
  obtain ⟨_, _, e, f, g1, g2, _, _⟩ := primer2_koraki x
  rw [e, f, mul_eq_zero, sub_eq_zero, sub_eq_zero, g1, g2]

/-- Pomožna trditev: če je z(n + 1) = q·z(n), je z(n) = z(0)·qⁿ.
pomozno -/
theorem zap_q (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (n : ℕ) : z n = z 0 * q ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [h, ih, pow_succ]; ring

/-- Primer 3, model: če vsako uro ostane delež q, je z(n) = z₀·qⁿ; četrtina po 8 urah pomeni q⁸ = 1/4, desetina pa
q^t = 0,1.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-formula
besedilo: »$z(t) = z_0 \cdot q^t$, enačba $q^8 = \dfrac{1}{4}$, nato $q^t = 0{,}1$« -/
theorem primer3_formula (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (h0 : z 0 ≠ 0) :
    (∀ n, z n = z 0 * q ^ n) ∧ (z 8 = z 0 / 4 ↔ q ^ 8 = 1 / 4) ∧
    ∀ t : ℝ, (z 0 * q ^ t = 10 / 100 * z 0 ↔ q ^ t = 0.1) := by
  refine ⟨zap_q z q h, ?_, fun t => ?_⟩
  · rw [zap_q z q h 8, show z 0 / 4 = z 0 * (1 / 4) by ring, mul_right_inj' h0]
  · rw [show 10 / 100 * z 0 = z 0 * 0.1 by ring, mul_right_inj' h0]

/-- Primer 3, korak 1: po eni uri ostane delež q, po 8 urah delež q⁸; ker ostane četrtina, je q⁸ = 1/4.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-model
besedilo: »Model: po vsaki uri ostane delež $q$, po $8$ urah $q^8$. Zato velja enačba $q^8 = \frac{1}{4}$.« -/
theorem primer3_model (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (h0 : z 0 ≠ 0) (h8 : z 8 = z 0 / 4) :
    z 1 / z 0 = q ∧ z 8 / z 0 = q ^ 8 ∧ q ^ 8 = 1 / 4 := by
  refine ⟨by rw [h 0]; field_simp, by rw [zap_q z q h 8]; field_simp, (primer3_formula z q h h0).2.1.1 h8⟩

/-- Primer 3, koraka 1–3 (in blok RACUN): za q > 0 je q⁸ = 1/4 natanko pri q = ⁸√(1/4) = 2^(−1/4); q ≈ 0,8409,
ostane 84,09 %, izloči se 100 % − 84,09 % = 15,91 % ≈ 15,9 %.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-q
besedilo: »Ker je $q > 0$, je $q = \sqrt[8]{\frac{1}{4}} = \sqrt[8]{2^{-2}} = 2^{-1/4} \approx 0{,}8409$. Vsako uro torej ostane $84{,}09\,\%$ zdravila. 3. Izločeni del: $100\,\% - 84{,}09\,\% = 15{,}91\,\% \approx 15{,}9\,\%$.« -/
theorem primer3_q :
    (∀ q : ℝ, 0 < q → (q ^ 8 = 1 / 4 ↔ q = (1 / 4 : ℝ) ^ (1 / 8 : ℝ))) ∧
    (1 / 4 : ℝ) ^ (1 / 8 : ℝ) = 2 ^ (-1 / 4 : ℝ) ∧ |(1 / 4 : ℝ) ^ (1 / 8 : ℝ) - 0.8409| < 0.00005 ∧
    (100:ℝ) - 84.09 = 15.91 ∧ |100 - 100 * (1 / 4 : ℝ) ^ (1 / 8 : ℝ) - 15.9| < 0.05 := by
  have hq8 : ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ 8 = 1 / 4 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have hpos : 0 < (1 / 4 : ℝ) ^ (1 / 8 : ℝ) := by positivity
  have uniq : ∀ q : ℝ, 0 < q → (q ^ 8 = 1 / 4 ↔ q = (1 / 4 : ℝ) ^ (1 / 8 : ℝ)) := fun q hq => by
    constructor
    · intro h; exact (pow_left_inj₀ hq.le hpos.le (by norm_num)).mp (h.trans hq8.symm)
    · intro h; rw [h, hq8]
  have l : (0.84085 : ℝ) < (1 / 4 : ℝ) ^ (1 / 8 : ℝ) := by
    by_contra h; push Not at h
    have := pow_le_pow_left₀ hpos.le h 8; rw [hq8] at this; norm_num at this
  have u : (1 / 4 : ℝ) ^ (1 / 8 : ℝ) < 0.84095 := by
    by_contra h; push Not at h
    have := pow_le_pow_left₀ (by norm_num) h 8; rw [hq8] at this; norm_num at this
  refine ⟨uniq, ?_, by rw [abs_lt]; constructor <;> linarith, by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
  rw [show (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) by rw [Real.rpow_neg (by norm_num), rpow_nar _ _ 2 (by norm_num)]; norm_num,
    ← Real.rpow_mul (by norm_num)]
  norm_num

/-- Primer 3, korak 2: iz četrtine po 8 urah in q > 0 sledi q = ⁸√(1/4) = ⁸√(2⁻²) = 2^(−1/4) ≈ 0,8409; vsako uro
ostane ≈ 84,09 % zdravila.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-k2
besedilo: »Ker je $q > 0$, je $q = \sqrt[8]{\frac{1}{4}} = \sqrt[8]{2^{-2}} = 2^{-1/4} \approx 0{,}8409$. Vsako uro torej ostane $84{,}09\,\%$ zdravila.« -/
theorem primer3_k2 (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (h0 : z 0 ≠ 0) (h8 : z 8 = z 0 / 4) (hq : 0 < q) :
    q = (1 / 4 : ℝ) ^ (1 / 8 : ℝ) ∧ (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) ∧ q = 2 ^ (-1 / 4 : ℝ) ∧ |q - 0.8409| < 0.00005 ∧
    ∀ n, |100 * (z (n + 1) / z n) - 84.09| < 0.005 := by
  obtain ⟨u, e, b, -, -⟩ := primer3_q
  have e1 := (u q hq).1 (primer3_model z q h h0 h8).2.2
  have b1 : |q - 0.8409| < 0.00005 := by rw [e1]; exact b
  refine ⟨e1, ?_, e1.trans e, b1, fun n => ?_⟩
  · rw [Real.rpow_neg (by norm_num), rpow_nar _ _ 2 (by norm_num)]; norm_num
  · have hz : z n ≠ 0 := by rw [zap_q z q h n]; exact mul_ne_zero h0 (pow_pos hq n).ne'
    rw [h n, mul_div_cancel_right₀ _ hz]
    rw [abs_lt] at b1 ⊢; constructor <;> linarith [b1.1, b1.2]

/-- Primer 3, korak 3: 100 − 84,09 = 15,91; vsako uro se izloči ≈ 15,91 %, zaokroženo 15,9 % količine v krvi.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-k3
besedilo: »Izločeni del: $100\,\% - 84{,}09\,\% = 15{,}91\,\% \approx 15{,}9\,\%$.« -/
theorem primer3_k3 (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (h0 : z 0 ≠ 0) (h8 : z 8 = z 0 / 4) (hq : 0 < q) :
    (100:ℝ) - 84.09 = 15.91 ∧ ∀ n, |100 * ((z n - z (n + 1)) / z n) - 15.91| < 0.005 ∧
      |100 * ((z n - z (n + 1)) / z n) - 15.9| < 0.05 := by
  refine ⟨by norm_num, fun n => ?_⟩
  have b := (primer3_k2 z q h h0 h8 hq).2.2.2.2 n
  have hz : z n ≠ 0 := by rw [zap_q z q h n]; exact mul_ne_zero h0 (pow_pos hq n).ne'
  rw [sub_div, div_self hz]
  rw [abs_lt] at b; constructor <;> rw [abs_lt] <;> constructor <;> linarith [b.1, b.2]

/-- Primer 3, korak 4: za q > 0, q ≠ 1 je q^t = 0,1 ⟺ t·log q = log 0,1 ⟺ t = log 0,1/log q (desetiški logaritem).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-k4
besedilo: »Drugo vprašanje vodi do enačbe $q^t = 0{,}1$. Neznanka je v eksponentu, zato obe strani logaritmiramo. Iz $t \cdot \log q = \log 0{,}1$ sledi $t = \dfrac{\log 0{,}1}{\log q}$.« -/
theorem primer3_k4 (q t : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    (q ^ t = 0.1 ↔ t * Real.logb 10 q = Real.logb 10 0.1) ∧
    (t * Real.logb 10 q = Real.logb 10 0.1 ↔ t = Real.logb 10 0.1 / Real.logb 10 q) := by
  have l : Real.logb 10 q ≠ 0 :=
    div_ne_zero (Real.log_ne_zero_of_pos_of_ne_one hq h1) (Real.log_pos (by norm_num)).ne'
  refine ⟨?_, (eq_div_iff l).symm⟩
  rw [← Real.logb_rpow_eq_mul_logb_of_pos hq]
  exact ⟨fun h => by rw [h], fun h =>
    Real.logb_injOn_pos (by norm_num : (1:ℝ) < 10) (Real.rpow_pos_of_pos hq t) (by norm_num : (0:ℝ) < 0.1) h⟩

/-- Primer 3, koraki 4–5 (in blok RACUN): q^t = 0,1 ⟺ t·log q = log 0,1 ⟺ t = log 0,1 / log q; z nezaokroženim
q = ⁸√(1/4) je t ≈ 13,3 h (daljše od 8 ur).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-t
besedilo: »Neznanka je v eksponentu, zato obe strani logaritmiramo. Iz $t \cdot \log q = \log 0{,}1$ sledi $t = \dfrac{\log 0{,}1}{\log q}$. 5. Z nezaokroženim $q$ dobimo $t \approx 13{,}3\,\mathrm{h}$. Smisel: $10\,\%$ je manj kot četrtina, zato mora biti čas daljši od $8$ ur.« -/
theorem primer3_t :
    (∀ q t : ℝ, 0 < q → q ≠ 1 → (q ^ t = 0.1 ↔ t * Real.log q = Real.log 0.1) ∧
      (t * Real.log q = Real.log 0.1 ↔ t = Real.log 0.1 / Real.log q)) ∧
    ∀ t : ℝ, ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ t = 0.1 → |t - 13.3| < 0.05 ∧ 8 < t := by
  refine ⟨fun q t hq h1 => ?_, fun t ht => ?_⟩
  · refine ⟨?_, (eq_div_iff (Real.log_ne_zero_of_pos_of_ne_one hq h1)).symm⟩
    rw [← Real.log_rpow hq]
    exact ⟨fun h => by rw [h], fun h =>
      Real.log_injOn_pos (Real.rpow_pos_of_pos hq t) (by norm_num : (0:ℝ) < 0.1) h⟩
  · -- q^t = (1/2)^(t/4)
    have e : ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ t = (1 / 2 : ℝ) ^ (t / 4) := by
      rw [← Real.rpow_mul (by norm_num), show (1 / 4 : ℝ) = (1 / 2) ^ (2:ℝ) by
        rw [rpow_nar _ _ 2 (by norm_num)]; norm_num, ← Real.rpow_mul (by norm_num)]
      congr 1; ring
    rw [e] at ht
    have a := (rpow_vs (1 / 2) 0.1 (13.25 / 4) 16 53 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2
      (by norm_num)
    have b := (rpow_vs (1 / 2) 0.1 (10 / 3) 3 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1.2
      (by norm_num)
    rw [← ht] at a b
    have l := (pada (1 / 2) (by norm_num) (by norm_num) _ _).2.1 a
    have u := (pada (1 / 2) (by norm_num) (by norm_num) _ _).2.1 b
    rw [abs_lt]; exact ⟨⟨by linarith, by linarith⟩, by linarith⟩

/-- Primer 3, odgovor: iz četrtine po 8 urah sledi, da se vsako uro izloči ≈ 15,9 % zdravila, 10 % pa ga ostane po
t ≈ 13,3 h.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-odgovor
besedilo: »telo v eni uri izloči približno $15{,}9\,\%$ zdravila; $10\,\%$ ga ostane po približno $13{,}3$ urah.« -/
theorem primer3_odgovor (z : ℕ → ℝ) (q : ℝ) (h : ∀ n, z (n + 1) = q * z n) (h0 : z 0 ≠ 0) (h8 : z 8 = z 0 / 4)
    (hq : 0 < q) (t : ℝ) (ht : z 0 * q ^ t = 10 / 100 * z 0) :
    (∀ n, |100 * ((z n - z (n + 1)) / z n) - 15.9| < 0.05) ∧ |t - 13.3| < 0.05 := by
  refine ⟨fun n => ((primer3_k3 z q h h0 h8 hq).2 n).2, (primer3_t.2 t ?_).1⟩
  rw [← (primer3_k2 z q h h0 h8 hq).1]
  exact ((primer3_formula z q h h0).2.2 t).1 ht

/-- Pogoste napake (prezgodnje zaokroževanje, blok RACUN): z zaokroženim q ≈ 0,84 iz 0,84^t = 0,1 dobimo
t ≈ 13,2 h namesto 13,3 h.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-zaokrozeno
besedilo: »Če v Primeru 3 vzameš $q \approx 0{,}84$, dobiš $t \approx 13{,}2\,\mathrm{h}$« -/
theorem primer3_zaokrozeno : ∀ t : ℝ, (0.84 : ℝ) ^ t = 0.1 → |t - 13.2| < 0.05 := by
  intro t ht
  have a : (0.1 : ℝ) < 0.84 ^ ((66 : ℝ) / 5) :=
    ((rpow_vs 0.84 0.1 (66 / 5) 5 66 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2).mpr
      (by norm_num)
  have b : (0.84 : ℝ) ^ ((53 : ℝ) / 4) < 0.1 :=
    ((rpow_vs 0.84 0.1 (53 / 4) 4 53 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1).mpr
      (by norm_num)
  have l : 66 / 5 < t := (pada 0.84 (by norm_num) (by norm_num) (66 / 5) t).2.mp (by rw [ht]; exact a)
  have u : t < 53 / 4 := (pada 0.84 (by norm_num) (by norm_num) t (53 / 4)).2.mp (by rw [ht]; exact b)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3, korak 5 (in blok RACUN): t = log 0,1 / log q z nezaokroženim q = ⁸√(1/4) je ≈ 13,3, z zaokroženim
q = 0,84 pa ≈ 13,2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer3-vrednosti
besedilo: »Če v Primeru 3 vzameš $q \approx 0{,}84$, dobiš $t \approx 13{,}2\,\mathrm{h}$ namesto $13{,}3\,\mathrm{h}$.« -/
theorem primer3_vrednosti :
    |Real.log 0.1 / Real.log ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) - 13.3| < 0.05 ∧
    |Real.log 0.1 / Real.log 0.84 - 13.2| < 0.05 := by
  have hq8 : ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ 8 = 1 / 4 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have hq : 0 < (1 / 4 : ℝ) ^ (1 / 8 : ℝ) := by positivity
  have hq1 : (1 / 4 : ℝ) ^ (1 / 8 : ℝ) ≠ 1 := by intro h; rw [h] at hq8; norm_num at hq8
  obtain ⟨a1, a2⟩ := primer3_t.1 _ (Real.log 0.1 / Real.log ((1 / 4 : ℝ) ^ (1 / 8 : ℝ))) hq hq1
  obtain ⟨b1, b2⟩ := primer3_t.1 0.84 (Real.log 0.1 / Real.log 0.84) (by norm_num) (by norm_num)
  exact ⟨(primer3_t.2 _ (a1.mpr (a2.mpr rfl))).1, primer3_zaokrozeno _ (b1.mpr (b2.mpr rfl))⟩

/-- Pomožna trditev: za C > 0 je log₂ C = 3 natanko tedaj, ko je C = 8.
pomozno -/
theorem log2_3 (C : ℝ) (hC : 0 < C) : Real.logb 2 C = 3 ↔ C = 8 := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hC, rpow_nar _ _ 3 (by norm_num), eq_comm]; norm_num

/-- Primer 4, formuli: log_a A + log_a B = log_a(A·B) in log_a C = c ⟹ C = a^c (a > 0, a ≠ 1, A, B, C > 0).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer4-formuli
besedilo: »$\log_a A + \log_a B = \log_a (A \cdot B)$; $\;\log_a C = c \Rightarrow C = a^c$« -/
theorem primer4_formuli (a A B C c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) :
    Real.logb a A + Real.logb a B = Real.logb a (A * B) ∧ (Real.logb a C = c → C = a ^ c) :=
  ⟨(Real.logb_mul hA.ne' hB.ne').symm, fun h => ((Real.logb_eq_iff_rpow_eq ha ha1 hC).1 h).symm⟩

/-- Primer 4 (in Pogoste napake, Drugače: Bolj natančno, blok RACUN): pogoja x > 0 in x − 2 > 0 dasta x > 2;
log₂ x + log₂(x − 2) = log₂(x(x − 2)); x(x − 2) = 8 ⟺ x² − 2x − 8 = 0 ⟺ (x − 4)(x + 2) = 0 ⟺ x = 4 ali x = −2;
pogoju ustreza le x = 4 (preizkus log₂ 4 + log₂ 2 = 2 + 1 = 3); x(x − 2) > 0 velja tudi za x < 0, zato −2 izpolni
združeno enačbo, ne pa pogoja (tuja rešitev).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer4
besedilo: »$x^2 - 2x - 8 = (x - 4)(x + 2) = 0$ da $x = 4$ ali $x = -2$. Pogoju $x > 2$ ustreza le $x = 4$. Preizkus: $\log_2 4 + \log_2 2 = 2 + 1 = 3$.« -/
theorem primer4 :
    (∀ x : ℝ, 0 < x ∧ 0 < x - 2 ↔ 2 < x) ∧
    (∀ x : ℝ, 2 < x → Real.logb 2 x + Real.logb 2 (x - 2) = Real.logb 2 (x * (x - 2))) ∧
    (∀ x : ℝ, x * (x - 2) = 8 ↔ x ^ 2 - 2 * x - 8 = 0) ∧ (∀ x : ℝ, x ^ 2 - 2 * x - 8 = (x - 4) * (x + 2)) ∧
    (∀ x : ℝ, 2 < x → (Real.logb 2 x + Real.logb 2 (x - 2) = 3 ↔ x = 4)) ∧
    Real.logb 2 4 + Real.logb 2 2 = 2 + 1 ∧ (∀ x : ℝ, 0 < x * (x - 2) ↔ x < 0 ∨ 2 < x) ∧
    Real.logb 2 ((-2) * ((-2) - 2)) = 3 ∧ ¬ (2 < (-2 : ℝ)) := by
  have l4 : Real.logb 2 4 = 2 := by
    rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num), rpow_nar _ _ 2 (by norm_num)]; norm_num
  have comb : ∀ x : ℝ, 2 < x → Real.logb 2 x + Real.logb 2 (x - 2) = Real.logb 2 (x * (x - 2)) :=
    fun x hx => (Real.logb_mul (by linarith) (by linarith)).symm
  refine ⟨fun x => ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩, comb,
    fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => by ring, fun x hx => ?_,
    by rw [l4, Real.logb_self_eq_one (by norm_num)], fun x => ?_, ?_, by norm_num⟩
  · rw [comb x hx, log2_3 _ (by nlinarith)]
    exact ⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩
  · constructor
    · intro h; by_contra! c; nlinarith [mul_nonneg c.1 (sub_nonneg.2 c.2)]
    · rintro (h | h)
      · nlinarith [mul_pos_of_neg_of_neg h (by linarith : x - 2 < 0)]
      · exact mul_pos (by linarith) (by linarith)
  · rw [log2_3 _ (by norm_num)]; norm_num

/-! ## Pogoste napake, Povzetek, Ponovitev -/

/-- Primer 4, korak 1: x > 0 in x − 2 > 0 veljata hkrati natanko za x > 2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer4-pogoja
besedilo: »Pogoja: $x > 0$ in $x - 2 > 0$, skupaj $x > 2$.« -/
theorem primer4_pogoja (x : ℝ) : 0 < x ∧ 0 < x - 2 ↔ 2 < x := primer4.1 x

/-- Primer 4, korak 2: za x > 2 je enačba log₂ x + log₂(x − 2) = 3 ista kot log₂(x(x − 2)) = 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer4-zdruzimo
besedilo: »Logaritma združimo: $\log_2 \big(x(x - 2)\big) = 3$.« -/
theorem primer4_zdruzimo (x : ℝ) (hx : 2 < x) :
    Real.logb 2 x + Real.logb 2 (x - 2) = 3 ↔ Real.logb 2 (x * (x - 2)) = 3 := by rw [primer4.2.1 x hx]

/-- Primer 4, korak 3: za x > 2 je log₂(x(x − 2)) = 3 ⟺ x(x − 2) = 8 ⟺ x² − 2x − 8 = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#primer4-definicija
besedilo: »Po definiciji logaritma dobimo enačbo $x(x - 2) = 8$ oziroma $x^2 - 2x - 8 = 0$.« -/
theorem primer4_definicija (x : ℝ) (hx : 2 < x) : (Real.logb 2 (x * (x - 2)) = 3 ↔ x * (x - 2) = 8) ∧
    (x * (x - 2) = 8 ↔ x ^ 2 - 2 * x - 8 = 0) :=
  ⟨log2_3 _ (mul_pos (by linarith) (by linarith)), primer4.2.2.1 x⟩

/-- Pogoste napake in Preveri se 1: log₂(4 + 4) = log₂ 8 = 3, log₂ 4 + log₂ 4 = 2 + 2 = 4 (vsote pod logaritmom ne
razbiješ); ∛27 = 3 in 9^(1/2) = 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#vsota-pod-log
besedilo: »$\log_2 4 + \log_2 4 = 2 + 2 = 4$, ostali trije izrazi so enaki $3$.« -/
theorem vsota_pod_log :
    Real.logb 2 (4 + 4) = 3 ∧ Real.logb 2 4 + Real.logb 2 4 = 4 ∧ (27:ℝ) ^ (1 / 3 : ℝ) = 3 ∧
    (9:ℝ) ^ (1 / 2 : ℝ) = 3 := by
  have l4 : Real.logb 2 4 = 2 := by
    rw [show (4:ℝ) = 2 ^ (2:ℝ) by rw [rpow_nar _ _ 2 (by norm_num)]; norm_num,
      Real.logb_rpow (by norm_num) (by norm_num)]
  refine ⟨?_, by rw [l4]; norm_num, ?_, ?_⟩
  · rw [show (4 + 4 : ℝ) = 2 ^ (3:ℝ) by rw [rpow_nar _ _ 3 (by norm_num)]; norm_num,
      Real.logb_rpow (by norm_num) (by norm_num)]
  · rw [show (27:ℝ) = 3 ^ (3:ℝ) by rw [rpow_nar _ _ 3 (by norm_num)]; norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  · rw [show (9:ℝ) = 3 ^ (2:ℝ) by rw [rpow_nar _ _ 2 (by norm_num)]; norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num

/-- Povzetek in Ponovitev: za a > 0, a ≠ 1 in A, B > 0 je log_a(AB) = log_a A + log_a B.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#log-produkt
besedilo: »$\log_a (AB) = \log_a A + \log_a B$« -/
theorem log_produkt (a A B : ℝ) (_ha : 0 < a) (_ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) :
    Real.logb a (A * B) = Real.logb a A + Real.logb a B := Real.logb_mul hA.ne' hB.ne'

/-- Pogoste napake: log₂(4 + 4) = 3, log₂ 4 + log₂ 4 = 4; za produkt pravilo velja, log_a(A + B) pa je enak
log_a A + log_a B le v posebnem primeru A + B = AB.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#napaka-vsota
besedilo: »$\log_2 (4 + 4) = 3$, $\log_2 4 + \log_2 4 = 4$. Pravilo velja za produkt: $\log_a (AB) = \log_a A + \log_a B$. Vsote pod logaritmom ne razbiješ.« -/
theorem napaka_vsota (a A B : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) :
    Real.logb 2 (4 + 4) = 3 ∧ Real.logb 2 4 + Real.logb 2 4 = 4 ∧
    Real.logb a (A * B) = Real.logb a A + Real.logb a B ∧
    (Real.logb a (A + B) = Real.logb a A + Real.logb a B ↔ A + B = A * B) := by
  refine ⟨vsota_pod_log.1, vsota_pod_log.2.1, log_produkt a A B ha ha1 hA hB, ?_⟩
  rw [← log_produkt a A B ha ha1 hA hB, Real.logb, Real.logb,
    div_left_inj₀ (Real.log_ne_zero_of_pos_of_ne_one ha ha1)]
  exact Real.log_injOn_pos.eq_iff (add_pos hA hB) (mul_pos hA hB)

/-- Pogoste napake: združena enačba ima širše območje (x(x − 2) > 0 namesto x > 0 in x − 2 > 0); x = −2 jo reši, a
ne izpolni pogojev, zato je tuja rešitev.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#napaka-pogoji
besedilo: »Ko dva logaritma združiš v enega, se definicijsko območje razširi. Zato lahko dobiš tujo rešitev, kot $x = -2$ v Primeru 4.« -/
theorem napaka_pogoji : {x : ℝ | 0 < x ∧ 0 < x - 2} ⊂ {x : ℝ | 0 < x * (x - 2)} ∧
    (-2:ℝ) ∈ {x : ℝ | 0 < x * (x - 2)} ∧ Real.logb 2 ((-2:ℝ) * (-2 - 2)) = 3 ∧
    (-2:ℝ) ∉ {x : ℝ | 0 < x ∧ 0 < x - 2} := by
  have m : (-2:ℝ) ∈ {x : ℝ | 0 < x * (x - 2)} := by rw [Set.mem_ofPred_eq]; norm_num
  have n : (-2:ℝ) ∉ {x : ℝ | 0 < x ∧ 0 < x - 2} := by rw [Set.mem_ofPred_eq]; norm_num
  exact ⟨⟨fun x hx => mul_pos hx.1 hx.2, fun h => n (h m)⟩, m, primer4.2.2.2.2.2.2.2.1, n⟩

/-- Pogoste napake: če se od z₀ ≠ 0 izloči 20 %, ostane 0,8·z₀ (80 %), ne 0,2·z₀; faktor 0,2 bi pustil petino.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#napaka-faktor
besedilo: »»Vsako uro izloči $20\,\%$« ne pomeni $q = 0{,}2$, ampak $q = 0{,}8$: ostane $80\,\%$. S $q = 0{,}2$ bi po eni uri ostala petina.« -/
theorem napaka_faktor (z₀ z₁ : ℝ) (h0 : z₀ ≠ 0) (h : z₁ = z₀ - 20 / 100 * z₀) :
    z₁ = 0.8 * z₀ ∧ z₁ ≠ 0.2 * z₀ ∧ z₁ = 80 / 100 * z₀ ∧ 0.2 * z₀ = z₀ / 5 := by
  refine ⟨by rw [h]; ring, fun e => h0 ?_, by rw [h]; ring, by ring⟩
  rw [h] at e; linarith

/-- Pogoste napake, Povzetek in Ponovitev: upadanje za p % da faktor q = 1 − p/100 (za 20 % je q = 0,8, ne 0,2;
s q = 0,2 bi ostala petina); √(a² + b²) ni a + b (npr. √(3² + 4²) = 5 ≠ 7, za a, b > 0 je vedno manjši).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#odstotek-in-koren
besedilo: »»Vsako uro izloči $20\,\%$« ne pomeni $q = 0{,}2$, ampak $q = 0{,}8$: ostane $80\,\%$. S $q = 0{,}2$ bi po eni uri ostala petina. - **Koren vsote.** $\sqrt{a^2 + b^2}$ ni $a + b$.« -/
theorem odstotek_in_koren :
    (1:ℝ) - 20 / 100 = 0.8 ∧ (0.2 : ℝ) = 1 / 5 ∧ √((3:ℝ) ^ 2 + 4 ^ 2) = 5 ∧ (5:ℝ) ≠ 3 + 4 ∧
    ∀ a b : ℝ, 0 < a → 0 < b → √(a ^ 2 + b ^ 2) < a + b := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, fun a b ha hb => ?_⟩
  · rw [show (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [Real.sqrt_lt' (by linarith)]; nlinarith [mul_pos ha hb]

/-- Povzetek: od z₀ ≠ 0 po upadu za p % ostane q·z₀ natanko pri q = 1 − p/100.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#faktor-p
besedilo: »Odstotek upadanja $p$ da faktor $q = 1 - \frac{p}{100}$.« -/
theorem faktor_p (z₀ p q : ℝ) (h0 : z₀ ≠ 0) : q * z₀ = z₀ - p / 100 * z₀ ↔ q = 1 - p / 100 := by
  rw [show z₀ - p / 100 * z₀ = (1 - p / 100) * z₀ by ring, mul_left_inj' h0]

/-- Povzetek: »kdaj c₀·q^t doseže M« je enačba q^t = b z b = M/c₀, rešitev je logaritem t = log_q b.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kdaj
besedilo: »»Kdaj« vodi do enačbe $q^t = b$ in logaritma.« -/
theorem kdaj (c₀ q M t : ℝ) (hc : 0 < c₀) (hM : 0 < M) (hq : 0 < q) (hq1 : q ≠ 1) :
    (c₀ * q ^ t = M ↔ q ^ t = M / c₀) ∧ (q ^ t = M / c₀ ↔ t = Real.logb q (M / c₀)) := by
  refine ⟨by rw [eq_div_iff hc.ne', mul_comm], ?_⟩
  rw [← Real.logb_eq_iff_rpow_eq hq hq1 (div_pos hM hc), eq_comm]

/-- Povzetek: enačba A·a^(2x) + B·a^x + C = 0 je kvadratna enačba za s = a^x > 0; vsak s > 0 da natanko en x.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#nova-neznanka
besedilo: »Enačbo z $a^{2x}$ in $a^x$ prevedeš na kvadratno z novo neznanko $s = a^x > 0$.« -/
theorem nova_neznanka (a A B C : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    (∀ x : ℝ, A * a ^ (2 * x) + B * a ^ x + C = 0 ↔ ∃ s, s = a ^ x ∧ 0 < s ∧ A * s ^ 2 + B * s + C = 0) ∧
    ∀ s : ℝ, 0 < s → ∃! x : ℝ, a ^ x = s := by
  refine ⟨fun x => ?_, fun s hs => ⟨Real.logb a s, Real.rpow_logb ha ha1 hs, fun y hy => ?_⟩⟩
  · have e : a ^ (2 * x) = (a ^ x) ^ 2 := by rw [mul_comm, Real.rpow_mul ha.le]; norm_num
    rw [e]
    exact ⟨fun h => ⟨_, rfl, Real.rpow_pos_of_pos ha x, h⟩, by rintro ⟨s, rfl, -, h⟩; exact h⟩
  · exact ((Real.logb_eq_iff_rpow_eq ha ha1 hs).2 hy).symm

/-- Ponovitev: če količina na vsako enoto časa upade za p %, je po n enotah c₀·qⁿ, q = 1 − p/100.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#upadanje
besedilo: »upadanje za $p\,\%$ na enoto časa: $c_0 \cdot q^t$, $\;q = 1 - \frac{p}{100}$« -/
theorem upadanje (c : ℕ → ℝ) (p : ℝ) (h : ∀ n, c (n + 1) = c n - p / 100 * c n) (n : ℕ) :
    c n = c 0 * (1 - p / 100) ^ n := zap_q c _ (fun n => by rw [h]; ring) n

/-- Ponovitev: iz q^t = b (q > 0) sledi t·log q = log b (desetiški logaritem).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#logaritmiranje
besedilo: »$q^t = b \Rightarrow t \cdot \log q = \log b$« -/
theorem logaritmiranje (q t b : ℝ) (hq : 0 < q) (h : q ^ t = b) : t * Real.logb 10 q = Real.logb 10 b := by
  rw [← h, Real.logb_rpow_eq_mul_logb_of_pos hq]

/-- Ponovitev: a^(2x) = (a^x)², s = a^x pa zavzame natanko vse pozitivne vrednosti (a > 0, a ≠ 1).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#neznanka-s
besedilo: »$a^{2x}$ in $a^x$: nova neznanka $s = a^x > 0$« -/
theorem neznanka_s (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    (∀ x : ℝ, a ^ (2 * x) = (a ^ x) ^ 2) ∧ range (fun x : ℝ => a ^ x) = Ioi 0 := by
  refine ⟨fun x => by rw [mul_comm, Real.rpow_mul ha.le]; norm_num, ?_⟩
  ext y; exact ⟨by rintro ⟨x, rfl⟩; exact Real.rpow_pos_of_pos ha x, fun hy => ⟨_, Real.rpow_logb ha ha1 hy⟩⟩

/-- Pazi na: logaritem vsote ni vsota logaritmov (protiprimer 4 + 4), za produkt pa pravilo velja.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#pazi-vsota
besedilo: »Vsote pod logaritmom ne razbiješ; pravilo velja za produkt.« -/
theorem pazi_vsota (a A B : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) :
    Real.logb 2 (4 + 4) ≠ Real.logb 2 4 + Real.logb 2 4 ∧ Real.logb a (A * B) = Real.logb a A + Real.logb a B :=
  ⟨by rw [vsota_pod_log.1, vsota_pod_log.2.1]; norm_num, log_produkt a A B ha ha1 hA hB⟩

/-- Pazi na: če se izloči 20 % količine z₀ ≠ 0, je faktor q = 0,8 (in ne 0,2).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#pazi-faktor
besedilo: »»Izloči $20\,\%$« pomeni $q = 0{,}8$, ne $0{,}2$.« -/
theorem pazi_faktor (z₀ q : ℝ) (h0 : z₀ ≠ 0) :
    (q * z₀ = z₀ - 20 / 100 * z₀ ↔ q = 0.8) ∧ 0.2 * z₀ ≠ z₀ - 20 / 100 * z₀ := by
  rw [ne_eq, faktor_p z₀ 20 q h0, faktor_p z₀ 20 0.2 h0]; norm_num

/-- Povzetek in Ponovitev: ⁿ√(aᵐ) = a^(m/n) (a ≥ 0); q^t = b ⟹ t·log q = log b (q, b > 0); log_a(AB) =
log_a A + log_a B (A, B > 0; zveza velja za vsako osnovo b, ker je v Leanu log_b x = log x / log b, lekcija pa
jo uporablja za b > 0, b ≠ 1); s = a^x > 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#povzetek
besedilo: »$q^t = b \Rightarrow t \cdot \log q = \log b$ (na pamet) - $\sqrt[n]{a^m} = a^{m/n}$ (na pamet) - $\log_a (AB) = \log_a A + \log_a B$ (na pamet) - $a^{2x}$ in $a^x$: nova neznanka $s = a^x > 0$« -/
theorem povzetek (a : ℝ) (ha : 0 ≤ a) (m n : ℕ) (_hn : n ≠ 0) :
    ((a ^ m) ^ (1 / (n : ℝ)) = a ^ ((m : ℝ) / n)) ∧
    (∀ q t : ℝ, 0 < q → Real.log (q ^ t) = t * Real.log q) ∧
    (∀ b A B : ℝ, 0 < A → 0 < B → Real.logb b (A * B) = Real.logb b A + Real.logb b B) ∧
    (∀ c x : ℝ, 0 < c → 0 < c ^ x) := by
  refine ⟨?_, fun q t hq => Real.log_rpow hq t, fun b A B hA hB => Real.logb_mul hA.ne' hB.ne',
    fun c x hc => Real.rpow_pos_of_pos hc x⟩
  rw [← Real.rpow_natCast, ← Real.rpow_mul ha, mul_one_div]

/-! ## Za maturo -/

/-- Naloga 1: f(x) = log₃(x + 1) − 2 je log₃ x, premaknjen za 1 v levo in 2 navzdol; definiran je za x + 1 > 0,
torej x > −1 (asimptota x = −1); ničla: log₃(x + 1) = 2 ⟺ x + 1 = 3² = 9 ⟺ x = 8; f(0) = log₃ 1 − 2 = −2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga1
besedilo: »Graf funkcije $\log_3 x$ je premaknjen za $1$ v levo in za $2$ navzdol, zato je asimptota $x = -1$. 2. Ničla: $\log_3 (x + 1) = 2$ da $x + 1 = 3^2 = 9$, torej $x = 8$; pogoj $x > -1$ velja. 3. Presečišče z osjo $y$: $f(0) = \log_3 1 - 2 = -2$, točka $(0, -2)$.« -/
theorem naloga1 :
    (∀ x : ℝ, Real.logb 3 (x + 1) - 2 = Real.logb 3 (x - (-1)) + (-2)) ∧ (∀ x : ℝ, 0 < x + 1 ↔ -1 < x) ∧
    (∀ x : ℝ, -1 < x → (Real.logb 3 (x + 1) - 2 = 0 ↔ x = 8)) ∧
    Real.logb 3 ((0:ℝ) + 1) - 2 = Real.logb 3 1 - 2 ∧ Real.logb 3 1 - 2 = -2 := by
  refine ⟨fun x => by rw [sub_neg_eq_add]; ring, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x hx => ?_,
    by norm_num, by rw [Real.logb_one]; norm_num⟩
  rw [sub_eq_zero, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by linarith),
    rpow_nar _ _ 2 (by norm_num)]
  constructor
  · intro h; norm_num at h; linarith
  · intro h; rw [h]; norm_num

open Filter Topology in
/-- Naloga 1 (asimptota x = −1): ko gre x z desne proti −1, gre log₃(x + 1) − 2 proti −∞.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga1-asimptota
besedilo: »zato je asimptota $x = -1$« -/
theorem naloga1_asimptota : Tendsto (fun x : ℝ => Real.logb 3 (x + 1) - 2) (𝓝[>] (-1)) atBot := by
  have h1 : Tendsto (fun x : ℝ => x + 1) (𝓝[>] (-1)) (𝓝[>] 0) := by
    have c : Tendsto (fun x : ℝ => x + 1) (𝓝 (-1)) (𝓝 0) :=
      (by fun_prop : Continuous fun x : ℝ => x + 1).tendsto' (-1) 0 (by norm_num)
    refine tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _ (c.mono_left nhdsWithin_le_nhds) ?_
    · filter_upwards [self_mem_nhdsWithin] with x hx; simp only [mem_Ioi] at hx ⊢; linarith
  have h2 := (Real.tendsto_log_nhdsGT_zero.comp h1).atBot_div_const (Real.log_pos (by norm_num : (1:ℝ) < 3))
  have h3 := tendsto_atBot_add_const_right _ (-2) h2
  simpa [Real.logb, sub_eq_add_neg] using h3

/-- Naloga 1, korak 2: pri pogoju x > −1 je log₃(x + 1) = 2 ⟺ x + 1 = 3² = 9 ⟺ x = 8, ničla 8 pogoju ustreza.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga1-nicla
besedilo: »Ničla: $\log_3 (x + 1) = 2$ da $x + 1 = 3^2 = 9$, torej $x = 8$; pogoj $x > -1$ velja.« -/
theorem naloga1_nicla (x : ℝ) (hx : -1 < x) : (Real.logb 3 (x + 1) - 2 = 0 ↔ Real.logb 3 (x + 1) = 2) ∧
    (Real.logb 3 (x + 1) = 2 ↔ x + 1 = 3 ^ 2) ∧ (3:ℝ) ^ 2 = 9 ∧ (x + 1 = 3 ^ 2 ↔ x = 8) ∧ (-1:ℝ) < 8 := by
  refine ⟨sub_eq_zero, ?_, by norm_num, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by linarith), rpow_nar _ _ 2 (by norm_num), eq_comm]

/-- Naloga 1, korak 3: f(0) = log₃ 1 − 2 = −2; točka (0, y) leži na grafu funkcije f natanko pri y = −2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga1-os-y
besedilo: »Presečišče z osjo $y$: $f(0) = \log_3 1 - 2 = -2$, točka $(0, -2)$.« -/
theorem naloga1_os_y (y : ℝ) : Real.logb 3 ((0:ℝ) + 1) - 2 = Real.logb 3 1 - 2 ∧ Real.logb 3 1 - 2 = -2 ∧
    ((0, y) ∈ {T : ℝ × ℝ | T.2 = Real.logb 3 (T.1 + 1) - 2} ↔ (0, y) = ((0, -2) : ℝ × ℝ)) := by
  have h : Real.logb 3 1 - 2 = -2 := by rw [Real.logb_one]; norm_num
  refine ⟨by norm_num, h, ?_⟩
  simp only [Set.mem_ofPred_eq, zero_add, h, Prod.mk.injEq, true_and]

open Filter Topology in
/-- Naloga 1, odgovor: asimptota x = −1 (f gre proti −∞, ko gre x z desne proti −1), edina ničla x = 8, f(0) = −2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga1-odgovor
besedilo: »asimptota $x = -1$, ničla $x = 8$, presečišče z osjo $y$ je $(0, -2)$.« -/
theorem naloga1_odgovor : Tendsto (fun x : ℝ => Real.logb 3 (x + 1) - 2) (𝓝[>] (-1)) atBot ∧
    {x : ℝ | -1 < x ∧ Real.logb 3 (x + 1) - 2 = 0} = {8} ∧ Real.logb 3 ((0:ℝ) + 1) - 2 = -2 := by
  refine ⟨naloga1_asimptota, ?_, by rw [naloga1.2.2.2.1, naloga1.2.2.2.2]⟩
  ext x; rw [Set.mem_ofPred_eq, mem_singleton_iff]
  exact ⟨fun h => (naloga1.2.2.1 x h.1).1 h.2, fun h => by
    have h1 : -1 < x := by rw [h]; norm_num
    exact ⟨h1, (naloga1.2.2.1 x h1).2 h⟩⟩

/-- Pomožna trditev (ravnina ℂ): razdalja točk z razliko a + bi je √(a² + b²).
pomozno -/
theorem razd (z w : ℂ) (a b : ℝ) (h : z - w = a + b * Complex.I) : dist z w = √(a ^ 2 + b ^ 2) := by
  rw [dist_eq_norm, h, Complex.norm_def, Complex.normSq_apply]; simp; ring_nf
/-- Pomožna trditev (ravnina ℂ): če je skalarni produkt vektorjev BA→ = a + bi in BC→ = c + di enak 0, je
∠ABC = 90°.
pomozno -/
theorem pravi (A B C : ℂ) (a b c d : ℝ) (h1 : A - B = a + b * Complex.I) (h2 : C - B = c + d * Complex.I)
    (h : a * c + b * d = 0) : EuclideanGeometry.angle A B C = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub,
    vsub_eq_sub, h1, h2]
  simp [Complex.inner]; linarith

/-- Naloga 2 a) (in blok RACUN): tan α = 0,45/6 = 0,075 in α = arctan 0,075 ≈ 4,29°.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-a
besedilo: »zato $\tan \alpha = \frac{0{,}45}{6} = 0{,}075$ in $\alpha \approx 4{,}29^\circ$.« -/
theorem naloga2_a :
    (0.45 : ℝ) / 6 = 0.075 ∧ |Real.arctan 0.075 * 180 / π - 4.29| < 0.005 := by
  refine ⟨by norm_num, ?_⟩
  obtain ⟨s1, s2⟩ := sin_meja 4.285 0.0747176 0.0747177 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 4.285 0.997204 0.997205 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨s3, s4⟩ := sin_meja 4.295 0.0748917 0.0748918 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c3, c4⟩ := cos_meja 4.295 0.997191 0.997192 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l, u⟩ := arctan_stopinj 0.075 4.285 4.295 (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
  rw [abs_lt]; constructor <;> linarith

/-- Naloga 2 b), c) (in blok RACUN): d = √(6² + 0,45²) = √36,2025 ≈ 6,02 m; steber: podobni trikotnik s
koeficientom 2/6 = 1/3, višina h/2 = 0,45/6 ⟺ h = 0,45/3 = 0,45·2/6 = 0,15 m.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-bc
besedilo: »$d = \sqrt{6^2 + 0{,}45^2} = \sqrt{36{,}2025} \approx 6{,}02\,\mathrm{m}$. 3. c) Steber, klančina in tla tvorijo trikotnik, podoben celemu (skupen kot $\alpha$, oba pravokotna). Koeficient podobnosti je $\frac{2}{6} = \frac{1}{3}$, zato je steber visok $\frac{0{,}45}{3} = 0{,}15\,\mathrm{m}$.« -/
theorem naloga2_bc :
    (6:ℝ) ^ 2 + 0.45 ^ 2 = 36.2025 ∧ |√(36.2025 : ℝ) - 6.02| < 0.005 ∧ (2:ℝ) / 6 = 1 / 3 ∧
    (∀ h : ℝ, h / 2 = 0.45 / 6 ↔ h = 0.15) ∧ (0.45 : ℝ) / 3 = 0.15 ∧ (0.45 : ℝ) * 2 / 6 = 0.15 := by
  have s1 : (6.015 : ℝ) < √36.2025 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √(36.2025 : ℝ) < 6.025 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith, by norm_num,
    fun h => ⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩, by norm_num, by norm_num⟩

/-- Naloga 2 (geometrija klančine v ℂ: spodnji konec A = 0, vznožje B = 6, vrh T = 6 + 0,45i): pravi kot pri B, zato
po definiciji tan α = tan ∠BAT = |TB|/|AB| = 0,45/6; klančina je hipotenuza |AT| = √(6² + 0,45²); vrh stebra
Q = 2 + 0,15i = ⅓·T leži na klančini, steber PQ (P = 2) je navpičen (pravi kot pri P), trikotnik APQ ima isti kot α
pri A (podobnost s koeficientom 1/3) in steber meri |PQ| = 0,15 m.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-geometrija
besedilo: »Višina in vodoravna razdalja sta kateti, zato $\tan \alpha = \frac{0{,}45}{6} = 0{,}075$ in $\alpha \approx 4{,}29^\circ$. 2. b) Klančina je hipotenuza: $d = \sqrt{6^2 + 0{,}45^2} = \sqrt{36{,}2025} \approx 6{,}02\,\mathrm{m}$. 3. c) Steber, klančina in tla tvorijo trikotnik, podoben celemu (skupen kot $\alpha$, oba pravokotna). Koeficient podobnosti je $\frac{2}{6} = \frac{1}{3}$, zato je steber visok $\frac{0{,}45}{3} = 0{,}15\,\mathrm{m}$.« -/
theorem naloga2_geometrija :
    EuclideanGeometry.angle (6 + 0.45 * Complex.I) (6:ℂ) 0 = π / 2 ∧
    Real.tan (EuclideanGeometry.angle (6:ℂ) 0 (6 + 0.45 * Complex.I)) = 0.45 / 6 ∧
    dist (0:ℂ) (6 + 0.45 * Complex.I) = √(6 ^ 2 + 0.45 ^ 2) ∧
    (2 + 0.15 * Complex.I : ℂ) = ((1 / 3 : ℝ) : ℂ) * (6 + 0.45 * Complex.I) ∧
    EuclideanGeometry.angle (2 + 0.15 * Complex.I) (2:ℂ) 0 = π / 2 ∧
    EuclideanGeometry.angle (2:ℂ) 0 (2 + 0.15 * Complex.I) = EuclideanGeometry.angle (6:ℂ) 0 (6 + 0.45 * Complex.I) ∧
    dist (2 + 0.15 * Complex.I) (2:ℂ) = 0.15 := by
  have r1 := pravi (6 + 0.45 * Complex.I) 6 0 0 0.45 (-6) 0 (by push_cast; ring) (by push_cast; ring) (by norm_num)
  have dTB : dist (6 + 0.45 * Complex.I) (6:ℂ) = 0.45 := by
    rw [razd _ _ 0 0.45 (by push_cast; ring)]; norm_num [show (0.2025:ℝ) = 0.45 ^ 2 by norm_num]
  have dAB : dist (0:ℂ) 6 = 6 := by
    rw [razd _ _ (-6) 0 (by push_cast; ring)]; norm_num [show (36:ℝ) = 6 ^ 2 by norm_num]
  have t := EuclideanGeometry.tan_angle_of_angle_eq_pi_div_two r1
  refine ⟨r1, by rw [t, dTB, dAB], by rw [razd _ _ (-6) (-0.45) (by push_cast; ring)]; norm_num, by push_cast; ring,
    pravi _ _ _ 0 0.15 (-2) 0 (by push_cast; ring) (by push_cast; ring) (by norm_num), ?_,
    by rw [razd _ _ 0 0.15 (by push_cast; ring)]; norm_num [show (0.0225:ℝ) = 0.15 ^ 2 by norm_num]⟩
  rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
    show (2:ℂ) - 0 = (1 / 3 : ℝ) • ((6:ℂ) - 0) by rw [Complex.real_smul]; push_cast; ring,
    show (2 + 0.15 * Complex.I : ℂ) - 0 = (1 / 3 : ℝ) • ((6 + 0.45 * Complex.I : ℂ) - 0) by
      rw [Complex.real_smul]; push_cast; ring,
    InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num : (0:ℝ) < 1 / 3),
    InnerProductGeometry.angle_smul_right_of_pos _ _ (by norm_num : (0:ℝ) < 1 / 3)]

/-- Naloga 2 b): klančina od 0 do 6 + 0,45i je hipotenuza, dolga √(6² + 0,45²) = √36,2025 ≈ 6,02 m.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-b
besedilo: »b) Klančina je hipotenuza: $d = \sqrt{6^2 + 0{,}45^2} = \sqrt{36{,}2025} \approx 6{,}02\,\mathrm{m}$.« -/
theorem naloga2_b : EuclideanGeometry.angle (6 + 0.45 * Complex.I) (6:ℂ) 0 = π / 2 ∧
    dist (0:ℂ) (6 + 0.45 * Complex.I) = √(6 ^ 2 + 0.45 ^ 2) ∧ √((6:ℝ) ^ 2 + 0.45 ^ 2) = √36.2025 ∧
    |dist (0:ℂ) (6 + 0.45 * Complex.I) - 6.02| < 0.005 := by
  obtain ⟨g1, -, g3, -⟩ := naloga2_geometrija
  refine ⟨g1, g3, by rw [naloga2_bc.1], ?_⟩
  rw [g3, naloga2_bc.1]; exact naloga2_bc.2.1

/-- Naloga 2 c): vrh stebra 2 + hi leži na klančini (daljica od 0 do 6 + 0,45i). Trikotnik iz tal, stebra in klančine je
podoben celemu (skupen kot pri 0, prava kota pri stebru in vznožju) s koeficientom 2/6 = 1/3, zato je h = 0,45/3 = 0,15.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-c
besedilo: »c) Steber, klančina in tla tvorijo trikotnik, podoben celemu (skupen kot $\alpha$, oba pravokotna). Koeficient podobnosti je $\frac{2}{6} = \frac{1}{3}$, zato je steber visok $\frac{0{,}45}{3} = 0{,}15\,\mathrm{m}$.« -/
theorem naloga2_c (h : ℝ) (hQ : (2 + h * Complex.I : ℂ) ∈ segment ℝ (0:ℂ) (6 + 0.45 * Complex.I)) :
    h = 0.45 / 3 ∧ (0.45 / 3 : ℝ) = 0.15 ∧ dist (0:ℂ) 2 / dist (0:ℂ) 6 = 2 / 6 ∧ (2 / 6 : ℝ) = 1 / 3 ∧
    EuclideanGeometry.angle (2 + h * Complex.I) (2:ℂ) 0 = π / 2 ∧
    EuclideanGeometry.angle (6 + 0.45 * Complex.I) (6:ℂ) 0 = π / 2 ∧
    EuclideanGeometry.angle (2:ℂ) 0 (2 + h * Complex.I) = EuclideanGeometry.angle (6:ℂ) 0 (6 + 0.45 * Complex.I) ∧
    Similar ![(0:ℂ), 2, 2 + h * Complex.I] ![(0:ℂ), 6, 6 + 0.45 * Complex.I] := by
  obtain ⟨a, b, -, -, -, e⟩ := hQ
  have e1 := congrArg Complex.re e
  have e2 := congrArg Complex.im e
  have hh : h = 0.15 := by norm_num at e1 e2; linarith
  subst hh
  obtain ⟨g1, -, -, g4, g5, g6, -⟩ := naloga2_geometrija
  push_cast
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by simpa using g5, g1, by simpa using g6, ?_⟩
  refine similar_iff_exists_dist_eq.2 ⟨1 / 3, by norm_num, fun i j => ?_⟩
  have v : ∀ i, ![(0:ℂ), 2, 2 + (0.15:ℂ) * Complex.I] i = (1 / 3 : ℝ) • ![(0:ℂ), 6, 6 + 0.45 * Complex.I] i := by
    intro i; fin_cases i <;> simp [Complex.real_smul] <;> ring
  rw [v, v, dist_smul₀]; norm_num

/-- Naloga 2, odgovor: kot ob vznožju 0 je v stopinjah ≈ 4,29, klančina (hipotenuza) ≈ 6,02 m, steber 0,15 m.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga2-odgovor
besedilo: »naklonski kot je približno $4{,}29^\circ$, klančina je dolga približno $6{,}02\,\mathrm{m}$, steber je visok $0{,}15\,\mathrm{m}$.« -/
theorem naloga2_odgovor :
    |EuclideanGeometry.angle (6:ℂ) 0 (6 + 0.45 * Complex.I) * 180 / π - 4.29| < 0.005 ∧
    |dist (0:ℂ) (6 + 0.45 * Complex.I) - 6.02| < 0.005 ∧
    ∀ h : ℝ, (2 + h * Complex.I : ℂ) ∈ segment ℝ (0:ℂ) (6 + 0.45 * Complex.I) → h = 0.15 := by
  refine ⟨?_, naloga2_b.2.2.2, fun h hQ => by rw [(naloga2_c h hQ).1]; norm_num⟩
  obtain ⟨g1, g2, -⟩ := naloga2_geometrija
  have p := Real.pi_pos
  have lt : EuclideanGeometry.angle (6:ℂ) 0 (6 + 0.45 * Complex.I) < π / 2 := by
    refine EuclideanGeometry.angle_lt_pi_div_two_of_angle_eq_pi_div_two g1 ?_
    intro h; norm_num at h
  rw [← Real.arctan_tan (by linarith [EuclideanGeometry.angle_nonneg (6:ℂ) 0 (6 + 0.45 * Complex.I)]) lt, g2,
    naloga2_a.1]
  exact naloga2_a.2

/-- Naloga 3 a), b): −x² + 2x + 8 = −(x − 4)(x + 2), ničli −2 in 4; abscisa temena p = −2/(2·(−1)) = 1,
q = f(1) = 9 je največja vrednost; f(x) ≥ 0 ⟺ x ∈ [−2, 4].
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-ab
besedilo: »$-x^2 + 2x + 8 = -(x - 4)(x + 2)$, ničli sta $x_1 = -2$ in $x_2 = 4$. Abscisa temena je $p = -\frac{2}{2 \cdot (-1)} = 1$, $q = f(1) = 9$, teme $T(1, 9)$. 2. b) Parabola je obrnjena navzdol, nad osjo $x$ je med ničlama: $x \in [-2, 4]$.« -/
theorem naloga3_ab :
    (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = -(x - 4) * (x + 2)) ∧
    (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = 0 ↔ x = -2 ∨ x = 4) ∧ -(2:ℝ) / (2 * (-1)) = 1 ∧
    -(1:ℝ) ^ 2 + 2 * 1 + 8 = 9 ∧ (∀ x : ℝ, -x ^ 2 + 2 * x + 8 ≤ 9) ∧
    (∀ x : ℝ, 0 ≤ -x ^ 2 + 2 * x + 8 ↔ x ∈ Icc (-2) 4) := by
  refine ⟨fun x => by ring, fun x => ?_, by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 1)],
    fun x => ?_⟩
  · rw [show -x ^ 2 + 2 * x + 8 = -((x + 2) * (x - 4)) by ring, neg_eq_zero, mul_eq_zero, sub_eq_zero,
      add_eq_zero_iff_eq_neg]
  · rw [mem_Icc]
    refine ⟨fun h => ⟨?_, ?_⟩, fun h => by nlinarith [mul_nonneg (neg_le_iff_add_nonneg.1 h.1) (sub_nonneg.2 h.2)]⟩ <;>
      by_contra! <;> nlinarith

/-- Naloga 3 c), d) (in blok RACUN): D_h = (−2, 4) (pod logaritmom strogo pozitivno); na D_h je h(x) = 3 ⟺ f(x) = 8
⟺ x(2 − x) = 0 ⟺ x = 0 ali x = 2, obe sta v D_h.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-cd
besedilo: »Pod logaritmom mora biti strogo pozitivno število, zato $D_h = (-2, 4)$. 4. d) $\log_2 f(x) = 3$ da $f(x) = 8$, torej $-x^2 + 2x = 0$ oziroma $x(2 - x) = 0$. 5. d) Rešitvi $x = 0$ in $x = 2$ ležita v $D_h$, zato obe veljata.« -/
theorem naloga3_cd :
    (∀ x : ℝ, 0 < -x ^ 2 + 2 * x + 8 ↔ x ∈ Ioo (-2) 4) ∧
    (∀ x : ℝ, x ∈ Ioo (-2) 4 → (Real.logb 2 (-x ^ 2 + 2 * x + 8) = 3 ↔ -x ^ 2 + 2 * x + 8 = 8)) ∧
    (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = 8 ↔ x * (2 - x) = 0) ∧ (∀ x : ℝ, x * (2 - x) = 0 ↔ x = 0 ∨ x = 2) ∧
    (0:ℝ) ∈ Ioo (-2) 4 ∧ (2:ℝ) ∈ Ioo (-2) 4 := by
  have dom : ∀ x : ℝ, 0 < -x ^ 2 + 2 * x + 8 ↔ x ∈ Ioo (-2) 4 := fun x => by
    rw [mem_Ioo]
    refine ⟨fun h => ⟨?_, ?_⟩, fun h => by nlinarith [mul_pos (neg_lt_iff_pos_add.1 h.1) (sub_pos.2 h.2)]⟩ <;>
      by_contra! <;> nlinarith
  refine ⟨dom, fun x hx => log2_3 _ ((dom x).2 hx), fun x => ⟨fun h => by linarith, fun h => by linarith⟩,
    fun x => by rw [mul_eq_zero, sub_eq_zero, eq_comm (a := (2:ℝ))], by norm_num, by norm_num⟩

/-- Naloga 3 e): log₂ strogo narašča, zato je h največja pri x = 1, kjer je f največja: na D_h je
h(x) ≤ h(1) = log₂ 9 = 2·log₂ 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-e
besedilo: »Funkcija $\log_2$ strogo narašča, zato je $h$ največja tam, kjer je $f$ največja, v temenu pri $x = 1$. 7. e) $h(1) = \log_2 9 = 2 \log_2 3$.« -/
theorem naloga3_e :
    (∀ x : ℝ, x ∈ Ioo (-2) 4 → Real.logb 2 (-x ^ 2 + 2 * x + 8) ≤ Real.logb 2 9) ∧
    Real.logb 2 (-(1:ℝ) ^ 2 + 2 * 1 + 8) = Real.logb 2 9 ∧ Real.logb 2 9 = 2 * Real.logb 2 3 := by
  refine ⟨fun x hx => ?_, by norm_num, ?_⟩
  · have hp : 0 < -x ^ 2 + 2 * x + 8 := by
      rw [mem_Ioo] at hx
      nlinarith [mul_pos (by linarith [hx.1] : (0:ℝ) < x + 2) (by linarith [hx.2] : (0:ℝ) < 4 - x)]
    exact Real.logb_le_logb_of_le (by norm_num) hp (by nlinarith [sq_nonneg (x - 1)])
  · rw [show (9:ℝ) = 3 ^ 2 by norm_num, Real.logb_pow]; norm_num

/-! ## Ustna vprašanja in Drugače -/

/-- Naloga 3 a): razcep, ničli −2 in 4, p = −2/(2·(−1)) = 1, q = f(1) = 9; f(x) = −(x − 1)² + 9, zato je teme (1, 9).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-a
besedilo: »a) $-x^2 + 2x + 8 = -(x - 4)(x + 2)$, ničli sta $x_1 = -2$ in $x_2 = 4$. Abscisa temena je $p = -\frac{2}{2 \cdot (-1)} = 1$, $q = f(1) = 9$, teme $T(1, 9)$.« -/
theorem naloga3_a : (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = -(x - 4) * (x + 2)) ∧
    (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = 0 ↔ x = -2 ∨ x = 4) ∧ -(2:ℝ) / (2 * (-1)) = 1 ∧ -(1:ℝ) ^ 2 + 2 * 1 + 8 = 9 ∧
    ∀ x : ℝ, -x ^ 2 + 2 * x + 8 = -(x - 1) ^ 2 + 9 :=
  ⟨naloga3_ab.1, naloga3_ab.2.1, naloga3_ab.2.2.1, naloga3_ab.2.2.2.1, fun x => by ring⟩

/-- Naloga 3 b): f(x) = −(x − 1)² + 9 pada v obe smeri od temena (parabola navzdol), nad osjo x je natanko med ničlama
−2 in 4, neenačbo f(x) ≥ 0 pa reši natanko x ∈ [−2, 4].
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-b
besedilo: »b) Parabola je obrnjena navzdol, nad osjo $x$ je med ničlama: $x \in [-2, 4]$.« -/
theorem naloga3_b : {x : ℝ | 0 ≤ -x ^ 2 + 2 * x + 8} = Icc (-2) 4 ∧ {x : ℝ | 0 < -x ^ 2 + 2 * x + 8} = Ioo (-2) 4 ∧
    StrictMonoOn (fun x : ℝ => -x ^ 2 + 2 * x + 8) (Iic 1) ∧ StrictAntiOn (fun x : ℝ => -x ^ 2 + 2 * x + 8) (Ici 1) := by
  refine ⟨by ext x; exact naloga3_ab.2.2.2.2.2 x, by ext x; exact naloga3_cd.1 x, fun x hx y hy h => ?_,
    fun x hx y hy h => ?_⟩ <;> simp only [mem_Iic, mem_Ici] at hx hy ⊢ <;> nlinarith

/-- Naloga 3 c): pod logaritmom je strogo pozitivno število natanko za x ∈ (−2, 4).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-c
besedilo: »c) Pod logaritmom mora biti strogo pozitivno število, zato $D_h = (-2, 4)$.« -/
theorem naloga3_c : {x : ℝ | 0 < -x ^ 2 + 2 * x + 8} = Ioo (-2) 4 := by
  ext x; exact naloga3_cd.1 x

/-- Naloga 3 d): na D_h je log₂ f(x) = 3 ⟺ f(x) = 8 ⟺ −x² + 2x = 0 ⟺ x(2 − x) = 0.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-d
besedilo: »d) $\log_2 f(x) = 3$ da $f(x) = 8$, torej $-x^2 + 2x = 0$ oziroma $x(2 - x) = 0$.« -/
theorem naloga3_d (x : ℝ) (hx : x ∈ Ioo (-2:ℝ) 4) :
    (Real.logb 2 (-x ^ 2 + 2 * x + 8) = 3 ↔ -x ^ 2 + 2 * x + 8 = 8) ∧
    (-x ^ 2 + 2 * x + 8 = 8 ↔ -x ^ 2 + 2 * x = 0) ∧ (-x ^ 2 + 2 * x = 0 ↔ x * (2 - x) = 0) :=
  ⟨naloga3_cd.2.1 x hx, by constructor <;> intro h <;> linarith, by rw [show -x ^ 2 + 2 * x = x * (2 - x) by ring]⟩

/-- Naloga 3 d): 0 in 2 ležita v D_h, zato sta natanko rešitvi enačbe h(x) = 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-d-resitvi
besedilo: »d) Rešitvi $x = 0$ in $x = 2$ ležita v $D_h$, zato obe veljata.« -/
theorem naloga3_d_resitvi : (0:ℝ) ∈ Ioo (-2:ℝ) 4 ∧ (2:ℝ) ∈ Ioo (-2:ℝ) 4 ∧
    {x : ℝ | x ∈ Ioo (-2:ℝ) 4 ∧ Real.logb 2 (-x ^ 2 + 2 * x + 8) = 3} = {0, 2} := by
  have a : (0:ℝ) ∈ Ioo (-2:ℝ) 4 := by norm_num
  have b : (2:ℝ) ∈ Ioo (-2:ℝ) 4 := by norm_num
  have k : ∀ x ∈ Ioo (-2:ℝ) 4, (Real.logb 2 (-x ^ 2 + 2 * x + 8) = 3 ↔ x = 0 ∨ x = 2) := fun x hx => by
    rw [(naloga3_d x hx).1, naloga3_cd.2.2.1, naloga3_cd.2.2.2.1]
  refine ⟨a, b, ?_⟩
  ext x; rw [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  refine ⟨fun h => (k x h.1).1 h.2, fun h => ?_⟩
  have hx : x ∈ Ioo (-2:ℝ) 4 := by rcases h with rfl | rfl <;> assumption
  exact ⟨hx, (k x hx).2 h⟩

/-- Naloga 3 e): log₂ na (0, ∞) strogo narašča, f je največja pri x = 1, zato je na D_h tudi h največja pri x = 1 (in
le tam).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-e-max
besedilo: »e) Funkcija $\log_2$ strogo narašča, zato je $h$ največja tam, kjer je $f$ največja, v temenu pri $x = 1$.« -/
theorem naloga3_e_max : StrictMonoOn (Real.logb 2) (Ioi 0) ∧ IsMaxOn (fun x : ℝ => -x ^ 2 + 2 * x + 8) univ 1 ∧
    IsMaxOn (fun x : ℝ => Real.logb 2 (-x ^ 2 + 2 * x + 8)) (Ioo (-2) 4) 1 ∧
    {x : ℝ | x ∈ Ioo (-2:ℝ) 4 ∧ Real.logb 2 (-x ^ 2 + 2 * x + 8) = Real.logb 2 (-(1:ℝ) ^ 2 + 2 * 1 + 8)} = {1} := by
  have s : StrictMonoOn (Real.logb 2) (Ioi 0) := Real.strictMonoOn_logb (by norm_num)
  refine ⟨s, isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 1)], isMaxOn_iff.2 fun x hx => ?_, ?_⟩
  · rw [naloga3_e.2.1]; exact naloga3_e.1 x hx
  · ext x; rw [Set.mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨hx, h⟩
      have := s.injOn ((naloga3_cd.1 x).2 hx) (show (0:ℝ) < -(1:ℝ) ^ 2 + 2 * 1 + 8 by norm_num) h
      nlinarith [sq_nonneg (x - 1)]
    · rintro rfl; exact ⟨by norm_num, rfl⟩

/-- Naloga 3 e): h(1) = log₂ f(1) = log₂ 9 = 2·log₂ 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-e-vrednost
besedilo: »e) $h(1) = \log_2 9 = 2 \log_2 3$.« -/
theorem naloga3_e_vrednost : Real.logb 2 (-(1:ℝ) ^ 2 + 2 * 1 + 8) = Real.logb 2 9 ∧
    Real.logb 2 9 = 2 * Real.logb 2 3 := naloga3_e.2

/-- Naloga 3, odgovor: ničli −2 in 4, teme (1, 9), f(x) ≥ 0 na [−2, 4], D_h = (−2, 4), h(x) = 3 pri 0 in 2, največja
vrednost h je 2·log₂ 3 pri x = 1.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#naloga3-odgovor
besedilo: »ničli $-2$ in $4$, teme $T(1, 9)$; $f(x) \ge 0$ za $x \in [-2, 4]$; $D_h = (-2, 4)$; rešitvi $0$ in $2$; največja vrednost $h$ je $2\log_2 3$ pri $x = 1$.« -/
theorem naloga3_odgovor : (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = 0 ↔ x = -2 ∨ x = 4) ∧
    (∀ x : ℝ, -x ^ 2 + 2 * x + 8 = -(x - 1) ^ 2 + 9) ∧ {x : ℝ | 0 ≤ -x ^ 2 + 2 * x + 8} = Icc (-2) 4 ∧
    {x : ℝ | 0 < -x ^ 2 + 2 * x + 8} = Ioo (-2) 4 ∧
    {x : ℝ | x ∈ Ioo (-2:ℝ) 4 ∧ Real.logb 2 (-x ^ 2 + 2 * x + 8) = 3} = {0, 2} ∧
    IsMaxOn (fun x : ℝ => Real.logb 2 (-x ^ 2 + 2 * x + 8)) (Ioo (-2) 4) 1 ∧
    Real.logb 2 (-(1:ℝ) ^ 2 + 2 * 1 + 8) = 2 * Real.logb 2 3 :=
  ⟨naloga3_a.2.1, naloga3_a.2.2.2.2, naloga3_b.1, naloga3_c, naloga3_d_resitvi.2.2, naloga3_e_max.2.2.1,
    naloga3_e.2.1.trans naloga3_e.2.2⟩

/-- Ustno vprašanje 1: log_a x = y ⟺ a^y = x (a > 0, a ≠ 1, x > 0); log_a(xy) = log_a x + log_a y,
log_a(x/y) = log_a x − log_a y, log_a x^r = r·log_a x (x, y > 0); x(x − 2) > 0 velja tudi za x < 0, x > 2 pa ne.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#ustno1
besedilo: »$\log_a x = y$ natanko tedaj, ko je $a^y = x$, pri čemer je $a > 0$, $a \ne 1$ in $x > 0$. Pravila: $\log_a (xy) = \log_a x + \log_a y$, $\log_a \frac{x}{y} = \log_a x - \log_a y$, $\log_a x^r = r \log_a x$. Ko enačbo preoblikujemo s temi pravili, se lahko definicijsko območje razširi, na primer $\log_2 x + \log_2 (x - 2)$ zahteva $x > 2$, $\log_2 \big(x(x - 2)\big)$ pa le $x(x - 2) > 0$.« -/
theorem ustno1 (a x y r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) (hy : 0 < y) :
    (Real.logb a x = r ↔ a ^ r = x) ∧ Real.logb a (x * y) = Real.logb a x + Real.logb a y ∧
    Real.logb a (x / y) = Real.logb a x - Real.logb a y ∧ Real.logb a (x ^ r) = r * Real.logb a x ∧
    (0 < (-1:ℝ) * ((-1) - 2) ∧ ¬ (2 < (-1:ℝ))) :=
  ⟨Real.logb_eq_iff_rpow_eq ha ha1 hx, Real.logb_mul hx.ne' hy.ne', Real.logb_div hx.ne' hy.ne',
    Real.logb_rpow_eq_mul_logb_of_pos hx, by norm_num, by norm_num⟩

/-- Ustno vprašanje 2: za a > 0, a ≠ 1 ima a^x zalogo vrednosti (0, ∞), za a > 1 strogo narašča, za 0 < a < 1
strogo pada, gre skozi (0, 1); inverzna funkcija je log_a (log_a(a^x) = x, a^(log_a y) = y za y > 0), zato
(x, y) leži na grafu a^x natanko tedaj, ko (y, x) leži na grafu log_a (simetrija glede na y = x).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#ustno2
besedilo: »Za $a > 0$, $a \ne 1$ je $D_f = \mathbb{R}$ in $Z_f = (0, \infty)$. Za $a > 1$ strogo narašča, za $0 < a < 1$ strogo pada. Graf gre skozi $(0, 1)$, os $x$ je vodoravna asimptota. Kot preslikava iz $\mathbb{R}$ na $(0, \infty)$ je bijektivna, njena inverzna funkcija je $\log_a x$; grafa sta simetrična glede na premico $y = x$.« -/
theorem ustno2 (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    range (fun x : ℝ => a ^ x) = Ioi 0 ∧ (1 < a → StrictMono (fun x : ℝ => a ^ x)) ∧
    (a < 1 → StrictAnti (fun x : ℝ => a ^ x)) ∧ a ^ (0:ℝ) = 1 ∧
    (∀ x : ℝ, Real.logb a (a ^ x) = x) ∧ (∀ y : ℝ, 0 < y → a ^ Real.logb a y = y) ∧
    (∀ x y : ℝ, (y = a ^ x ↔ 0 < y ∧ x = Real.logb a y)) := by
  refine ⟨?_, fun h => fun x y hxy => (Real.rpow_lt_rpow_left_iff h).mpr hxy,
    fun h => fun x y hxy => (Real.rpow_lt_rpow_left_iff_of_base_lt_one ha h).mpr hxy, Real.rpow_zero a,
    fun x => Real.logb_rpow ha ha1, fun y hy => Real.rpow_logb ha ha1 hy, fun x y => ?_⟩
  · ext y
    simp only [mem_range, mem_Ioi]
    constructor
    · rintro ⟨x, rfl⟩; exact Real.rpow_pos_of_pos ha x
    · intro hy; exact ⟨Real.logb a y, Real.rpow_logb ha ha1 hy⟩
  · constructor
    · rintro rfl; exact ⟨Real.rpow_pos_of_pos ha x, (Real.logb_rpow ha ha1).symm⟩
    · rintro ⟨hy, rfl⟩; exact (Real.rpow_logb ha ha1 hy).symm

open Filter Topology in
/-- Ustno vprašanje 2 (vodoravna asimptota os x): za a > 1 gre a^x proti 0, ko gre x proti −∞, za 0 < a < 1
pa, ko gre x proti +∞.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#ustno2-asimptota
besedilo: »os $x$ je vodoravna asimptota« -/
theorem ustno2_asimptota (a : ℝ) (h0 : 0 < a) :
    (1 < a → Tendsto (fun x : ℝ => a ^ x) atBot (𝓝 0)) ∧ (a < 1 → Tendsto (fun x : ℝ => a ^ x) atTop (𝓝 0)) :=
  ⟨fun h => tendsto_rpow_atBot_of_base_gt_one a h, fun h => tendsto_rpow_atTop_of_base_lt_one a (by linarith) h⟩

/-- Ustno vprašanje 3: v pravokotnem trikotniku (pravi kot pri C) je sin ∠CAB = |BC|/|AB|; zato imata trikotnika
z istim ostrim kotom enako razmerje nasprotne katete in hipotenuze.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#ustno3
besedilo: »Vsi pravokotni trikotniki z ostrim kotom $\alpha$ se ujemajo v dveh kotih, zato so po izreku KK podobni. V podobnih trikotnikih so razmerja ustreznih stranic enaka, torej je tudi razmerje $\frac{a}{c} = \sin \alpha$ v vseh enako.« -/
theorem ustno3 {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] (A B C A' B' C' : P) (h : EuclideanGeometry.angle B C A = π / 2)
    (h' : EuclideanGeometry.angle B' C' A' = π / 2) (hB : B ≠ C) (hB' : B' ≠ C')
    (hα : EuclideanGeometry.angle C A B = EuclideanGeometry.angle C' A' B') :
    dist B C / dist B A = dist B' C' / dist B' A' := by
  rw [← EuclideanGeometry.sin_angle_of_angle_eq_pi_div_two h (Or.inl hB),
    ← EuclideanGeometry.sin_angle_of_angle_eq_pi_div_two h' (Or.inl hB'), hα]

/-- Bolj natančno: prva enačba je definirana za x > 2 in ima tam le rešitev 4; združena je definirana za x(x − 2) > 0
(tudi za vse x < 0) in ima tam rešitvi 4 in −2.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#zdruzevanje
besedilo: »Enačba $\log_2 x + \log_2 (x - 2) = 3$ je definirana za $x > 2$. Enačba $\log_2 \big(x(x - 2)\big) = 3$ je definirana že za $x(x - 2) > 0$, torej tudi za $x < 0$. Zato se pojavi $x = -2$.« -/
theorem zdruzevanje : {x : ℝ | 0 < x ∧ 0 < x - 2} = Ioi 2 ∧ {x : ℝ | 0 < x * (x - 2)} = Iio 0 ∪ Ioi 2 ∧
    {x : ℝ | 2 < x ∧ Real.logb 2 x + Real.logb 2 (x - 2) = 3} = {4} ∧
    {x : ℝ | 0 < x * (x - 2) ∧ Real.logb 2 (x * (x - 2)) = 3} = {4, -2} := by
  refine ⟨by ext x; exact primer4.1 x, by ext x; exact primer4.2.2.2.2.2.2.1 x, ?_, ?_⟩
  · ext x; rw [Set.mem_ofPred_eq, mem_singleton_iff]
    refine ⟨fun h => (primer4.2.2.2.2.1 x h.1).1 h.2, fun h => ?_⟩
    have hx : 2 < x := by rw [h]; norm_num
    exact ⟨hx, (primer4.2.2.2.2.1 x hx).2 h⟩
  · ext x; rw [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      have h3 := (log2_3 _ h1).1 h2
      rw [primer4.2.2.1, primer4.2.2.2.1, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg] at h3; exact h3
    · intro h
      have e : x * (x - 2) = 8 := by rcases h with rfl | rfl <;> norm_num
      rw [e]; exact ⟨by norm_num, (log2_3 8 (by norm_num)).2 rfl⟩

/-- Drugače: Bolj natančno (in blok RACUN): √(x + 2) = x ⟺ x = 2; s kvadriranjem x + 2 = x² ⟺ x = 2 ali x = −1, a
√(−1 + 2) = 1 ≠ −1 (tuja rešitev); nova neznanka s = 2^x je vedno pozitivna, zato negativen s zavržemo.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#bolj-natancno
besedilo: »Iz $\sqrt{x + 2} = x$ s kvadriranjem dobiš $x + 2 = x^2$, ki ima rešitvi $2$ in $-1$. Toda $\sqrt{1} = 1 \ne -1$, zato $-1$ ni rešitev. - **Nova neznanka.** Pri $s = 2^x$ je $s > 0$.« -/
theorem bolj_natancno :
    (∀ x : ℝ, √(x + 2) = x ↔ x = 2) ∧ (∀ x : ℝ, x + 2 = x ^ 2 ↔ x = 2 ∨ x = -1) ∧ √((-1:ℝ) + 2) = 1 ∧
    (1:ℝ) ≠ -1 ∧ ∀ x : ℝ, 0 < (2:ℝ) ^ x := by
  have k : ∀ x : ℝ, x + 2 = x ^ 2 ↔ x = 2 ∨ x = -1 := fun x => by
    rw [← sub_eq_zero (a := x), ← sub_eq_zero (a := x) (b := -1), ← mul_eq_zero]
    constructor <;> intro h <;> linarith
  refine ⟨fun x => ⟨fun h => ?_, fun h => ?_⟩, k, by norm_num, by norm_num, fun x => by positivity⟩
  · have hx : 0 ≤ x := h ▸ Real.sqrt_nonneg _
    rcases (k x).1 (by rw [← Real.sq_sqrt (show (0:ℝ) ≤ x + 2 by linarith), h]) with e | e <;> linarith
  · rw [h, show (2:ℝ) + 2 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Preveri se -/

/-- Bolj natančno: iz √(x + 2) = x sledi x + 2 = x², ta enačba ima rešitvi 2 in −1; ker je √(−1 + 2) = √1 = 1 ≠ −1, −1
ni rešitev prvotne enačbe (ima le rešitev 2).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kvadriranje
besedilo: »Iz $\sqrt{x + 2} = x$ s kvadriranjem dobiš $x + 2 = x^2$, ki ima rešitvi $2$ in $-1$. Toda $\sqrt{1} = 1 \ne -1$, zato $-1$ ni rešitev.« -/
theorem kvadriranje (x : ℝ) : (√(x + 2) = x → x + 2 = x ^ 2) ∧ (x + 2 = x ^ 2 ↔ x = 2 ∨ x = -1) ∧
    (-1:ℝ) + 2 = 1 ∧ √(1:ℝ) = 1 ∧ (1:ℝ) ≠ -1 ∧ √((-1:ℝ) + 2) ≠ -1 ∧ (√(x + 2) = x ↔ x = 2) := by
  obtain ⟨b1, b2, b3, b4, -⟩ := bolj_natancno
  exact ⟨fun h => (b2 x).2 (Or.inl ((b1 x).1 h)), b2 x, by norm_num, Real.sqrt_one, b4, by rw [b3]; exact b4, b1 x⟩

/-- Bolj natančno: s = 2^x je vedno pozitiven, zato za negativen s ne obstaja x z 2^x = s.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#negativen-s
besedilo: »Pri $s = 2^x$ je $s > 0$. Če bi kvadratna enačba dala negativen $s$, ga zavržeš, ker $2^x$ ni nikoli negativen.« -/
theorem negativen_s : (∀ x : ℝ, 0 < (2:ℝ) ^ x) ∧ ∀ s : ℝ, s < 0 → ¬ ∃ x : ℝ, (2:ℝ) ^ x = s :=
  ⟨fun x => by positivity, by rintro s hs ⟨x, rfl⟩; exact absurd hs (not_lt.2 (by positivity))⟩

/-- Preveri se 2 (in blok RACUN): √32 = 2^(5/2), zato 2^(x+1) = √32 ⟺ x + 1 = 5/2 ⟺ x = 3/2 = 1,5.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz2
besedilo: »$\sqrt{32} = 2^{5/2}$, zato $x + 1 = \frac{5}{2}$ in $x = \frac{3}{2} = 1{,}5$.« -/
theorem kviz2 (x : ℝ) : √32 = (2:ℝ) ^ (5 / 2 : ℝ) ∧ ((2:ℝ) ^ (x + 1) = √32 ↔ x = 1.5) := by
  have e : √32 = (2:ℝ) ^ (5 / 2 : ℝ) := by
    rw [Real.sqrt_eq_rpow, show (32:ℝ) = 2 ^ (5:ℝ) by rw [rpow_nar _ _ 5 (by norm_num)]; norm_num,
      ← Real.rpow_mul (by norm_num)]
    norm_num
  refine ⟨e, ?_⟩
  rw [e, (narasca 2 (by norm_num) _ _).1]
  constructor
  · intro h; linarith
  · intro h; rw [h]; norm_num

/-- Preveri se 1 (prvi izraz): log₂(4 + 4) = log₂ 8 = 3, enako kot ∛27 in 9^(1/2), a ne enako vsoti log₂ 4 + log₂ 4.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz1-vsota
besedilo: »$\log_2 (4 + 4) = \log_2 8 = 3$, tako kot ostala dva. Vsote pod logaritmom ne razbiješ na vsoto logaritmov.« -/
theorem kviz1_vsota : Real.logb 2 (4 + 4) = Real.logb 2 8 ∧ Real.logb 2 8 = 3 ∧ (27:ℝ) ^ (1 / 3 : ℝ) = 3 ∧
    (9:ℝ) ^ (1 / 2 : ℝ) = 3 ∧ Real.logb 2 (4 + 4) ≠ Real.logb 2 4 + Real.logb 2 4 := by
  obtain ⟨v1, v2, v3, v4⟩ := vsota_pod_log
  have e : (4 + 4 : ℝ) = 8 := by norm_num
  exact ⟨by rw [e], by rw [← e, v1], v3, v4, by rw [v1, v2]; norm_num⟩

/-- Preveri se 1 (tretji izraz): 3³ = 27, zato je ∛27 (edini y ≥ 0 z y³ = 27) enak 3, tako kot log₂(4 + 4) in 9^(1/2).
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz1-koren
besedilo: »$\sqrt[3]{27} = 3$, ker je $3^3 = 27$. Enak je ostalima dvema.« -/
theorem kviz1_koren : (3:ℝ) ^ 3 = 27 ∧ (∀ y : ℝ, 0 ≤ y → (y ^ 3 = 27 ↔ y = 3)) ∧ (27:ℝ) ^ (1 / 3 : ℝ) = 3 ∧
    Real.logb 2 (4 + 4) = 3 ∧ (9:ℝ) ^ (1 / 2 : ℝ) = 3 := by
  refine ⟨by norm_num, fun y hy => ?_, vsota_pod_log.2.2.1, vsota_pod_log.1, vsota_pod_log.2.2.2⟩
  rw [show (27:ℝ) = 3 ^ 3 by norm_num, pow_left_inj₀ hy (by norm_num) (by norm_num)]

/-- Preveri se 1 (četrti izraz): a^(1/2) = √a za a ≥ 0, zato je 9^(1/2) = √9 = 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz1-polovica
besedilo: »Ulomljeni eksponent $\frac{1}{2}$ pomeni kvadratni koren: $9^{\frac{1}{2}} = 3$.« -/
theorem kviz1_polovica : (∀ a : ℝ, 0 ≤ a → a ^ (1 / 2 : ℝ) = √a) ∧ (9:ℝ) ^ (1 / 2 : ℝ) = √9 ∧ √(9:ℝ) = 3 :=
  ⟨fun a _ => (Real.sqrt_eq_rpow a).symm, (Real.sqrt_eq_rpow 9).symm,
    by rw [Real.sqrt_eq_rpow]; exact vsota_pod_log.2.2.2⟩

/-- Preveri se 2, napačna pot 2,5: rešitev enačbe ima x + 1 = 2,5, x = 2,5 pa enačbe ne reši; po odštevanju 1 je x = 1,5.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz2-25
besedilo: »To je vrednost $x + 1$. Na koncu odštej še $1$.« -/
theorem kviz2_25 (x : ℝ) (h : (2:ℝ) ^ (x + 1) = √32) :
    x + 1 = 2.5 ∧ x = 2.5 - 1 ∧ (2:ℝ) ^ ((2.5:ℝ) + 1) ≠ √32 := by
  have e := (kviz2 x).2.1 h
  exact ⟨by rw [e]; norm_num, by rw [e]; norm_num, fun h' => by have := (kviz2 2.5).2.1 h'; norm_num at this⟩

/-- Preveri se 2, napačna pot 4: brez korena bi bilo 2^(x+1) = 32 = 2⁵, x = 4; a √32 = 2^(5/2) ≠ 2⁵ in 4 ni rešitev.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz2-4
besedilo: »Koren si izpustil: $\sqrt{32} = 2^{5/2}$, ne $2^5$.« -/
theorem kviz2_4 : (∀ x : ℝ, (2:ℝ) ^ (x + 1) = 2 ^ (5:ℝ) ↔ x = 4) ∧ √32 = (2:ℝ) ^ (5 / 2 : ℝ) ∧
    √32 ≠ (2:ℝ) ^ (5:ℝ) ∧ (2:ℝ) ^ ((4:ℝ) + 1) ≠ √32 := by
  refine ⟨fun x => ?_, (kviz2 0).1, fun h => ?_, fun h => by have := (kviz2 4).2.1 h; norm_num at this⟩
  · rw [(narasca 2 (by norm_num) _ _).1]; constructor <;> intro h <;> linarith
  · rw [(kviz2 0).1, (narasca 2 (by norm_num) _ _).1] at h; norm_num at h

/-- Preveri se 3 (in blok RACUN): pri dvojnem odmerku 160·(1/2)^(t/6) = 10 ⟺ t = 24, čas se podaljša za
24 − 18 = 6 h.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz3
besedilo: »Iz $160 \cdot \left(\frac{1}{2}\right)^{t/6} = 10$ dobiš $t = 24\,\mathrm{h}$ namesto $18\,\mathrm{h}$.« -/
theorem kviz3 (t : ℝ) : (160 * (1 / 2 : ℝ) ^ (t / 6) = 10 ↔ t = 24) ∧ (24:ℝ) - 18 = 6 := by
  have e : (1 / 16 : ℝ) = (1 / 2) ^ (4:ℝ) := by rw [rpow_nar _ _ 4 (by norm_num)]; norm_num
  refine ⟨?_, by norm_num⟩
  rw [show 160 * (1 / 2 : ℝ) ^ (t / 6) = 10 ↔ (1 / 2 : ℝ) ^ (t / 6) = 1 / 16 by
    constructor <;> intro h <;> linarith, e, (pada (1 / 2) (by norm_num) (by norm_num) _ _).1]
  constructor <;> intro h <;> linarith

/-- Pomožna trditev: 80·(1/2)^(t/6) > 10 natanko za t < 18, 160·(1/2)^(t/6) > 10 natanko za t < 24.
pomozno -/
theorem ucinkuje (t : ℝ) : (10 < 80 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 18) ∧
    (10 < 160 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 24) := by
  have a := (pada (1 / 2) (by norm_num) (by norm_num) (t / 6) 3).2
  have b := (pada (1 / 2) (by norm_num) (by norm_num) (t / 6) 4).2
  rw [rpow_nar _ 3 3 (by norm_num)] at a
  rw [rpow_nar _ 4 4 (by norm_num)] at b
  norm_num at a b ⊢
  exact ⟨⟨fun h => by linarith [a.1 (by linarith)], fun h => by linarith [a.2 (by linarith)]⟩,
    ⟨fun h => by linarith [b.1 (by linarith)], fun h => by linarith [b.2 (by linarith)]⟩⟩

/-- Preveri se 3, napačna pot 18: prvotni odmerek učinkuje natanko do t = 18, dvojni do 24 (ne do 2·18); iz 160 pride do 80
po 6 urah, nato poteka enako kot prej. Podaljšanje je 24 − 18 = 6, ne 18.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz3-18
besedilo: »Toliko časa zdravilo učinkuje pri prvotnem odmerku, a podvojen odmerek časa ne podvoji. Iz $160$ pride do $80$ po enem razpolovnem času, od tam naprej je vse enako kot prej.« -/
theorem kviz3_18 : (∀ t : ℝ, 10 < 80 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 18) ∧
    (∀ t : ℝ, 10 < 160 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 24) ∧ (24:ℝ) ≠ 2 * 18 ∧ 160 * (1 / 2 : ℝ) ^ ((6:ℝ) / 6) = 80 ∧
    (∀ t : ℝ, 160 * (1 / 2 : ℝ) ^ ((t + 6) / 6) = 80 * (1 / 2 : ℝ) ^ (t / 6)) ∧ (24:ℝ) - 18 ≠ 18 := by
  refine ⟨fun t => (ucinkuje t).1, fun t => (ucinkuje t).2, by norm_num, by norm_num, fun t => ?_, by norm_num⟩
  rw [show (t + 6) / 6 = t / 6 + 1 by ring, Real.rpow_add (by norm_num), Real.rpow_one]; ring

/-- Preveri se 3, napačna pot 24: dvojni odmerek učinkuje natanko do t = 24, podaljšanje pa je 24 − 18 = 6 ≠ 24.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz3-24
besedilo: »To je ves čas učinkovanja pri dvojnem odmerku. Vprašanje je, za koliko se čas podaljša: $24 - 18$.« -/
theorem kviz3_24 : (∀ t : ℝ, 10 < 160 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 24) ∧
    (∀ t : ℝ, 10 < 80 * (1 / 2 : ℝ) ^ (t / 6) ↔ t < 18) ∧ (24:ℝ) - 18 = 6 ∧ (6:ℝ) ≠ 24 :=
  ⟨fun t => (ucinkuje t).2, fun t => (ucinkuje t).1, by norm_num, by norm_num⟩

/-- Preveri se 4 (in blok RACUN): pogoj x > 3; (x + 3)(x − 3) = 2⁴ = 16 (ne 8), x² = 25, x = 5 (x = −5 ne izpolni
pogoja): log₂(x + 3) + log₂(x − 3) = 4 ⟺ x = 5.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz4
besedilo: »Po definiciji logaritma je $(x + 3)(x - 3) = 2^4 = 16$, ne $8$ (to bi bilo $2^3$ ali $2 \cdot 4$). Pravilno: $x^2 = 25$, $x = 5$; $x = -5$ ne izpolni pogoja.« -/
theorem kviz4 :
    (∀ x : ℝ, 0 < x + 3 ∧ 0 < x - 3 ↔ 3 < x) ∧ (2:ℝ) ^ 4 = 16 ∧ (16:ℝ) ≠ 8 ∧
    (∀ x : ℝ, 3 < x → (Real.logb 2 (x + 3) + Real.logb 2 (x - 3) = 4 ↔ x = 5)) ∧ ¬ (3 < (-5 : ℝ)) := by
  refine ⟨fun x => ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩, by norm_num, by norm_num,
    fun x hx => ?_, by norm_num⟩
  rw [← Real.logb_mul (by linarith) (by linarith),
    Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by nlinarith), rpow_nar _ _ 4 (by norm_num)]
  exact ⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩

/-- Preveri se 4, prvi korak: oba izraza pod logaritmom, x + 3 in x − 3, sta pozitivna natanko za x > 3; že x − 3 > 0 je isto kot
x > 3.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz4-pogoj
besedilo: »Pogoj je pravilen: oba izraza pod logaritmom morata biti pozitivna, $x - 3 > 0$ zahteva $x > 3$.« -/
theorem kviz4_pogoj (x : ℝ) : (0 < x + 3 ∧ 0 < x - 3 ↔ 3 < x) ∧ (0 < x - 3 ↔ 3 < x) := ⟨kviz4.1 x, sub_pos⟩

/-- Preveri se 4, drugi korak: za x > 3 je vsota logaritmov z isto osnovo logaritem produkta.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz4-koraki
besedilo: »Vsota logaritmov z isto osnovo je logaritem produkta, ta korak je pravilen.« -/
theorem kviz4_koraki (x : ℝ) (hx : 3 < x) :
    Real.logb 2 (x + 3) + Real.logb 2 (x - 3) = Real.logb 2 ((x + 3) * (x - 3)) :=
  (Real.logb_mul (by linarith) (by linarith)).symm

/-- Preveri se 4, četrti korak: iz (napačne) enačbe x² − 9 = 8 res sledi x = ±√17, pogoju x > 3 ustreza le √17; napaka je
prej, ker √17 prvotne enačbe ne reši.
trditev: MAT-SS-2/mesane-naloge-1-in-2-letnika#kviz4-cetrti
besedilo: »Ta korak pravilno sledi iz 3. koraka in pravilno uporabi pogoj. Napaka je prej.« -/
theorem kviz4_cetrti : (∀ x : ℝ, x ^ 2 - 9 = 8 ↔ x = √17 ∨ x = -√17) ∧ 3 < √17 ∧ ¬ 3 < -√17 ∧
    Real.logb 2 (√17 + 3) + Real.logb 2 (√17 - 3) ≠ 4 := by
  have h3 : 3 < √17 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  refine ⟨fun x => ?_, h3, by linarith, fun h => ?_⟩
  · rw [← sq_eq_sq_iff_eq_or_eq_neg, Real.sq_sqrt (by norm_num)]; constructor <;> intro h <;> linarith
  · have e := (kviz4.2.2.2.1 _ h3).1 h
    have := Real.sq_sqrt (show (0:ℝ) ≤ 17 by norm_num); rw [e] at this; norm_num at this

/-! ## Primeri izpolnljivosti (vsak izrek s predpostavkami, uporabljen na konkretnih nedegeneriranih vrednostih) -/

/-- Količina zdravila iz Primera 3 po n urah pri odmerku 80 (samo za primere izpolnljivosti). -/
noncomputable def zd (n : ℕ) : ℝ := 80 * ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ n

/-- Pomožna trditev: `zd` izpolni vse predpostavke izrekov o izločanju zdravila (q = ⁸√(1/4), t = log_q 0,1).
pomozno -/
theorem zd_ok : (∀ n, zd (n + 1) = (1 / 4 : ℝ) ^ (1 / 8 : ℝ) * zd n) ∧ zd 0 ≠ 0 ∧ zd 8 = zd 0 / 4 ∧
    (0:ℝ) < (1 / 4 : ℝ) ^ (1 / 8 : ℝ) ∧
    zd 0 * ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) ^ Real.logb ((1 / 4 : ℝ) ^ (1 / 8 : ℝ)) 0.1 = 10 / 100 * zd 0 := by
  have p : (0:ℝ) < (1 / 4 : ℝ) ^ (1 / 8 : ℝ) := by positivity
  have q8 := (primer3_q.1 _ p).2 rfl
  refine ⟨fun n => by simp only [zd, pow_succ]; ring, by norm_num [zd], by simp only [zd, q8]; norm_num, p, ?_⟩
  rw [Real.rpow_logb p (Real.rpow_lt_one (by norm_num) (by norm_num) (by norm_num)).ne (by norm_num)]; ring

/-- Pomožna trditev: koncentracije po korakih 80, 40, 20, … izpolnijo predpostavke izrekov o zaporedjih.
pomozno -/
theorem pol_ok : (∀ k : ℕ, (fun k : ℕ => 80 * (1 / 2 : ℝ) ^ k) (k + 1) = 1 / 2 * (fun k : ℕ => 80 * (1 / 2 : ℝ) ^ k) k) ∧
    ∀ k : ℕ, (fun k : ℕ => 80 * (1 / 2 : ℝ) ^ k) (k + 1) =
      (fun k : ℕ => 80 * (1 / 2 : ℝ) ^ k) k - 50 / 100 * (fun k : ℕ => 80 * (1 / 2 : ℝ) ^ k) k :=
  ⟨fun k => by simp only [pow_succ]; ring, fun k => by simp only [pow_succ]; ring⟩

/-- Pomožna trditev: oglišča klančine niso kolinearna, vrh stebra 2 + 0,15i pa leži na klančini.
pomozno -/
theorem klancina_ok : ¬ Collinear ℝ {(6 + 0.45 * Complex.I : ℂ), 6, 0} ∧
    (2 + (0.15:ℝ) * Complex.I : ℂ) ∈ segment ℝ (0:ℂ) (6 + 0.45 * Complex.I) := by
  refine ⟨fun h => ?_, 2 / 3, 1 / 3, by norm_num, by norm_num, by norm_num, ?_⟩
  · have p := Real.pi_pos
    rcases EuclideanGeometry.collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.1 h with h | h | h | h
    · simp at h; norm_num at h
    · norm_num at h
    · rw [naloga2_geometrija.1] at h; linarith
    · rw [naloga2_geometrija.1] at h; linarith
  · rw [smul_zero, zero_add, Complex.real_smul]; push_cast; ring

example := korak_polovica (fun k => 80 * (1 / 2 : ℝ) ^ k) (by norm_num) pol_ok.1 3
example := model 80 ((1 / 2 : ℝ) ^ (1 / 6 : ℝ)) (by positivity)
example := pozitivna_pada.2.1 6 12 (by norm_num)
example := pozitivna_pada.2.2 (1 / 2) (-1) 6 (by norm_num) (by norm_num)
example := pada_vse_pocasneje 6 12 6 (by norm_num) (by norm_num)
example := (razpolovitev 24).2.2.2.2 (by norm_num)
example := meja12.2.2 _ meja12.2.1
example := podobnost _ _ _ _ _ _ klancina_ok.1 (naloga2_geometrija.1.trans naloga2_geometrija.2.2.2.2.1.symm)
  naloga2_geometrija.2.2.2.2.2.1.symm
example := premisli2 7 (by norm_num)
example := teme (-1) 20 5 3 (by norm_num)
example := koren_potenca 2 (by norm_num) 6 3 (by norm_num) 4 (by norm_num)
example := primer1_formule 2 3 (1 / 2) (2 / 3) 4 (by norm_num) 6 3 (by norm_num) (by norm_num)
example := primer1_potence.2.2 ((2:ℝ) ^ (2 / 3 : ℝ)) (by positivity)
example := primer2_k2 1 2 (by norm_num)
example := primer3_formula zd _ zd_ok.1 zd_ok.2.1
example := primer3_model zd _ zd_ok.1 zd_ok.2.1 zd_ok.2.2.1
example := primer3_q.1 _ zd_ok.2.2.2.1
example := primer3_k2 zd _ zd_ok.1 zd_ok.2.1 zd_ok.2.2.1 zd_ok.2.2.2.1
example := primer3_k3 zd _ zd_ok.1 zd_ok.2.1 zd_ok.2.2.1 zd_ok.2.2.2.1
example := primer3_k4 (1 / 2) 3 (by norm_num) (by norm_num)
example := primer3_t.1 (1 / 2) 3 (by norm_num) (by norm_num)
example := primer3_t.2 _ ((primer3_formula zd _ zd_ok.1 zd_ok.2.1).2.2 _ |>.1 zd_ok.2.2.2.2)
example := primer3_odgovor zd _ zd_ok.1 zd_ok.2.1 zd_ok.2.2.1 zd_ok.2.2.2.1 _ zd_ok.2.2.2.2
example := primer3_zaokrozeno _ (Real.rpow_logb (by norm_num) (by norm_num) (by norm_num))
example := (primer4_formuli 2 4 2 8 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
  ((log2_3 8 (by norm_num)).2 rfl)
example := primer4.2.1 4 (by norm_num)
example := primer4_zdruzimo 4 (by norm_num)
example := primer4_definicija 4 (by norm_num)
example := log_produkt 2 4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := napaka_vsota 2 4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := napaka_faktor 100 80 (by norm_num) (by norm_num)
example := odstotek_in_koren.2.2.2.2 3 4 (by norm_num) (by norm_num)
example := faktor_p 100 20 0.8 (by norm_num)
example := kdaj 80 (1 / 2) 10 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (nova_neznanka 2 1 (-6) 8 (by norm_num) (by norm_num)).2 4 (by norm_num)
example := upadanje (fun k => 80 * (1 / 2 : ℝ) ^ k) 50 pol_ok.2 3
example := logaritmiranje 2 3 8 (by norm_num) (by norm_num)
example := neznanka_s 2 (by norm_num) (by norm_num)
example := pazi_vsota 2 4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := pazi_faktor 100 0.8 (by norm_num)
example := povzetek 4 (by norm_num) 3 2 (by norm_num)
example := naloga1.2.2.1 8 (by norm_num)
example := naloga1_nicla 8 (by norm_num)
example := naloga2_c 0.15 klancina_ok.2
example := naloga2_odgovor.2.2 0.15 klancina_ok.2
example := naloga3_cd.2.1 0 (by norm_num)
example := naloga3_e.1 0 (by norm_num)
example := naloga3_d 2 (by norm_num)
example := ustno1 2 8 4 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (ustno2 2 (by norm_num) (by norm_num)).2.1 (by norm_num)
example := (ustno2_asimptota 2 (by norm_num)).1 (by norm_num)
example := ustno3 _ _ _ _ _ _ naloga2_geometrija.1 naloga2_geometrija.1
  (fun h => klancina_ok.1 (by rw [h]; simpa using collinear_pair ℝ (6:ℂ) 0))
  (fun h => klancina_ok.1 (by rw [h]; simpa using collinear_pair ℝ (6:ℂ) 0)) rfl
example := (kvadriranje 2).1 ((bolj_natancno.1 2).2 rfl)
example := negativen_s.2 (-3) (by norm_num)
example := kviz1_koren.2.1 3 (by norm_num)
example := kviz1_polovica.1 9 (by norm_num)
example := kviz2_25 1.5 ((kviz2 1.5).2.2 rfl)
example := kviz4.2.2.2.1 5 (by norm_num)
example := kviz4_koraki 5 (by norm_num)

end Evklid.Lekcije.MAT_SS_2.MesaneNaloge1In2Letnika
