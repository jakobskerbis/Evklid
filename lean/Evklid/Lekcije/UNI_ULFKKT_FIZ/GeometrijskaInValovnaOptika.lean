/-
vir: content/lessons/UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika.md
sha256: a27f25ccce4ba4c3ce0fcd5955492c7a2dd00600e69f54e28808622803d08928
Model: koti so realna števila v stopinjah, `st x` = x·π/180 (v splošnih izrekih o valovanju je θ v radianih); `Lom n₁ n₂ x y`: n₁ sin x° = n₂ sin y°, 0 ≤ y ≤ 90; lomljenega žarka ni,
kadar takega y ni. Lomni zakon je izpeljan iz enakih časov valovnih front in iz Fermatovega načela. Slika tanke leče (`Slika f a P b y`) je presečišče vzporednega žarka
(po leči gre skozi gorišče) in žarka skozi središče; P je višina predmeta, y višina slike z znakom, b < 0 navidezna slika. Valovanje je sinusno, τ je čas v nihajnih časih,
s razliko poti D zakasni za D/λ. `Ojacitev`: vsota dveh enakih valov je ves čas dvakratni val, `Oslabitev`: ves čas 0. `Mrezica`: vsota N valov je N-kratni val.
`tema`: vsota valov iz vseh točk reže (integral) je ves čas 0. Faktor 1,22 in Rayleighov kriterij sta vzeta iz lekcije. »≈« je dokazan z mejo na zapisana mesta.
Ni v Leanu: da je svetloba valovanje; da sta žarka iz rež pri L ≫ d vzporedna (privzeto); faktor 1,22 za okroglo odprtino; disperzija in odvisnost n od λ; barvni vtis; faza π pri odboju
(privzeta kot v lekciji); da sta značilna žarka dovolj za vse obosne žarke; ločljivost mikroskopa 0,2 µm; opisi naprav; besedila nalog in risba.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.GeometrijskaInValovnaOptika

open Real

/-! ## Meje za kotne funkcije, lom in slika leče -/

/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x`
oddaljena od Taylorjevih polinomov največ `|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) : |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq; have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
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
  rw [hsum, Complex.exp_ofReal_mul_I] at hb; have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb; have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb; have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb; constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20; have h2 := pi_lt_d20; rw [abs_le]; constructor <;> norm_num at * <;> linarith

/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1; rw [abs_of_nonneg hq0] at ht; have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)

/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v
`q = θ·3,1415926536/180`.
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2; rw [abs_of_nonneg hq0] at ht; have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)

/-- Slika predmeta višine P na razdalji a: na razdalji b in višini y se sekata vzporedni žarek (po leči gre skozi
gorišče) in žarek skozi središče leče. -/
structure Slika (f a P b y : ℝ) : Prop where
  vzporedni : y = P - P / f * b
  sredinski : y = -(P / a) * b
/-- Slika je natanko tam, kjer velja enačba leče, na višini −P·b/a.
pomozno -/
theorem slika_iff (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) : Slika f a P b y ↔ b ≠ 0 ∧ 1 / f = 1 / a + 1 / b ∧ y = -(P * (b / a)) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hb : b ≠ 0 := by
      rintro rfl; apply hP; rw [h2] at h1; simpa using h1.symm
    refine ⟨hb, ?_, by rw [h2]; ring⟩
    rw [h2] at h1
    field_simp at h1 ⊢
    linarith
  · rintro ⟨hb, h, h2⟩
    refine ⟨?_, by rw [h2]; ring⟩
    rw [h2]; have : P / f * b = P * b * (1 / f) := by ring
    rw [this, h]; field_simp; ring
/-- pomozno -/ theorem slika_lin {f a P b y : ℝ} (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) : b * (a - f) = a * f ∧ y * (a - f) = -(P * f) := by
  obtain ⟨hb, e, hy⟩ := (slika_iff _ _ _ _ _ hf ha hP).1 h; have e' : b * (a - f) = a * f := by field_simp at e; linarith
  refine ⟨e', ?_⟩
  rw [hy, show -(P * (b / a)) * (a - f) = -(P / a * (b * (a - f))) by ring, e']; field_simp
/-- Kjer predmet ni v gorišču, slika obstaja.
pomozno -/
theorem slika_obstaja (f a P : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (h : a ≠ f) : Slika f a P (a * f / (a - f)) (-(P * f / (a - f))) := by
  have : a - f ≠ 0 := sub_ne_zero.2 h; constructor <;> field_simp
  ring
/-- Zbiralna leča, predmet med goriščem in lečo: slika je navidezna, pokončna in povečana.
pomozno -/
theorem lupa {f a P b y : ℝ} (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ P < y := by
  have hf : 0 < f := ha.trans haf; obtain ⟨h1, h2⟩ := slika_lin hf.ne' ha.ne' hP.ne' h; have : 0 < a * f := by positivity
  constructor
  · by_contra hh; push Not at hh; nlinarith
  · by_contra hh; push Not at hh; nlinarith

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Lomni zakon za vpadni kot x in lomni kot y (v stopinjah). -/
def Lom (n₁ n₂ x y : ℝ) : Prop := n₁ * sin (st x) = n₂ * sin (st y) ∧ 0 ≤ y ∧ y ≤ 90
/-- pomozno -/ theorem sin_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (a : lo < q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  have h := abs_le.1 (sin_stopinj θ q hq h0 h1); rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem cos_meja (θ lo hi q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      (θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < cos (st θ) ∧ cos (st θ) < hi := by
  have h := abs_le.1 (cos_stopinj θ q hq h0 h1); rw [st]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem sin_kompl (x : ℝ) : sin (st x) = cos (st (90 - x)) := by
  rw [← cos_pi_div_two_sub]; congr 1; unfold st; ring
/-- pomozno -/ theorem s0 : sin (st 0) = 0 := by simp [st]
/-- pomozno -/ theorem s90 : sin (st 90) = 1 := by rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two]
/-- pomozno -/ theorem sin_raste {x y : ℝ} (h0 : 0 ≤ x) (h : x < y) (h1 : y ≤ 90) : sin (st x) < sin (st y) := by
  have hp := pi_pos; refine sin_lt_sin_of_lt_of_le_pi_div_two ?_ ?_ ?_ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
  · gcongr
/-- pomozno -/ theorem sin_raste_iff {x y : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 90) (hy : 0 ≤ y) (hy' : y ≤ 90) : sin (st x) < sin (st y) ↔ x < y := by
  refine ⟨fun h => ?_, fun h => sin_raste hx h hy'⟩
  by_contra hh
  rcases (not_lt.1 hh).lt_or_eq with h1 | h1
  · linarith [sin_raste hy h1 hx']
  · rw [h1] at h; exact lt_irrefl _ h
/-- pomozno -/ theorem sin_nn {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 90) : 0 ≤ sin (st x) := by
  rcases h0.lt_or_eq with h | h
  · rw [← s0]; exact (sin_raste le_rfl h h1).le
  · rw [← h, s0]
/-- Kjer je n₁ sin x ≤ n₂, lomljeni žarek obstaja.
pomozno -/
theorem lom_prica (n₁ n₂ x : ℝ) (h1 : 0 ≤ n₁) (hn : 0 < n₂) (h0 : 0 ≤ x) (hx : x ≤ 90) (h : n₁ * sin (st x) ≤ n₂) : Lom n₁ n₂ x (arcsin (n₁ * sin (st x) / n₂) * 180 / π) := by
  have hp := pi_pos; have hs := sin_nn h0 hx; have h3 : 0 ≤ n₁ * sin (st x) / n₂ := by positivity
  have e : st (arcsin (n₁ * sin (st x) / n₂) * 180 / π) = arcsin (n₁ * sin (st x) / n₂) := by unfold st; field_simp
  refine ⟨?_, ?_, ?_⟩
  · rw [e, sin_arcsin (by linarith) ((div_le_one hn).2 h)]; field_simp
  · have := arcsin_nonneg.2 h3; positivity
  · rw [div_le_iff₀ hp]; have := arcsin_le_pi_div_two (n₁ * sin (st x) / n₂); linarith
/-- V optično gostejšo ali enako snov lomljeni žarek vedno obstaja.
pomozno -/
theorem lom_prica' (n₁ n₂ x : ℝ) (h1 : 0 < n₁) (hn : n₁ ≤ n₂) (h0 : 0 ≤ x) (hx : x ≤ 90) : Lom n₁ n₂ x (arcsin (n₁ * sin (st x) / n₂) * 180 / π) :=
  lom_prica n₁ n₂ x h1.le (h1.trans_le hn) h0 hx (by have := sin_le_one (st x); nlinarith)
/-- Obrnjena pot žarka.
pomozno -/
theorem lom_obrni {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h0 : 0 ≤ x) (hx : x ≤ 90) : Lom n₂ n₁ y x := ⟨h.1.symm, h0, hx⟩
/-- K pravokotnici oziroma od pravokotnice.
pomozno -/
theorem lom_smer {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h1 : 0 < n₁) (h0 : 0 < x) (hx : x ≤ 90) (hn : n₁ < n₂) : y < x := by
  have hs : 0 < sin (st x) := by rw [← s0]; exact sin_raste le_rfl h0 hx
  have h2 : 0 < n₂ := h1.trans hn; refine (sin_raste_iff h.2.1 h.2.2 h0.le hx).1 ?_; have := h.1
  by_contra hh
  have : n₂ * sin (st x) ≤ n₂ * sin (st y) := mul_le_mul_of_nonneg_left (not_lt.1 hh) h2.le
  nlinarith
/-- pomozno -/ theorem lom_smer' {n₁ n₂ x y : ℝ} (h : Lom n₁ n₂ x y) (h2 : 0 < n₂) (h0 : 0 < x) (hx : x ≤ 90) (hn : n₂ < n₁) : x < y := by
  have hy : 0 < y := by
    rcases h.2.1.lt_or_eq with h3 | h3
    · exact h3
    · exfalso
      have h4 := h.1; have hs : 0 < sin (st x) := by rw [← s0]; exact sin_raste le_rfl h0 hx
      rw [← h3, s0, mul_zero] at h4; have := mul_pos (h2.trans hn) hs; linarith
  exact lom_smer (lom_obrni h h0.le hx) h2 hy h.2.2 hn
/-- pomozno -/ theorem sin_meja' (θ lo hi q : ℝ) (hq : q = (90 - θ) * 3.1415926536 / 180) (h0 : 33 ≤ θ) (h1 : θ ≤ 90) (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  rw [sin_kompl]; exact cos_meja _ lo hi q hq (by linarith) (by linarith) a b
/-- pomozno -/ theorem kot {x u : ℝ} (lo hi : ℝ) (h0 : 0 ≤ x) (h9 : x ≤ 90) (h : sin (st x) = u) (l : 0 ≤ lo) (lh : lo ≤ hi) (h' : hi ≤ 90)
    (a : sin (st lo) < u) (b : u < sin (st hi)) : lo < x ∧ x < hi := by
  rw [← h] at a b; exact ⟨(sin_raste_iff l (lh.trans h') h0 h9).1 a, (sin_raste_iff h0 h9 (l.trans lh) h').1 b⟩
/-- pomozno -/ theorem cos_poz {x : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) : 0 < cos (st x) := by
  have hp := pi_pos; refine cos_pos_of_mem_Ioo ⟨?_, ?_⟩ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
/-- Meji za tangens iz mej za sinus.
pomozno -/
theorem tan_m {x a b : ℝ} (lo hi : ℝ) (h0 : 0 ≤ x) (h9 : x < 90) (ha : a < sin (st x)) (hb : sin (st x) < b) (a0 : 0 ≤ a) (h0' : 0 ≤ hi)
    (l : lo ^ 2 * (1 - a ^ 2) < a ^ 2) (u : b ^ 2 < hi ^ 2 * (1 - b ^ 2)) : lo < tan (st x) ∧ tan (st x) < hi := by
  have c := cos_poz h0 h9; have q := sin_sq_add_cos_sq (st x); have s := a0.trans_lt ha; have a2 : a ^ 2 < sin (st x) ^ 2 := by gcongr
  have b2 : sin (st x) ^ 2 < b ^ 2 := by gcongr
  rw [tan_eq_sin_div_cos, lt_div_iff₀ c, div_lt_iff₀ c]; constructor
  · refine lt_of_pow_lt_pow_left₀ 2 s.le ?_
    rw [mul_pow]; nlinarith [sq_nonneg lo]
  · refine lt_of_pow_lt_pow_left₀ 2 (by positivity) ?_
    rw [mul_pow]; nlinarith [sq_nonneg hi]
/-- Meji za sinus iz tangensa.
pomozno -/
theorem sin_t {x t : ℝ} (lo hi : ℝ) (h0 : 0 ≤ x) (h9 : x < 90) (h : tan (st x) = t) (h0' : 0 ≤ hi)
    (l : lo ^ 2 * (1 + t ^ 2) < t ^ 2) (u : t ^ 2 < hi ^ 2 * (1 + t ^ 2)) : lo < sin (st x) ∧ sin (st x) < hi := by
  have c := cos_poz h0 h9; have q := sin_sq_add_cos_sq (st x); have s := sin_nn h0 h9.le; rw [tan_eq_sin_div_cos, div_eq_iff c.ne'] at h
  have e : sin (st x) ^ 2 * (1 + t ^ 2) = t ^ 2 := by
    have : cos (st x) ^ 2 * (1 + t ^ 2) = 1 := by rw [h] at q; linarith
    calc sin (st x) ^ 2 * (1 + t ^ 2) = t ^ 2 * (cos (st x) ^ 2 * (1 + t ^ 2)) := by rw [h]; ring
      _ = t ^ 2 := by rw [this, mul_one]
  have p : 0 < 1 + t ^ 2 := by positivity
  constructor
  · exact lt_of_pow_lt_pow_left₀ 2 s (lt_of_mul_lt_mul_right (l.trans_eq e.symm) p.le)
  · exact lt_of_pow_lt_pow_left₀ 2 h0' (lt_of_mul_lt_mul_right (e.trans_lt u) p.le)

/-- Kot v stopinjah z danim sinusom. -/
noncomputable def ks (u : ℝ) : ℝ := arcsin u * 180 / π
/-- Kot v stopinjah z danim tangensom. -/
noncomputable def kt (t : ℝ) : ℝ := arctan t * 180 / π
/-- pomozno -/ theorem ks_p {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1) : 0 ≤ ks u ∧ ks u ≤ 90 ∧ sin (st (ks u)) = u := by
  have hp := pi_pos; have a := arcsin_nonneg.2 h0; have b := arcsin_le_pi_div_two u; refine ⟨by unfold ks; positivity, by unfold ks; rw [div_le_iff₀ hp]; linarith, ?_⟩
  rw [show st (ks u) = arcsin u by unfold st ks; field_simp, sin_arcsin (by linarith) h1]
/-- pomozno -/ theorem ks_o {u : ℝ} (h0 : 0 ≤ u) (h1 : u < 1) : ks u < 90 := by
  obtain ⟨-, b, c⟩ := ks_p h0 h1.le; refine lt_of_le_of_ne b fun e => ?_
  rw [e, s90] at c; linarith
/-- pomozno -/ theorem kt_p {t : ℝ} (h0 : 0 ≤ t) : 0 ≤ kt t ∧ kt t < 90 ∧ tan (st (kt t)) = t := by
  have hp := pi_pos; have a := arctan_nonneg.2 h0; have b := arctan_lt_pi_div_two t; refine ⟨by unfold kt; positivity, by unfold kt; rw [div_lt_iff₀ hp]; linarith, ?_⟩
  rw [show st (kt t) = arctan t by unfold st kt; field_simp, tan_arctan]
/-- Mejni kot obstaja pri prehodu v redkejšo snov.
pomozno -/
theorem mej_p {n₁ n₂ : ℝ} (h2 : 0 < n₂) (h : n₂ < n₁) : 0 ≤ ks (n₂ / n₁) ∧ ks (n₂ / n₁) ≤ 90 ∧ Lom n₁ n₂ (ks (n₂ / n₁)) 90 := by
  have h1 := h2.trans h; obtain ⟨a, b, c⟩ := ks_p (u := n₂ / n₁) (by positivity) ((div_le_one h1).2 h.le)
  exact ⟨a, b, by rw [c, s90]; field_simp, by norm_num, le_rfl⟩
/-- Pri mejnem kotu a: sin a = n₂/n₁; lomljeni žarek obstaja natanko do a (nad a ni nobenega kota, ki bi ustrezal lomnemu zakonu).
pomozno -/
theorem mejni {n₁ n₂ a : ℝ} (h1 : 0 < n₁) (h2 : 0 < n₂) (a0 : 0 ≤ a) (a9 : a ≤ 90) (h : Lom n₁ n₂ a 90) :
    sin (st a) = n₂ / n₁ ∧ ∀ x, 0 ≤ x → x ≤ 90 → ((∃ y, Lom n₁ n₂ x y) ↔ x ≤ a) ∧ (a < x → ∀ y : ℝ, n₁ * sin (st x) ≠ n₂ * sin y) := by
  have e := h.1; rw [s90, mul_one] at e; have k : ∀ x, 0 ≤ x → x ≤ 90 → a < x → ∀ y : ℝ, n₁ * sin (st x) ≠ n₂ * sin y := fun x _ x9 hx y hy => by
    have := mul_lt_mul_of_pos_left (sin_raste a0 hx x9) h1; have := mul_le_mul_of_nonneg_left (sin_le_one y) h2.le; linarith
  refine ⟨by rw [eq_div_iff h1.ne']; linarith, fun x x0 x9 => ⟨⟨fun ⟨y, hy⟩ => ?_, fun hx => ?_⟩, k x x0 x9⟩⟩
  · by_contra hh
    exact k x x0 x9 (not_le.1 hh) _ hy.1
  · refine ⟨_, lom_prica n₁ n₂ x h1.le h2 x0 x9 ?_⟩
    rw [← e]
    rcases hx.lt_or_eq with g | g
    · exact (mul_lt_mul_of_pos_left (sin_raste x0 g a9) h1).le
    · rw [g]
/-- pomozno -/ theorem mej2 : 0 < ks (1 / 2) ∧ ks (1 / 2) < 90 ∧ Lom 2 1 (ks (1 / 2)) 90 := by
  have h := mej_p one_pos one_lt_two; refine ⟨lt_of_le_of_ne h.1 fun e => ?_, ks_o (by norm_num) (by norm_num), h.2.2⟩
  have := h.2.2.1; rw [← e, s0, s90] at this; norm_num at this

/-! ## Žarki: lomni količnik, lom, totalni odboj -/

/-- Hitrost svetlobe v praznem prostoru, 3,00·10⁸ m/s. -/
noncomputable def c0 : ℝ := 3.00 * 10 ^ 8
/-- Razlaga 1: hitrost v snovi z n > 1 je manjša od c₀; za vodo (1,33) je med 2,25·10⁸ in 2,26·10⁸ m/s.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#hitrost-v-snovi
besedilo: »Svetloba ima v praznem prostoru hitrost $c_0 = 3{,}00 \cdot 10^8\,\mathrm{m/s}$, v snovi pa manjšo hitrost $c$« -/
theorem hitrost (n c : ℝ) (hc : 0 < c) (h : n = c0 / c) : c = c0 / n ∧ (1 < n ↔ c < c0) ∧ (n = 1.33 → 2.25 * 10 ^ 8 < c ∧ c < 2.26 * 10 ^ 8) := by
  have k : (0 : ℝ) < c0 := by norm_num [c0]
  have e : c = c0 / n := by rw [h]; field_simp
  refine ⟨e, by rw [h, one_lt_div hc], fun g => ?_⟩
  rw [e, g]; norm_num [c0]
example := hitrost 1.33 (c0 / 1.33) (by norm_num [c0]) (by norm_num [c0])
example := (hitrost 1.33 (c0 / 1.33) (by norm_num [c0]) (by norm_num [c0])).2.2 rfl
/-- Razlaga 1: hitrost v snovi je največ c₀, zato je n ≥ 1; enačaj je natanko pri c = c₀.
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lomni-kolicnik
besedilo: »$$n = \frac{c_0}{c} \ge 1.$$« -/
theorem lomni_kolicnik (n c₀ c : ℝ) (hc : 0 < c) (h' : c ≤ c₀) (h : n = c₀ / c) : 1 ≤ n ∧ (n = 1 ↔ c = c₀) := by
  subst h
  exact ⟨(one_le_div hc).2 h', by rw [div_eq_one_iff_eq hc.ne', eq_comm]⟩
example := lomni_kolicnik (3 / 2) 3 2 two_pos (by norm_num) rfl
/-- Razlaga 1: ista frekvenca ν v obeh snoveh, c₀ = λ₀ν in c = λν.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#valovna-dolzina
besedilo: »Pri prehodu v drugo snov se frekvenca ne spremeni, valovna dolžina pa se v snovi skrajša na $\lambda = \lambda_0/n$, kjer je $\lambda_0$ valovna dolžina v praznem prostoru.« -/
theorem valovna_dolzina (n c₀ c lam₀ lam ν : ℝ) (hc : 0 < c) (hν : 0 < ν) (h : n = c₀ / c) (h1 : c₀ = lam₀ * ν) (h2 : c = lam * ν) (hn : 1 < n) : lam = lam₀ / n ∧ lam < lam₀ := by
  have e : lam = lam₀ / n := by
    have : lam₀ = c₀ / ν := by rw [h1]; field_simp
    have : lam = c / ν := by rw [h2]; field_simp
    have : c₀ ≠ 0 := by rintro rfl; rw [zero_div] at h; linarith
    rw [‹lam₀ = _›, ‹lam = c / ν›, h]; field_simp
  have : 0 < lam := pos_of_mul_pos_left (h2 ▸ hc) hν.le; refine ⟨e, ?_⟩; have : lam₀ = lam * n := by rw [e]; field_simp
  rw [this]; nlinarith
example := valovna_dolzina 2 4 2 4 2 1 two_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Premisli: 650 nm v vodi; frekvenca ν je v obeh snoveh ista, valovna dolžina pa je krajša.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#rdeca-v-vodi
besedilo: »Valovna dolžina se v vodi sicer skrajša na $650/1{,}33 \approx 489\,\mathrm{nm}$, a to ni »modra« svetloba, saj ima nespremenjeno frekvenco rdeče.« -/
theorem rdeca_v_vodi (c₀ c lam ν : ℝ) (hc : 0 < c) (hν : 0 < ν) (h : 1.33 = c₀ / c) (h1 : c₀ = 650 * ν) (h2 : c = lam * ν) : lam = 650 / 1.33 ∧ |lam - 489| < 0.5 ∧ c₀ / 650 = c / lam := by
  have e := (valovna_dolzina 1.33 c₀ c 650 lam ν hc hν h h1 h2 (by norm_num)).1
  have : lam ≠ 0 := by rw [e]; norm_num
  exact ⟨e, by rw [e]; norm_num [abs_lt], by rw [h1, h2]; field_simp⟩
example := rdeca_v_vodi 650 (650 / 1.33) (650 / 1.33) 1 (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 2: hitrosti c₀/n₁ in c₀/n₂; med stikoma čela z mejo na razdalji l > 0 mineta v obeh snoveh enaka časa (poti l sin α in l sin β).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lomni-zakon
besedilo: »$$n_1\sin\alpha = n_2\sin\beta.$$« -/
theorem lomni_zakon (n₁ n₂ c₀ c₁ c₂ l α β : ℝ) (hl : 0 < l) (e1 : n₁ = c₀ / c₁) (e2 : n₂ = c₀ / c₂) (h : l * sin α / c₁ = l * sin β / c₂) : n₁ * sin α = n₂ * sin β := by
  have : sin α / c₁ = sin β / c₂ := by
    refine mul_left_cancel₀ hl.ne' ?_
    rw [← mul_div_assoc, ← mul_div_assoc, h]
  rw [e1, e2, div_mul_eq_mul_div, div_mul_eq_mul_div, mul_div_assoc, mul_div_assoc, this]
example := lomni_zakon 1 2 2 2 1 1 (π / 2) (π / 6) one_pos (by norm_num) (by norm_num) (by rw [sin_pi_div_two, sin_pi_div_six]; norm_num)
/-- Razlaga 2, izpeljava: v času t prepotuje rob čela c₁t, elementarni val c₂t; poti sta projekciji odseka (l, 0) na smer potovanja (sin, −cos).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#huygens
besedilo: »se elementarni val iz drugega roba, ki je mejo že zadel, v drugi snovi razširi do $c_2t$. Obe razdalji sta kateti pravokotnih trikotnikov s skupno hipotenuzo $l$ na meji, zato $c_1t = l\sin\alpha$ in $c_2t = l\sin\beta$. Kvocient da $\sin\alpha/\sin\beta = c_1/c_2 = n_2/n_1$.« -/
theorem huygens (n₁ n₂ c₀ c₁ c₂ l t α β : ℝ) (hl : 0 < l) (ht : 0 < t) (h1 : 0 < c₁) (h2 : 0 < c₂) (h0 : 0 < c₀) (e1 : n₁ = c₀ / c₁) (e2 : n₂ = c₀ / c₂)
    (a : c₁ * t = l * sin α + 0 * -cos α) (b : c₂ * t = l * sin β + 0 * -cos β) : c₁ * t = l * sin α ∧ c₂ * t = l * sin β ∧ sin α / sin β = c₁ / c₂ ∧ c₁ / c₂ = n₂ / n₁ := by
  rw [zero_mul, add_zero] at a b; have x : sin α = c₁ * t / l := by rw [a]; field_simp
  have y : sin β = c₂ * t / l := by rw [b]; field_simp
  exact ⟨a, b, by rw [x, y]; field_simp, by rw [e1, e2]; field_simp⟩
example := huygens 1 2 2 2 1 2 1 (π / 2) (π / 6) two_pos one_pos two_pos one_pos two_pos (by norm_num) (by norm_num) (by rw [sin_pi_div_two]; norm_num)
  (by rw [sin_pi_div_six]; norm_num)
/-- Razlaga 2: smer loma za 0 < α ≤ 90.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#smer-loma
besedilo: »Pri prehodu v optično gostejšo snov ($n_2 > n_1$) se žarek lomi **k pravokotnici**, pri prehodu v redkejšo pa **od nje**.« -/
theorem smer_loma (n₁ n₂ x y : ℝ) (h : Lom n₁ n₂ x y) (h1 : 0 < n₁) (h2 : 0 < n₂) (h0 : 0 < x) (hx : x ≤ 90) : (n₁ < n₂ → y < x) ∧ (n₂ < n₁ → x < y) :=
  ⟨lom_smer h h1 h0 hx, lom_smer' h h2 h0 hx⟩
example := smer_loma 1 2 30 _ (lom_prica' 1 2 30 one_pos one_le_two (by norm_num) (by norm_num)) one_pos two_pos (by norm_num) (by norm_num)
example := (smer_loma 1 2 30 _ (lom_prica' 1 2 30 one_pos one_le_two (by norm_num) (by norm_num)) one_pos two_pos (by norm_num) (by norm_num)).1 one_lt_two
/-- Razlaga 3: mejni kot a je vpadni kot z lomnim kotom 90°.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mejni-kot
besedilo: »$$\sin\alpha_m = \frac{n_2}{n_1}.$$« -/
theorem mejni_kot (n₁ n₂ a : ℝ) (h1 : 0 < n₁) (h : Lom n₁ n₂ a 90) : sin (st a) = n₂ / n₁ := by
  have e := h.1; rw [s90] at e; rw [eq_div_iff h1.ne']; linarith
example := mejni_kot 2 1 _ two_pos (mej_p one_pos one_lt_two).2.2
/-- Razlaga 3, izpeljava: n₁ > n₂ > 0; lomni kot je večji od vpadnega, 90° doseže pri mejnem kotu a, za večje vpadne kote pa lomni zakon nima rešitve.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#totalni-odboj
besedilo: »pri $n_1 > n_2$ je $\sin\beta = (n_1/n_2)\sin\alpha > \sin\alpha$, zato lomni kot doseže $90^\circ$ že pri $\sin\alpha = n_2/n_1$. Pri večjih vpadnih kotih bi moral biti $\sin\beta > 1$, lomljenega žarka ni« -/
theorem totalni_odboj (n₁ n₂ a : ℝ) (h2 : 0 < n₂) (h : n₂ < n₁) (a0 : 0 ≤ a) (a9 : a ≤ 90) (ha : Lom n₁ n₂ a 90) :
    sin (st a) = n₂ / n₁ ∧ (∀ x y, 0 < x → x ≤ 90 → Lom n₁ n₂ x y → sin (st y) = n₁ / n₂ * sin (st x) ∧ sin (st x) < sin (st y)) ∧
      ∀ x, a < x → x ≤ 90 → 1 < n₁ / n₂ * sin (st x) ∧ ∀ y : ℝ, n₁ * sin (st x) ≠ n₂ * sin y := by
  have h1 := h2.trans h; obtain ⟨e, k⟩ := mejni h1 h2 a0 a9 ha; refine ⟨e, fun x y x0 x9 l => ⟨?_, ?_⟩, fun x hx x9 => ⟨?_, (k x (a0.trans hx.le) x9).2 hx⟩⟩
  · rw [div_mul_eq_mul_div, l.1]; field_simp
  · exact sin_raste x0.le (lom_smer' l h2 x0 x9 h) l.2.2
  · have := sin_raste a0 hx x9
    rw [e, div_lt_iff₀ h1] at this; rw [div_mul_eq_mul_div, one_lt_div h2]; linarith
example := totalni_odboj 2 1 _ one_pos one_lt_two mej2.1.le mej2.2.1.le mej2.2.2
example := (totalni_odboj 2 1 _ one_pos one_lt_two mej2.1.le mej2.2.1.le mej2.2.2).2.1 _ 90 mej2.1 mej2.2.1.le mej2.2.2
example := (totalni_odboj 2 1 _ one_pos one_lt_two mej2.1.le mej2.2.1.le mej2.2.2).2.2 90 mej2.2.1 le_rfl

/-! ## Tanke leče -/
/-- Razlaga 5: žarek, ki na višini P vzporedno pade na lečo, teče po leči po premici P − (P/f)x in gre pri x = f skozi os; pri f < 0 gre skozi os le njegov podaljšek nazaj.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#gorisce
besedilo: »Zbiralna leča zbere vzporedne žarke v **gorišču** na razdalji $f$ (**goriščna razdalja**) za lečo; razpršilna leča jih razprši, kot da prihajajo iz navideznega gorišča pred njo, zato ji pripišemo $f < 0$.« -/
theorem gorisce (f P : ℝ) (hf : f ≠ 0) (hP : P ≠ 0) : (∀ x, P - P / f * x = 0 ↔ x = f) ∧ (f < 0 → ∀ x, 0 ≤ x → P - P / f * x ≠ 0) := by
  have k : ∀ x, P - P / f * x = 0 ↔ x = f := fun x => by
    rw [sub_eq_zero, div_mul_eq_mul_div, eq_div_iff hf, mul_right_inj' hP, eq_comm]
  exact ⟨k, fun h x hx e => by rw [(k x).1 e] at hx; linarith⟩
example := gorisce 10 2 (by norm_num) (by norm_num)
example := (gorisce (-10) 2 (by norm_num) (by norm_num)).2 (by norm_num)
/-- Razlaga 5: enačba leče za sliko iz obeh značilnih žarkov.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#enacba-lece
besedilo: »$$\frac{1}{a} + \frac{1}{b} = \frac{1}{f}.$$« -/
theorem enacba_lece (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) : 1 / a + 1 / b = 1 / f :=
  ((slika_iff f a P b y hf ha hP).1 h).2.1.symm
/-- pomozno -/ theorem sl1 : Slika 10 15 2 30 (-4) := by constructor <;> norm_num
/-- pomozno -/ theorem sl2 : Slika 10 6 2 (-15) 5 := by constructor <;> norm_num
/-- pomozno -/ theorem slr : Slika (-10) 10 2 (-5) 1 := by constructor <;> norm_num
example := enacba_lece 10 15 2 30 (-4) (by norm_num) (by norm_num) (by norm_num) sl1
/-- Realna slika zbiralne leče: a > f > 0.
pomozno -/
theorem realna {f a P b y : ℝ} (hf : 0 < f) (ha : f < a) (hP : 0 < P) (h : Slika f a P b y) : 0 < b ∧ y < 0 ∧ |y| / P = b / a ∧ |y| / P = (b - f) / f ∧ b * f = a * b - a * f := by
  have a0 := hf.trans ha; obtain ⟨h1, h2⟩ := slika_lin hf.ne' a0.ne' hP.ne' h; have q := sub_pos.2 ha; have b0 : 0 < b := pos_of_mul_pos_left (h1 ▸ by positivity) q.le
  have y0 : y < 0 := by rw [h.sredinski]; have : 0 < P / a * b := by positivity
                        linarith
  refine ⟨b0, y0, ?_, ?_, by linarith⟩ <;> rw [abs_of_neg y0]
  · rw [h.sredinski]; field_simp
  · rw [h.vzporedni]; field_simp; ring
/-- Razlaga 5, izpeljava: podobni trikotniki in enačba leče za a > f > 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#izpeljava-lece
besedilo: »žarek skozi središče leče gre naravnost, zato podobna trikotnika dasta $|y'|/y = b/a$. Žarek, vzporeden z osjo, gre za lečo skozi gorišče; trikotnika z vrhom v gorišču dasta $|y'|/y = (b - f)/f$. Iz $b/a = (b - f)/f$ sledi $bf = ab - af$, deljenje z $abf$ pa da enačbo leče.« -/
theorem izpeljava_lece (f a P b y : ℝ) (hf : 0 < f) (ha : f < a) (hP : 0 < P) (h : Slika f a P b y) :
    |y| / P = b / a ∧ |y| / P = (b - f) / f ∧ b / a = (b - f) / f ∧ b * f = a * b - a * f ∧ 1 / a + 1 / b = 1 / f := by
  obtain ⟨-, -, c, d, e⟩ := realna hf ha hP h; exact ⟨c, d, c ▸ d, e, enacba_lece f a P b y hf.ne' (hf.trans ha).ne' hP.ne' h⟩
example := izpeljava_lece 10 15 2 30 (-4) (by norm_num) (by norm_num) (by norm_num) sl1
/-- Razlaga 5: predznak b in lega slike (y < 0 obrnjena, y > 0 pokončna; b > 0 za lečo, b < 0 na strani predmeta).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vrsta-slike
besedilo: »Če dobimo $b > 0$, je slika **realna** (lahko jo ujamemo na zaslon) in obrnjena; če je $b < 0$, je slika **navidezna**, pokončna in na isti strani kot predmet« -/
theorem vrsta_slike (f a P b y : ℝ) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : (0 < b ↔ y < 0) ∧ (b < 0 ↔ 0 < y) := by
  have k : 0 < P / a := by positivity
  rw [h.sredinski, neg_mul, neg_neg_iff_pos, neg_pos, mul_pos_iff_of_pos_left k]; exact ⟨Iff.rfl, by constructor <;> intro g <;> nlinarith⟩
example := vrsta_slike 10 15 2 30 (-4) (by norm_num) (by norm_num) sl1
/-- Razlaga 5: povečava (razmerje višin slike in predmeta).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povecava
besedilo: »$$M = \frac{y'}{y} = -\frac{b}{a};$$« -/
theorem povecava (f a P b y M : ℝ) (hP : P ≠ 0) (h : Slika f a P b y) (hM : M = y / P) : M = -(b / a) := by
  rw [hM, h.sredinski]; field_simp
example := povecava 10 15 2 30 (-4) (-2) (by norm_num) sl1 (by norm_num)
/-- Razlaga 5: M < 0 natanko tedaj, ko je slika obrnjena.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#predznak-povecave
besedilo: »negativen predznak pomeni obrnjeno sliko« -/
theorem predznak (P y M : ℝ) (hP : 0 < P) (hM : M = y / P) : M < 0 ↔ y < 0 := by rw [hM, div_lt_iff₀ hP, zero_mul]
example := predznak 2 (-4) (-2) two_pos (by norm_num)
/-- Razlaga 5: tanka leča z goriščno razdaljo f žarku na višini h spremeni naklon s v s − h/f; druga leča tesno za prvo na isti višini. Enaka je eni leči z lomnostjo 1/f₁ + 1/f₂.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lomnosti-se-sestejejo
besedilo: »Lomnosti tankih leč, ki so tesno skupaj, se seštejejo.« -/
theorem lomnosti (f₁ f₂ f h s : ℝ) (hh : h ≠ 0) (e : s - h / f₁ - h / f₂ = s - h / f) : 1 / f = 1 / f₁ + 1 / f₂ := by
  refine mul_left_cancel₀ hh ?_
  have a : ∀ x : ℝ, h * (1 / x) = h / x := fun x => by ring
  rw [mul_add, a, a, a]; linarith
example := lomnosti 2 2 1 1 0 one_ne_zero (by norm_num)
/-- Razlaga 5: obosni žarek vzporedno z osjo na višini h; na prvi ploskvi (radij r₁) sta kota proti pravokotnici h/r₁ in s + h/r₁, na drugi s − h/r₂ in s' − h/r₂
(lomni zakon za majhne kote); žarek seka os pri f, torej h + s'f = 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#krivinska-radija
besedilo: »Goriščno razdaljo določajo krivinski radiji ploskev in lomni količnik: $1/f = (n - 1)(1/r_1 + 1/r_2)$ za izbočeni ploskvi v zraku« -/
theorem krivinska (n r₁ r₂ h s s' f : ℝ) (hh : h ≠ 0) (hf : f ≠ 0) (e1 : 1 * (0 + h / r₁) = n * (s + h / r₁)) (e2 : n * (s - h / r₂) = 1 * (s' - h / r₂))
    (e3 : h + s' * f = 0) : 1 / f = (n - 1) * (1 / r₁ + 1 / r₂) := by
  have a : s' = -(h * ((n - 1) * (1 / r₁ + 1 / r₂))) := by linear_combination -e1 - e2
  rw [a] at e3; rw [div_eq_iff hf]; refine mul_left_cancel₀ hh ?_; linarith
example := krivinska 1.5 1 1 1 (-1 / 3) (-1) 1 one_ne_zero one_ne_zero (by norm_num) (by norm_num) (by norm_num)

/-! ## Interferenca -/

/-- Dva enaka vala z razliko poti D sta ves čas v fazi: vsota je dvakratni val. -/
def Ojacitev (lam D : ℝ) : Prop := ∀ τ : ℝ, sin (2 * π * τ) + sin (2 * π * (τ - D / lam)) = 2 * sin (2 * π * τ)
/-- Dva enaka vala z razliko poti D se ves čas izničita. -/
def Oslabitev (lam D : ℝ) : Prop := ∀ τ : ℝ, sin (2 * π * τ) + sin (2 * π * (τ - D / lam)) = 0
/-- pomozno -/ theorem cetrt (x : ℝ) : sin (2 * π * (1 / 4)) = 1 ∧ sin (2 * π * (1 / 4 - x)) = cos (x * (2 * π)) := by
  rw [show 2 * π * (1 / 4) = π / 2 by ring, show 2 * π * (1 / 4 - x) = π / 2 - x * (2 * π) by ring, sin_pi_div_two_sub, sin_pi_div_two]
  exact ⟨rfl, rfl⟩
/-- pomozno -/ theorem tp : 2 * π ≠ 0 := by positivity
/-- pomozno -/ theorem oj_iff {lam : ℝ} (hl : lam ≠ 0) (D : ℝ) : Ojacitev lam D ↔ ∃ m : ℤ, D = m * lam := by
  constructor
  · intro h
    have h1 := h (1 / 4); rw [(cetrt 0).1, (cetrt _).2] at h1; obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (by linarith : cos (D / lam * (2 * π)) = 1)
    have e : (n : ℝ) = _ := mul_right_cancel₀ tp hn; exact ⟨n, by rw [e]; field_simp⟩
  · rintro ⟨m, rfl⟩ τ
    rw [mul_div_cancel_right₀ _ hl, show 2 * π * (τ - m) = 2 * π * τ - m * (2 * π) by ring, sin_sub_int_mul_two_pi]; ring
/-- pomozno -/ theorem os_iff {lam : ℝ} (hl : lam ≠ 0) (D : ℝ) : Oslabitev lam D ↔ ∃ m : ℤ, D = (m + 1 / 2) * lam := by
  constructor
  · intro h
    have h1 := h (1 / 4); rw [(cetrt 0).1, (cetrt _).2] at h1; obtain ⟨n, hn⟩ := (cos_eq_neg_one_iff).1 (by linarith : cos (D / lam * (2 * π)) = -1)
    refine ⟨n, ?_⟩
    have : D / lam = n + 1 / 2 := mul_right_cancel₀ tp (by rw [← hn]; ring)
    rw [← this]; field_simp
  · rintro ⟨m, rfl⟩ τ
    rw [mul_div_cancel_right₀ _ hl, show 2 * π * (τ - (m + 1 / 2)) = 2 * π * τ - m * (2 * π) - π by ring, sin_sub_pi, sin_sub_int_mul_two_pi]; ring
/-- Razlaga 6: ojačitev in oslabitev dveh enakih valov izvorov v fazi glede na razliko poti.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#interferenca
besedilo: »$$\Delta = m\lambda \;\;(\text{ojačitev}), \qquad \Delta = \left(m + \tfrac{1}{2}\right)\lambda \;\;(\text{oslabitev}), \qquad m = 0, \pm1, \pm2, \dots$$« -/
theorem interferenca (lam D : ℝ) (hl : lam ≠ 0) : (Ojacitev lam D ↔ ∃ m : ℤ, D = m * lam) ∧ (Oslabitev lam D ↔ ∃ m : ℤ, D = (m + 1 / 2) * lam) :=
  ⟨oj_iff hl D, os_iff hl D⟩
example := interferenca 1 2 one_ne_zero

/-- Pot od reže na višini h do oddaljene točke (X, Y) v smeri θ (projekcija na smer). -/
noncomputable def pot (X Y h θ : ℝ) : ℝ := X * cos θ + (Y - h) * sin θ
/-- pomozno -/ theorem pot_r (X Y h d θ : ℝ) : pot X Y (h - d) θ - pot X Y h θ = d * sin θ := by unfold pot; ring
/-- Razlaga 7: ojačitev valov iz rež na višinah h in h − d v smeri θ.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#dve-rezi
besedilo: »$$d\sin\theta = m\lambda.$$« -/
theorem dve_rezi (lam X Y h d θ : ℝ) (hl : lam ≠ 0) : Ojacitev lam (pot X Y (h - d) θ - pot X Y h θ) ↔ ∃ m : ℤ, d * sin θ = m * lam := by
  rw [pot_r]; exact oj_iff hl _
example := dve_rezi 1 5 5 1 1 1 one_ne_zero
/-- Napaka približka tan θ ≈ sin θ je največ tan θ·θ²/2.
pomozno -/
theorem priblizek (θ : ℝ) (h : cos θ ≠ 0) : |tan θ - sin θ| ≤ |tan θ| * (θ ^ 2 / 2) := by
  have : tan θ - sin θ = tan θ * (1 - cos θ) := by rw [tan_eq_sin_div_cos]; field_simp
  rw [this, abs_mul, abs_of_nonneg (show 0 ≤ 1 - cos θ by linarith [cos_le_one θ])]
  exact mul_le_mul_of_nonneg_left (by linarith [one_sub_sq_div_two_le_cos (x := θ)]) (abs_nonneg _)
/-- Razlaga 7, izpeljava: razlika poti je d sin θ, proga je pri y = L tan θ; približek L sin θ = mλL/d ima relativno napako največ θ²/2; v njem sta sosednji progi
narazen λL/d.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#razmik-prog
besedilo: »je razlika poti kateta $d\sin\theta$ pravokotnega trikotnika s hipotenuzo $d$. Pri majhnih kotih je $y_m = L\tan\theta_m \approx L\sin\theta_m = m\lambda L/d$, zato so proge enakomerno razmaknjene za $\Delta y = \lambda L/d$.« -/
theorem razmik_prog (lam L d θ θ' : ℝ) (m : ℤ) (hd : 0 < d) (hθ : cos θ ≠ 0) (h : d * sin θ = m * lam) (h' : d * sin θ' = (m + 1 : ℤ) * lam) :
    (∀ X Y h, pot X Y (h - d) θ - pot X Y h θ = d * sin θ) ∧ |L * tan θ - L * sin θ| ≤ |L * tan θ| * (θ ^ 2 / 2) ∧ L * sin θ = m * lam * L / d ∧
      L * sin θ' - L * sin θ = lam * L / d := by
  refine ⟨fun X Y h => pot_r X Y h d θ, ?_, ?_, ?_⟩
  · rw [← mul_sub, abs_mul, abs_mul, mul_assoc]; exact mul_le_mul_of_nonneg_left (priblizek θ hθ) (abs_nonneg _)
  · rw [eq_div_iff hd.ne']; linear_combination L * h
  · rw [eq_div_iff hd.ne']; push_cast at h'; linear_combination L * h' - L * h
example := razmik_prog 1 5 2 0 (π / 6) 0 two_pos (by norm_num) (by norm_num) (by rw [sin_pi_div_six]; norm_num)

/-- N valov iz enako razmaknjenih rež (sosednja razlika poti d sin θ) je ves čas v fazi: vsota je N-kratni val. -/
def Mrezica (N : ℕ) (lam d θ : ℝ) : Prop :=
  ∀ τ : ℝ, ∑ k ∈ Finset.range N, sin (2 * π * (τ - k * (d * sin θ / lam))) = N * sin (2 * π * τ)
/-- pomozno -/ theorem mr_iff {N : ℕ} (hN : 2 ≤ N) {lam : ℝ} (hl : lam ≠ 0) (d θ : ℝ) : Mrezica N lam d θ ↔ ∃ m : ℤ, d * sin θ = m * lam := by
  constructor
  · intro h
    have h1 := h (1 / 4); rw [(cetrt 0).1, mul_one] at h1
    simp only [(cetrt _).2] at h1
    have c : cos (d * sin θ / lam * (2 * π)) = 1 := by
      by_contra hh
      have l : ∑ k ∈ Finset.range N, cos (k * (d * sin θ / lam) * (2 * π)) < ∑ _k ∈ Finset.range N, (1 : ℝ) :=
        Finset.sum_lt_sum (fun k _ => cos_le_one _) ⟨1, Finset.mem_range.2 (by omega), by
          push_cast; rw [one_mul]; exact lt_of_le_of_ne (cos_le_one _) hh⟩
      rw [h1, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at l; exact lt_irrefl _ l
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 c; have e : (n : ℝ) = _ := mul_right_cancel₀ tp hn; exact ⟨n, by rw [e]; field_simp⟩
  · rintro ⟨m, hm⟩ τ
    rw [hm, mul_div_cancel_right₀ _ hl]; have : ∀ k ∈ Finset.range N, sin (2 * π * (τ - k * m)) = sin (2 * π * τ) := fun k _ => by
      have := sin_sub_int_mul_two_pi (2 * π * τ) (k * m)
      push_cast at this
      rw [← this]; congr 1; ring
    rw [Finset.sum_congr rfl this, Finset.sum_const, Finset.card_range, nsmul_eq_mul]
/-- Razlaga 8: 600 rež na mm; ojačitev N ≥ 2 rež pri istih kotih kot pri dveh režah; red m je po velikosti največ d/λ.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica
besedilo: »npr. $600$ rež na milimeter pomeni $d = 1{,}67\,\mu\mathrm{m}$). Ojačitve so pri istih kotih kot pri dveh režah, $d\sin\theta = m\lambda$« -/
theorem mrezica : |(0.001 / 600 : ℝ) - 1.67 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) ∧
    ∀ (N : ℕ) (lam d θ : ℝ), 2 ≤ N → 0 < lam → 0 < d → (Mrezica N lam d θ ↔ Ojacitev lam (d * sin θ)) ∧ (Mrezica N lam d θ ↔ ∃ m : ℤ, d * sin θ = m * lam) ∧
      (∀ m : ℤ, d * sin θ = m * lam → |(m : ℝ)| ≤ d / lam) ∧ sin θ ≤ 1 := by
  refine ⟨by norm_num [abs_lt], fun N lam d θ hN hl hd => ⟨by rw [mr_iff hN hl.ne', oj_iff hl.ne'], mr_iff hN hl.ne' d θ, fun m h => ?_, sin_le_one θ⟩⟩
  rw [le_div_iff₀ hl]
  calc |(m : ℝ)| * lam = |(m : ℝ) * lam| := by rw [abs_mul, abs_of_pos hl]
    _ = d * |sin θ| := by rw [← h, abs_mul, abs_of_pos hd]
    _ ≤ d := by nlinarith [abs_sin_le_one θ]
example := mrezica.2 2 1 1 (π / 2) le_rfl one_pos one_pos
example := (mrezica.2 2 1 1 (π / 2) le_rfl one_pos one_pos).2.2.1 1 (by rw [sin_pi_div_two]; norm_num)

/-- Valova, odbita na zgornji in spodnji ploskvi plasti z lomnim količnikom n in debelino h: drugi prepotuje v plasti (valovna dolžina lam₀/n) pot 2h več;
k₁, k₂ ∈ {0, 1} povesta, ali se pri odboju faza spremeni za π. -/
noncomputable def odbita (lam₀ n h : ℝ) (k₁ k₂ : ℕ) (τ : ℝ) : ℝ := sin (2 * π * τ - k₁ * π) + sin (2 * π * (τ - 2 * h / (lam₀ / n)) - k₂ * π)
/-- pomozno -/ theorem odb (lam₀ n h : ℝ) (k₁ k₂ : ℕ) (τ : ℝ) : odbita lam₀ n h k₁ k₂ τ = (-1) ^ k₁ * sin (2 * π * τ) + (-1) ^ k₂ * sin (2 * π * (τ - 2 * n * h / lam₀)) := by
  rw [odbita, sin_sub_nat_mul_pi, sin_sub_nat_mul_pi, div_div_eq_mul_div]; congr 5; ring
/-- pomozno -/ theorem milnica {lam₀ : ℝ} (hl : lam₀ ≠ 0) (n h : ℝ) : (∀ τ, odbita lam₀ n h 1 0 τ = 2 * sin (2 * π * τ - π)) ↔ ∃ m : ℤ, 2 * n * h = (m + 1 / 2) * lam₀ := by
  rw [← os_iff hl]; refine forall_congr' fun τ => ?_
  rw [odb, sin_sub_pi]; constructor <;> intro g <;> linarith
/-- pomozno -/ theorem protiodbojna {lam₀ : ℝ} (hl : lam₀ ≠ 0) (n h : ℝ) : (∀ τ, odbita lam₀ n h 1 1 τ = 0) ↔ ∃ m : ℤ, 2 * n * h = (m + 1 / 2) * lam₀ := by
  rw [← os_iff hl]; refine forall_congr' fun τ => ?_
  rw [odb]; constructor <;> intro g <;> linarith
/-- pomozno -/ theorem najtanjsa {lam₀ n : ℝ} (hl : 0 < lam₀) (hn : 0 < n) : IsLeast {h | 0 < h ∧ ∀ τ, odbita lam₀ n h 1 1 τ = 0} (lam₀ / (4 * n)) := by
  constructor
  · exact ⟨by positivity, (protiodbojna hl.ne' n _).2 ⟨0, by push_cast; field_simp; norm_num⟩⟩
  · rintro h ⟨h0, k⟩
    obtain ⟨m, e⟩ := (protiodbojna hl.ne' n h).1 k; have p : 0 < (m + 1 / 2 : ℝ) * lam₀ := by rw [← e]; positivity
    have q : (0 : ℝ) < m + 1 / 2 := pos_of_mul_pos_left p hl.le; have : 0 ≤ m := by
      by_contra hh
      have : (m : ℝ) ≤ -1 := by exact_mod_cast (by omega : m ≤ -1)
      linarith
    have : (0 : ℝ) ≤ m := by exact_mod_cast this
    rw [div_le_iff₀ (by positivity)]; nlinarith
/-- Razlaga 9: milnica (fazni skok le pri prvem odboju, ojačitev odbite svetlobe) in protiodbojna plast (skok pri obeh, oslabitev).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#tanke-plasti
besedilo: »Pri pravokotnem vpadu je razlika poti $2nh$, pri odboju na optično gostejši snovi pa se faza dodatno spremeni za $\pi$, kar ustreza pol valovne dolžine. Pri plasti v zraku (milnica) ima ta skok le en odboj, zato je odbita svetloba ojačena pri $2nh = (m + \tfrac{1}{2})\lambda_0$. Pri protiodbojni plasti na steklu ($n_\mathrm{zrak} < n < n_\mathrm{steklo}$) ga imata oba odboja, zato je odbita svetloba oslabljena pri $2nh = (m + \tfrac{1}{2})\lambda_0$, najtanjša plast ima $h = \lambda_0/(4n)$« -/
theorem tanke_plasti (lam₀ n h : ℝ) (hl : 0 < lam₀) (hn : 0 < n) : ((∀ τ, odbita lam₀ n h 1 0 τ = 2 * sin (2 * π * τ - π)) ↔ ∃ m : ℤ, 2 * n * h = (m + 1 / 2) * lam₀) ∧
    ((∀ τ, odbita lam₀ n h 1 1 τ = 0) ↔ ∃ m : ℤ, 2 * n * h = (m + 1 / 2) * lam₀) ∧ IsLeast {h | 0 < h ∧ ∀ τ, odbita lam₀ n h 1 1 τ = 0} (lam₀ / (4 * n)) :=
  ⟨milnica hl.ne' n h, protiodbojna hl.ne' n h, najtanjsa hl hn⟩
example := tanke_plasti 550 1.38 100 (by norm_num) (by norm_num)

/-! ## Uklon -/

/-- V smeri θ za režo širine D je tema: vsota valov iz vseh točk reže je ves čas nič. -/
def tema (lam D θ : ℝ) : Prop := ∀ τ : ℝ, ∫ y in (0 : ℝ)..D, sin (2 * π * (τ - y * sin θ / lam)) = 0
/-- pomozno -/ theorem tema_iff {lam D : ℝ} (hl : 0 < lam) (hD : 0 < D) (θ : ℝ) : tema lam D θ ↔ ∃ m : ℤ, m ≠ 0 ∧ D * sin θ = m * lam := by
  have hp := pi_pos
  unfold tema
  generalize sin θ = s
  rcases eq_or_ne s 0 with rfl | hs
  · constructor
    · intro h
      have h1 := h (1 / 4)
      simp only [mul_zero, zero_div, sub_zero, (cetrt 0).1, intervalIntegral.integral_const, smul_eq_mul, mul_one] at h1
      linarith
    · rintro ⟨m, m0, h⟩
      rw [mul_zero, eq_comm, mul_eq_zero] at h; exact absurd (h.resolve_right hl.ne') (by exact_mod_cast m0)
  have hk : 2 * π * s / lam ≠ 0 := div_ne_zero (mul_ne_zero tp hs) hl.ne'; have I : ∀ τ : ℝ, ∫ y in (0 : ℝ)..D, sin (2 * π * (τ - y * s / lam)) =
      (cos (2 * π * τ - D * s / lam * (2 * π)) - cos (2 * π * τ)) / (2 * π * s / lam) := by
    intro τ
    have d : ∀ y ∈ Set.uIcc (0 : ℝ) D, HasDerivAt (fun y => cos (2 * π * (τ - y * s / lam)) / (2 * π * s / lam))
        (sin (2 * π * (τ - y * s / lam))) y := by
      intro y _
      have := ((((((hasDerivAt_id' y).mul_const s).div_const lam).const_sub τ).const_mul (2 * π)).cos).div_const (2 * π * s / lam); refine this.congr_deriv ?_
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (by apply Continuous.intervalIntegrable; fun_prop), ← sub_div]
    congr 3 <;> ring
  simp only [I]
  constructor
  · intro h
    have h1 := (div_eq_zero_iff.1 (h 0)).resolve_right hk; rw [mul_zero, cos_zero, zero_sub, cos_neg, sub_eq_zero] at h1; obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h1
    have e : (n : ℝ) = D * s / lam := mul_right_cancel₀ tp hn; refine ⟨n, fun n0 => ?_, by rw [e]; field_simp⟩
    rw [n0, Int.cast_zero, eq_comm] at e; exact div_ne_zero (mul_ne_zero hD.ne' hs) hl.ne' e
  · rintro ⟨n, -, hn⟩ τ
    rw [show D * s / lam = n by rw [hn]; field_simp, cos_sub_int_mul_two_pi, sub_self, zero_div]
/-- Razlaga 10: temne proge reže; prva je pri sin θ = λ/D (polširina osrednje proge); pri D sin θ = λ se točka y zgornje polovice izniči s točko y + D/2.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#uklon-na-rezi
besedilo: »Pri reži s širino $D$ so temne proge pri $D\sin\theta = m\lambda$ ($m = \pm1, \pm2, \dots$); osrednja svetla proga ima kotno polširino $\sin\theta \approx \lambda/D$. *Utemeljitev* prvega minimuma: režo razdelimo na polovici; pri $D\sin\theta = \lambda$ ima vsak žarek iz zgornje polovice v spodnji partnerja z razliko poti $\lambda/2$, zato se paroma oslabijo« -/
theorem uklon (lam D θ : ℝ) (hl : 0 < lam) (hD : 0 < D) : (tema lam D θ ↔ ∃ m : ℤ, m ≠ 0 ∧ D * sin θ = m * lam) ∧ (tema lam D θ → lam / D ≤ |sin θ|) ∧ (sin θ = lam / D → tema lam D θ) ∧
    (D * sin θ = lam → D / 2 * sin θ = lam / 2 ∧ ∀ y τ, sin (2 * π * (τ - y * sin θ / lam)) + sin (2 * π * (τ - (y + D / 2) * sin θ / lam)) = 0) := by
  refine ⟨tema_iff hl hD θ, fun h => ?_, fun h => (tema_iff hl hD θ).2 ⟨1, one_ne_zero, by rw [h]; push_cast; field_simp⟩, fun h => ⟨by linarith, fun y τ => ?_⟩⟩
  · obtain ⟨m, m0, e⟩ := (tema_iff hl hD θ).1 h
    have : (1 : ℝ) ≤ |(m : ℝ)| := by exact_mod_cast Int.one_le_abs m0
    rw [div_le_iff₀ hD]
    calc lam ≤ |(m : ℝ)| * lam := by nlinarith
      _ = |D * sin θ| := by rw [e, abs_mul, abs_of_pos hl]
      _ = |sin θ| * D := by rw [abs_mul, abs_of_pos hD, mul_comm]
  · have : (y + D / 2) * sin θ / lam = y * sin θ / lam + 1 / 2 := by
      rw [add_mul, add_div, show D / 2 * sin θ = lam / 2 by linarith]; field_simp
    rw [this, show 2 * π * (τ - (y * sin θ / lam + 1 / 2)) = 2 * π * (τ - y * sin θ / lam) - π by ring, sin_sub_pi]; ring
example := uklon 1 2 (π / 6) one_pos two_pos
example := (uklon 1 2 (π / 6) one_pos two_pos).2.1 ((uklon 1 2 (π / 6) one_pos two_pos).2.2.1 sin_pi_div_six)
example := (uklon 1 2 (π / 6) one_pos two_pos).2.2.2 (by rw [sin_pi_div_six]; norm_num)
/-- Premisli: mejni kot θ ∈ [0, π/2] s sin θ = 1,22λ/D; krajša valovna dolžina da manjši kot.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#modra-locljivost
besedilo: »Mejni kot je sorazmeren z $\lambda/D$, zato krajša valovna dolžina pomeni manjši mejni kot in ločitev bližjih točk.« -/
theorem modra (lam lam' D θ θ' : ℝ) (hD : 0 < D) (h : lam < lam') (a : 0 ≤ θ) (a' : θ ≤ π / 2) (b : 0 ≤ θ') (b' : θ' ≤ π / 2)
    (e : sin θ = 1.22 * lam / D) (e' : sin θ' = 1.22 * lam' / D) : sin θ = 1.22 * (lam / D) ∧ θ < θ' := by
  refine ⟨by rw [e]; ring, ?_⟩
  have hp := pi_pos; refine (strictMonoOn_sin.lt_iff_lt ⟨by linarith, a'⟩ ⟨by linarith, b'⟩).1 ?_
  rw [e, e']; gcongr
example := modra 0 1 2.44 0 (π / 6) (by norm_num) one_pos le_rfl (by positivity) (by positivity) (by linarith [pi_pos]) (by norm_num) (by rw [sin_pi_div_six]; norm_num)

/-! ## Primer 1 -/
/-- pomozno -/ theorem s40 : 0.642787 < sin (st 40) ∧ sin (st 40) < 0.642788 := sin_meja 40 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 1, obrazca: iz lomnega zakona in iz pogoja za lomni kot 90° pri prehodu iz vode v zrak.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lom-obrazca
besedilo: »$n_1\sin\alpha = n_2\sin\beta$, $\sin\alpha_m = n_\mathrm{zrak}/n_\mathrm{voda}$« -/
theorem lom_obrazca (nz nv x y a : ℝ) (hv : 0 < nv) (h : Lom nz nv x y) (h' : Lom nv nz a 90) : nz * sin (st x) = nv * sin (st y) ∧ sin (st a) = nz / nv :=
  ⟨h.1, mejni_kot nv nz a hv h'⟩
example := lom_obrazca 1 2 30 _ _ two_pos (lom_prica' 1 2 30 one_pos one_le_two (by norm_num) (by norm_num)) (mej_p one_pos one_lt_two).2.2
/-- pomozno -/ theorem voda {y : ℝ} (h : Lom 1.00 1.33 40 y) : sin (st y) = 1.00 * sin (st 40) / 1.33 ∧ 0.4832 < sin (st y) ∧ sin (st y) < 0.4834 := by
  have a := s40; have e := h.1; norm_num at e a ⊢; refine ⟨?_, ?_, ?_⟩ <;> linarith [a.1, a.2]
/-- pomozno -/ theorem voda_p : Lom 1.00 1.33 40 (arcsin (1.00 * sin (st 40) / 1.33) * 180 / π) := lom_prica' 1.00 1.33 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 1: sinus lomnega kota.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lom-sinus
besedilo: »Iz lomnega zakona: $\sin\beta = 1{,}00 \cdot \sin 40^\circ/1{,}33 = 0{,}643/1{,}33 \approx 0{,}483$.« -/
theorem lom_sinus (y : ℝ) (h : Lom 1.00 1.33 40 y) : sin (st y) = 1.00 * sin (st 40) / 1.33 ∧ |sin (st 40) - 0.643| < 0.0005 ∧ |(0.643 / 1.33 : ℝ) - 0.483| < 0.0005 ∧
    |sin (st y) - 0.483| < 0.0005 := by
  obtain ⟨a, b⟩ := s40; obtain ⟨e, c, d⟩ := voda h; refine ⟨e, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := lom_sinus _ voda_p
/-- Primer 1: lomni kot, manjši od vpadnega.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lom-kot
besedilo: »$\beta = \arcsin 0{,}483 \approx 28{,}9^\circ$. Kot je manjši od vpadnega, ker se žarek lomi k pravokotnici.« -/
theorem lom_kot (y : ℝ) (h : Lom 1.00 1.33 40 y) : |y - 28.9| < 0.05 ∧ y < 40 := by
  obtain ⟨-, a, b⟩ := voda h; have k := kot 28.85 28.95 h.2.1 h.2.2 rfl (by norm_num) (by norm_num) (by norm_num)
    ((sin_meja 28.85 0 0.4826 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by linarith))
    (lt_trans (by linarith) (sin_meja 28.95 0.4839 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  exact ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by linarith [k.2]⟩
example := lom_kot _ voda_p
/-- pomozno -/ theorem mv {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) : 48.75 < a ∧ a < 48.76 :=
  kot _ _ h0 h9 (mejni_kot _ _ a (by norm_num) h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 48.75 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja 48.76 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem mv_p : 0 ≤ ks (1.00 / 1.33) ∧ ks (1.00 / 1.33) ≤ 90 ∧ Lom 1.33 1.00 (ks (1.00 / 1.33)) 90 := mej_p (by norm_num) (by norm_num)
/-- Primer 1: mejni kot iz vode v zrak (na dve decimalki 48,75, na desetinko navzgor zaokroženo 48,8).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lom-mejni
besedilo: »Mejni kot: $\sin\alpha_m = 1{,}00/1{,}33 \approx 0{,}752$, torej $\alpha_m \approx 48{,}8^\circ$; pri tem vpadnem kotu je lomni kot $90^\circ$, $\sin 90^\circ = 1$.« -/
theorem lom_mejni (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.33 1.00 a 90) : sin (st a) = 1.00 / 1.33 ∧ |(1.00 / 1.33 : ℝ) - 0.752| < 0.0005 ∧ |a - 48.8| < 0.05 ∧ sin (st 90) = 1 := by
  have k := mv h0 h9 h; exact ⟨mejni_kot _ _ a (by norm_num) h, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2], s90⟩
example := lom_mejni _ mv_p.1 mv_p.2.1 mv_p.2.2
/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#lom-odgovor
besedilo: »žarek se v vodi lomi pod kotom približno $28{,}9^\circ$; pri prehodu iz vode v zrak pride do totalnega odboja pri vpadnih kotih nad približno $48{,}8^\circ$.« -/
theorem lom_odgovor (y a : ℝ) (h : Lom 1.00 1.33 40 y) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h' : Lom 1.33 1.00 a 90) : |y - 28.9| < 0.05 ∧ |a - 48.8| < 0.05 ∧
    ∀ x, 0 ≤ x → x ≤ 90 → ((¬∃ z, Lom 1.33 1.00 x z) ↔ a < x) :=
  ⟨(lom_kot y h).1, (lom_mejni a h0 h9 h').2.2.1, fun x x0 x9 => by rw [((mejni (by norm_num) (by norm_num) h0 h9 h').2 x x0 x9).1, not_le]⟩
example := lom_odgovor _ _ voda_p mv_p.1 mv_p.2.1 mv_p.2.2
example := (lom_odgovor _ _ voda_p mv_p.1 mv_p.2.1 mv_p.2.2).2.2 60 (by norm_num) (by norm_num)

/-! ## Primer 2 -/
/-- Primer 2, obrazci: iz slike in M = y'/y.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-obrazci
besedilo: »$\dfrac{1}{a} + \dfrac{1}{b} = \dfrac{1}{f}$, $M = -\dfrac{b}{a}$, $y' = My$« -/
theorem leca_obrazci (f a P b y M : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) (hM : M = y / P) : 1 / a + 1 / b = 1 / f ∧ M = -(b / a) ∧ y = M * P :=
  ⟨enacba_lece f a P b y hf ha hP h, povecava f a P b y M hP h hM, by rw [hM]; field_simp⟩
example := leca_obrazci 10 15 2 30 (-4) (-2) (by norm_num) (by norm_num) (by norm_num) sl1 (by norm_num)
/-- pomozno -/ theorem l1 {b y : ℝ} (h : Slika 10 15 2.0 b y) : b = 30 ∧ y = -4 := by
  obtain ⟨p, q⟩ := slika_lin (by norm_num) (by norm_num) (by norm_num) h
  constructor <;> linarith
/-- pomozno -/ theorem l2 {b y : ℝ} (h : Slika 10 6.0 2.0 b y) : b = -15 ∧ y = 5 := by
  obtain ⟨p, q⟩ := slika_lin (by norm_num) (by norm_num) (by norm_num) h
  constructor <;> linarith
/-- pomozno -/ theorem l1p : Slika 10 15 2.0 30 (-4) := by constructor <;> norm_num
/-- pomozno -/ theorem l2p : Slika 10 6.0 2.0 (-15) 5 := by constructor <;> norm_num
/-- Primer 2, prva lega (dolžine v cm); za vsako zbiralno lečo je slika za lečo natanko pri a > f.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-prva-lega
besedilo: »Prva lega, iz enačbe leče: $1/b = 1/10 - 1/15 = 1/30\,\mathrm{cm^{-1}}$, torej $b = 30\,\mathrm{cm}$; slika je za lečo, ker je predmet dlje od gorišča.« -/
theorem leca_prva (b y : ℝ) (h : Slika 10 15 2.0 b y) : 1 / b = 1 / 10 - 1 / 15 ∧ (1 / 10 - 1 / 15 : ℝ) = 1 / 30 ∧ b = 30 ∧
    ∀ f a P b y : ℝ, 0 < f → 0 < a → 0 < P → Slika f a P b y → (0 < b ↔ f < a) := by
  have e := (l1 h).1; refine ⟨by rw [e]; norm_num, by norm_num, e, fun f a P b y hf ha hP s => ?_⟩
  have k := (slika_lin hf.ne' ha.ne' hP.ne' s).1; have q : 0 < a * f := by positivity
  constructor
  · intro g; by_contra hh; nlinarith
  · intro g; by_contra hh; nlinarith
example := leca_prva 30 (-4) l1p
example := (leca_prva 30 (-4) l1p).2.2.2 10 15 2 30 (-4) (by norm_num) (by norm_num) (by norm_num) sl1
/-- Primer 2: povečava in velikost v prvi legi: slika je za lečo, obrnjena, dvakrat tolikšna.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-prva-povecava
besedilo: »$M = -30/15 = -2{,}0$, $y' = -2{,}0 \cdot 2{,}0\,\mathrm{cm} = -4{,}0\,\mathrm{cm}$. Slika je realna, obrnjena (negativna povečava) in dvakrat povečana.« -/
theorem leca_prva_povecava (b y M : ℝ) (h : Slika 10 15 2.0 b y) (hM : M = y / 2.0) : M = -30 / 15 ∧ M = -2.0 ∧ y = -2.0 * 2.0 ∧ y = -4.0 ∧ 0 < b ∧ y < 0 ∧ |y| = 2 * 2.0 := by
  obtain ⟨rfl, rfl⟩ := l1 h; rw [hM]; norm_num
example := leca_prva_povecava 30 (-4) (-2) l1p (by norm_num)
/-- Primer 2, druga lega.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-druga-lega
besedilo: »Druga lega: $1/b = 1/10 - 1/6{,}0 = -1/15\,\mathrm{cm^{-1}}$, torej $b = -15\,\mathrm{cm}$; $b$ je negativen, ker je predmet znotraj goriščne razdalje.« -/
theorem leca_druga (b y : ℝ) (h : Slika 10 6.0 2.0 b y) : 1 / b = 1 / 10 - 1 / 6.0 ∧ (1 / 10 - 1 / 6.0 : ℝ) = -1 / 15 ∧ b = -15 ∧ b < 0 ∧
    ∀ f a P b y : ℝ, 0 < a → a < f → 0 < P → Slika f a P b y → b < 0 := by
  obtain ⟨rfl, -⟩ := l2 h; exact ⟨by norm_num, by norm_num, rfl, by norm_num, fun f a P b y ha hf hP s => (lupa ha hf hP s).1⟩
example := leca_druga (-15) 5 l2p
example := (leca_druga (-15) 5 l2p).2.2.2.2 10 6 2 (-15) 5 (by norm_num) (by norm_num) (by norm_num) sl2
/-- Primer 2: povečava in velikost v drugi legi.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-druga-povecava
besedilo: »$M = -(-15)/6{,}0 = 2{,}5$, $y' = 5{,}0\,\mathrm{cm}$. Slika je navidezna, pokončna, $2{,}5$-krat povečana in leži $15\,\mathrm{cm}$ pred lečo, na strani predmeta« -/
theorem leca_druga_povecava (b y M : ℝ) (h : Slika 10 6.0 2.0 b y) (hM : M = y / 2.0) : M = -(-15) / 6.0 ∧ M = 2.5 ∧ y = 5.0 ∧ 0 < y ∧ b = -15 := by
  obtain ⟨rfl, rfl⟩ := l2 h; rw [hM]; norm_num
example := leca_druga_povecava (-15) 5 2.5 l2p (by norm_num)
/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#leca-odgovor
besedilo: »v prvem primeru nastane realna obrnjena slika $30\,\mathrm{cm}$ za lečo, visoka $4{,}0\,\mathrm{cm}$; v drugem navidezna pokončna slika $15\,\mathrm{cm}$ pred lečo, visoka $5{,}0\,\mathrm{cm}$.« -/
theorem leca_odgovor (b y b' y' : ℝ) (h : Slika 10 15 2.0 b y) (h' : Slika 10 6.0 2.0 b' y') : (b = 30 ∧ y < 0 ∧ |y| = 4.0) ∧ b' = -15 ∧ 0 < y' ∧ y' = 5.0 := by
  obtain ⟨rfl, rfl⟩ := l1 h; obtain ⟨rfl, rfl⟩ := l2 h'; norm_num
example := leca_odgovor 30 (-4) (-15) 5 l1p l2p

/-! ## Primer 3 -/

/-- Konstanta mrežice s 600 režami na milimeter. -/
noncomputable def dm : ℝ := 0.001 / 600
/-- Valovna dolžina zelenega laserja. -/
noncomputable def lz : ℝ := 5.32 * 10 ^ (-7 : ℤ)
/-- Smer x stopinj je ojačitev reda m mrežice dm. -/
def Red (lam : ℝ) (m : ℕ) (x : ℝ) : Prop := 0 ≤ x ∧ x < 90 ∧ dm * sin (st x) = m * lam
/-- pomozno -/ theorem red_s {lam x : ℝ} {m : ℕ} (h : Red lam m x) : sin (st x) = m * lam / dm := by
  have : (0 : ℝ) < dm := by norm_num [dm]
  rw [← h.2.2]; field_simp
/-- pomozno -/ theorem red_p {lam : ℝ} {m : ℕ} (hl : 0 < lam) (h : m * lam / dm < 1) : Red lam m (ks (m * lam / dm)) := by
  have hd : (0 : ℝ) < dm := by norm_num [dm]
  have h0 : 0 ≤ m * lam / dm := by positivity
  obtain ⟨a, -, c⟩ := ks_p h0 h.le; exact ⟨a, ks_o h0 h, by rw [c]; field_simp⟩
/-- pomozno -/ theorem rz (m : ℕ) (hm : m ≤ 3) : Red lz m (ks (m * lz / dm)) := by
  refine red_p (by norm_num [lz]) ?_
  have : (m : ℝ) ≤ 3 := by exact_mod_cast hm
  rw [div_lt_one (by norm_num [dm]), lz, dm]; norm_num; linarith
/-- Primer 3, obrazci: žarek iz sredine mrežice v smeri θ (0 ≤ θ < 90) zadene zaslon x = L na višini y; ojačitev reda m ≥ 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-obrazci
besedilo: »$d\sin\theta_m = m\lambda$, $y_m = L\tan\theta_m$, $m_{\max} \le d/\lambda$« -/
theorem mrezica_obrazci (N m : ℕ) (lam d L θ y r : ℝ) (hN : 2 ≤ N) (hl : 0 < lam) (hd : 0 < d) (h0 : 0 ≤ θ) (h9 : θ < 90) (hx : r * cos (st θ) = L)
    (hy : r * sin (st θ) = y) : (d * sin (st θ) = m * lam → Mrezica N lam d (st θ) ∧ m ≤ d / lam) ∧ y = L * tan (st θ) := by
  have c := cos_poz h0 h9; refine ⟨fun h => ⟨(mr_iff hN hl.ne' d _).2 ⟨m, by rw [h]; push_cast; rfl⟩, ?_⟩, ?_⟩
  · rw [le_div_iff₀ hl, ← h]; nlinarith [sin_le_one (st θ)]
  · rw [← hx, ← hy, tan_eq_sin_div_cos]; field_simp
example := mrezica_obrazci 2 0 1 1 1 0 0 1 le_rfl one_pos one_pos le_rfl (by norm_num) (by simp [st]) (by simp [st])
example := (mrezica_obrazci 2 0 1 1 1 0 0 1 le_rfl one_pos one_pos le_rfl (by norm_num) (by simp [st]) (by simp [st])).1 (by simp [st])
/-- Primer 3: konstanta mrežice, če je 600 razmikov d dolgih 1 mm.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-konstanta
besedilo: »Konstanta mrežice: $d = 1\,\mathrm{mm}/600 \approx 1{,}667 \cdot 10^{-6}\,\mathrm{m}$, ker je na milimetru $600$ enako razmaknjenih rež.« -/
theorem mrezica_konstanta (d : ℝ) (h : 600 * d = 0.001) : d = 0.001 / 600 ∧ |d - 1.667 * 10 ^ (-6 : ℤ)| < 0.0005 * 10 ^ (-6 : ℤ) := by
  have : d = 0.001 / 600 := by linarith
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩
example := mrezica_konstanta (0.001 / 600) (by norm_num)
/-- pomozno -/ theorem z1 {x : ℝ} (h : Red lz 1 x) : sin (st x) = 0.3192 := by rw [red_s h]; norm_num [lz, dm]
/-- pomozno -/ theorem z2 {x : ℝ} (h : Red lz 2 x) : sin (st x) = 0.6384 := by rw [red_s h]; norm_num [lz, dm]
/-- pomozno -/ theorem z3 {x : ℝ} (h : Red lz 3 x) : sin (st x) = 0.9576 := by rw [red_s h]; norm_num [lz, dm]
/-- pomozno -/ theorem k1 {x : ℝ} (h : Red lz 1 x) : 18.55 < x ∧ x < 18.65 :=
  kot _ _ h.1 h.2.1.le (z1 h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 18.55 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja 18.65 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem k2 {x : ℝ} (h : Red lz 2 x) : 39.65 < x ∧ x < 39.75 :=
  kot _ _ h.1 h.2.1.le (z2 h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 39.65 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja 39.75 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem k3 {x : ℝ} (h : Red lz 3 x) : 73.25 < x ∧ x < 73.35 :=
  kot _ _ h.1 h.2.1.le (z3 h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja' 73.25 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja' 73.35 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- Primer 3: prvi red (natančna vrednost sinusa je 0,3192).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-prvi-red
besedilo: »Prvi red: $\sin\theta_1 = 5{,}32 \cdot 10^{-7}/1{,}667 \cdot 10^{-6} \approx 0{,}319$, $\theta_1 \approx 18{,}6^\circ$.« -/
theorem mrezica_prvi (θ₁ : ℝ) (h : Red lz 1 θ₁) : |(5.32 * 10 ^ (-7 : ℤ) / (1.667 * 10 ^ (-6 : ℤ)) : ℝ) - 0.319| < 0.0005 ∧ |sin (st θ₁) - 0.319| < 0.0005 ∧ |θ₁ - 18.6| < 0.05 := by
  have k := k1 h; refine ⟨by norm_num [abs_lt], by rw [z1 h]; norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
example := mrezica_prvi _ (rz 1 (by norm_num))
/-- Primer 3: drugi red.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-drugi-red
besedilo: »Drugi red: $\sin\theta_2 = 0{,}638$, $\theta_2 \approx 39{,}7^\circ$; sinus je dvakrat večji, ker je $m = 2$, kot sam pa ni dvakrat večji.« -/
theorem mrezica_drugi (θ₁ θ₂ : ℝ) (h : Red lz 1 θ₁) (h' : Red lz 2 θ₂) : |sin (st θ₂) - 0.638| < 0.0005 ∧ |θ₂ - 39.7| < 0.05 ∧ sin (st θ₂) = 2 * sin (st θ₁) ∧ 2 * θ₁ < θ₂ := by
  have k := k1 h; have k' := k2 h'
  refine ⟨by rw [z2 h']; norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k'.1, k'.2], by rw [z1 h, z2 h']; norm_num, by linarith [k.2, k'.1]⟩
example := mrezica_drugi _ _ (rz 1 (by norm_num)) (rz 2 (by norm_num))
/-- pomozno -/ theorem t1 {x : ℝ} (h : Red lz 1 x) : 0.3368 < tan (st x) ∧ tan (st x) < 0.3369 :=
  tan_m (a := 0.319199) (b := 0.319201) _ _ h.1 h.2.1 (by rw [z1 h]; norm_num) (by rw [z1 h]; norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem t2 {x : ℝ} (h : Red lz 2 x) : 0.8294 < tan (st x) ∧ tan (st x) < 0.82942 :=
  tan_m (a := 0.638399) (b := 0.638401) _ _ h.1 h.2.1 (by rw [z2 h]; norm_num) (by rw [z2 h]; norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3: odmika y = L tan θ pri L = 1,00 m za prava kota; iz zaokroženih kotov dasta tan 18,6° in tan 39,67° isto, 0,337 in 0,829.
Približek mλL/d da 0,319 oziroma 0,638, kar je premalo.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-odmika
besedilo: »$y_1 = 1{,}00\,\mathrm{m} \cdot \tan 18{,}6^\circ \approx 0{,}337\,\mathrm{m}$, $y_2 = 1{,}00\,\mathrm{m} \cdot \tan 39{,}67^\circ \approx 0{,}829\,\mathrm{m}$.« -/
theorem mrezica_odmika (θ₁ θ₂ : ℝ) (h : Red lz 1 θ₁) (h' : Red lz 2 θ₂) : |1.00 * tan (st θ₁) - 0.337| < 0.0005 ∧ |1.00 * tan (st 18.6) - 0.337| < 0.0005 ∧
    |1.00 * tan (st θ₂) - 0.829| < 0.0005 ∧ |1.00 * tan (st 39.67) - 0.829| < 0.0005 ∧ 1 * lz * 1.00 / dm < 1.00 * tan (st θ₁) - 0.01 ∧ 2 * lz * 1.00 / dm < 1.00 * tan (st θ₂) - 0.1 := by
  have a := t1 h; have b := t2 h'; have s := sin_meja 18.6 0.31895 0.31897 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have s' := sin_meja 39.67 0.63835 0.63837 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := tan_m (x := 18.6) 0.3365 0.3366 (by norm_num) (by norm_num) s.1 s.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c' := tan_m (x := 39.67) 0.8292 0.8294 (by norm_num) (by norm_num) s'.1 s'.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e1 : 1 * lz * 1.00 / dm = 0.3192 := by norm_num [lz, dm]
  have e2 : 2 * lz * 1.00 / dm = 0.6384 := by norm_num [lz, dm]
  rw [e1, e2]; refine ⟨?_, ?_, ?_, ?_, by linarith [a.1], by linarith [b.1]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, c'.1, c'.2]
example := mrezica_odmika _ _ (rz 1 (by norm_num)) (rz 2 (by norm_num))
/-- pomozno -/ theorem najvec {lam : ℝ} (K : ℕ) (hl : 0 < lam) (h : K * lam / dm < 1) (h' : 1 < (K + 1) * lam / dm) : IsGreatest {m : ℕ | ∃ x, Red lam m x} K := by
  have hd : (0 : ℝ) < dm := by norm_num [dm]
  refine ⟨⟨_, red_p hl h⟩, ?_⟩
  rintro m ⟨x, hx⟩
  by_contra hh
  have k : (K : ℝ) + 1 ≤ m := by exact_mod_cast (by omega : K + 1 ≤ m)
  have : (K + 1) * lam / dm ≤ m * lam / dm := by gcongr
  have := sin_le_one (st x); rw [red_s hx] at this; linarith
/-- Primer 3: največji red zelene svetlobe.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-najvecji-red
besedilo: »Največji red: $d/\lambda = 1{,}667 \cdot 10^{-6}/5{,}32 \cdot 10^{-7} \approx 3{,}13$, torej $m_{\max} = 3$ (kot $\theta_3 \approx 73{,}3^\circ$).« -/
theorem mrezica_najvecji : |dm / lz - 3.13| < 0.005 ∧ |(1.667 * 10 ^ (-6 : ℤ) / (5.32 * 10 ^ (-7 : ℤ)) : ℝ) - 3.13| < 0.005 ∧ IsGreatest {m : ℕ | ∃ x, Red lz m x} 3 ∧
    ∀ θ₃, Red lz 3 θ₃ → |θ₃ - 73.3| < 0.05 := by
  refine ⟨by norm_num [dm, lz, abs_lt], by norm_num [abs_lt], najvec 3 (by norm_num [lz]) (by norm_num [lz, dm]) (by norm_num [lz, dm]), fun θ₃ h => ?_⟩
  have k := k3 h; rw [abs_lt]; constructor <;> linarith [k.1, k.2]
example := mrezica_najvecji.2.2.2 _ (rz 3 le_rfl)
/-- pomozno -/ theorem rk {x : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) (h : tan (st x) = 0.410 / 1.00) : 0.37935 < sin (st x) ∧ sin (st x) < 0.379354 :=
  sin_t _ _ h0 h9 h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem rkp : 0 ≤ kt (0.410 / 1.00) ∧ kt (0.410 / 1.00) < 90 ∧ tan (st (kt (0.410 / 1.00))) = 0.410 / 1.00 := kt_p (by norm_num)
/-- Primer 3: kot rdeče svetlobe iz odmika y = L tan θ (y = 0,410 m, L = 1,00 m).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#rdeca-kot
besedilo: »Obratna naloga za rdečo svetlobo: iz odmika najprej kot, $\tan\theta_1' = 0{,}410/1{,}00$, $\theta_1' \approx 22{,}3^\circ$, ker je zaslon pravokoten na smer osrednje pege.« -/
theorem rdeca_kot (x r : ℝ) (h0 : 0 ≤ x) (h9 : x < 90) (h : r * cos (st x) = 1.00) (h' : r * sin (st x) = 0.410) : tan (st x) = 0.410 / 1.00 ∧ |x - 22.3| < 0.05 := by
  have c := cos_poz h0 h9; have e : tan (st x) = 0.410 / 1.00 := by
    have r0 : r ≠ 0 := by rintro rfl; norm_num at h
    rw [← h, ← h', tan_eq_sin_div_cos]; field_simp
  have s := rk h0 h9 e; have k := kot 22.25 22.35 h0 h9.le rfl (by norm_num) (by norm_num) (by norm_num)
    ((sin_meja 22.25 0 0.3787 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans (by linarith [s.1]))
    (lt_trans (by linarith [s.2]) (sin_meja 22.35 0.3802 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  exact ⟨e, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
example := rdeca_kot (kt (0.410 / 1.00)) (1 / cos (st (kt (0.410 / 1.00)))) rkp.1 rkp.2.1
  (by have := cos_poz rkp.1 rkp.2.1; field_simp; norm_num) (by rw [div_mul_eq_mul_div, one_mul, ← tan_eq_sin_div_cos, rkp.2.2]; norm_num)
/-- pomozno -/ theorem lr {lam x : ℝ} (h : Red lam 1 x) (ht : tan (st x) = 0.410 / 1.00) : lam = dm * sin (st x) ∧ 632.2 * 10 ^ (-9 : ℤ) < lam ∧ lam < 632.3 * 10 ^ (-9 : ℤ) := by
  have s := rk h.1 h.2.1 ht; have e : lam = dm * sin (st x) := by rw [h.2.2]; push_cast; ring
  refine ⟨e, ?_, ?_⟩ <;> rw [e, dm] <;> norm_num <;> linarith [s.1, s.2]
/-- pomozno -/ theorem lrp : Red (dm * sin (st (kt (0.410 / 1.00)))) 1 (kt (0.410 / 1.00)) := ⟨rkp.1, rkp.2.1, by push_cast; ring⟩
/-- Primer 3: valovna dolžina rdečega laserja (sin θ₁' je na štiri decimalke 0,3794).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#rdeca-valovna-dolzina
besedilo: »$\lambda' = d\sin\theta_1' = 1{,}667 \cdot 10^{-6} \cdot 0{,}3794\,\mathrm{m} \approx 6{,}32 \cdot 10^{-7}\,\mathrm{m} = 632\,\mathrm{nm}$, ker je $m = 1$.« -/
theorem rdeca_valovna (lam x : ℝ) (h : Red lam 1 x) (ht : tan (st x) = 0.410 / 1.00) : lam = dm * sin (st x) ∧ |sin (st x) - 0.3794| < 0.00005 ∧
    |(1.667 * 10 ^ (-6 : ℤ) * 0.3794 : ℝ) - 6.32 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧ |lam - 632 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) := by
  have s := rk h.1 h.2.1 ht; obtain ⟨e, a, b⟩ := lr h ht; refine ⟨e, by rw [abs_lt]; constructor <;> linarith [s.1, s.2], by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; norm_num at a b ⊢; constructor <;> linarith
example := rdeca_valovna _ _ lrp rkp.2.2
/-- Primer 3: število redov rdeče svetlobe; tretji red bi zahteval sinus nad 1.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#rdeca-redi
besedilo: »$d/\lambda' = 1{,}667 \cdot 10^{-6}/6{,}32 \cdot 10^{-7} \approx 2{,}64$, zato rdeča svetloba da le dva reda na vsako stran; tretji bi zahteval $\sin\theta > 1$.« -/
theorem rdeca_redi (lam x : ℝ) (h : Red lam 1 x) (ht : tan (st x) = 0.410 / 1.00) : |dm / lam - 2.64| < 0.005 ∧
    |(1.667 * 10 ^ (-6 : ℤ) / (6.32 * 10 ^ (-7 : ℤ)) : ℝ) - 2.64| < 0.005 ∧ IsGreatest {m : ℕ | ∃ x, Red lam m x} 2 ∧ 1 < 3 * lam / dm := by
  obtain ⟨-, a, b⟩ := lr h ht; have l : 0 < lam := lt_trans (by norm_num) a
  have t : 1 < 3 * lam / dm := by rw [dm, one_lt_div (by norm_num)]; norm_num at a ⊢; linarith
  refine ⟨?_, by norm_num [abs_lt], najvec 2 l ?_ ?_, t⟩
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ l, div_lt_iff₀ l, dm]; norm_num at a b ⊢; constructor <;> linarith
  · rw [dm, div_lt_one (by norm_num)]; norm_num at b ⊢; linarith
  · push_cast; rw [show (2 + 1 : ℝ) = 3 by norm_num]; exact t
example := rdeca_redi _ _ lrp rkp.2.2
/-- Primer 3, odgovor (odmika v metrih, 33,7 cm in 82,9 cm).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#mrezica-odgovor
besedilo: »ojačitvi prvega in drugega reda zelene svetlobe sta pod kotoma približno $18{,}6^\circ$ in $39{,}7^\circ$, na zaslonu $33{,}7\,\mathrm{cm}$ in $82{,}9\,\mathrm{cm}$ od osrednje pege; na vsako stran opazimo največ tri rede (na dovolj velikem zaslonu). Rdeči laser ima valovno dolžino okoli $632\,\mathrm{nm}$ in da le dva reda.« -/
theorem mrezica_odgovor (θ₁ θ₂ lam x : ℝ) (h : Red lz 1 θ₁) (h' : Red lz 2 θ₂) (g : Red lam 1 x) (ht : tan (st x) = 0.410 / 1.00) :
    |θ₁ - 18.6| < 0.05 ∧ |θ₂ - 39.7| < 0.05 ∧ |1.00 * tan (st θ₁) - 33.7 / 100| < 0.05 / 100 ∧ |1.00 * tan (st θ₂) - 82.9 / 100| < 0.05 / 100 ∧
    IsGreatest {m : ℕ | ∃ x, Red lz m x} 3 ∧ |lam - 632 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) ∧ IsGreatest {m : ℕ | ∃ x, Red lam m x} 2 := by
  have o := mrezica_odmika θ₁ θ₂ h h'
  refine ⟨(mrezica_prvi θ₁ h).2.2, (mrezica_drugi θ₁ θ₂ h h').2.1, ?_, ?_, mrezica_najvecji.2.2.1, (rdeca_valovna lam x g ht).2.2.2, (rdeca_redi lam x g ht).2.2.1⟩
  · convert o.1 using 2 <;> norm_num
  · convert o.2.2.1 using 2 <;> norm_num
example := mrezica_odgovor _ _ _ _ (rz 1 (by norm_num)) (rz 2 (by norm_num)) lrp rkp.2.2

/-! ## Primer 4 -/
/-- pomozno -/ theorem mali {θ u : ℝ} (h0 : 0 < θ) (h1 : θ ≤ π / 2) (h : sin θ = u) : u < θ ∧ θ < u + 4 * u ^ 3 := by
  have a := sin_lt h0; have b := mul_le_sin h0.le h1; have p := pi_lt_four; have q := pi_pos; have c : θ ≤ 2 * u := by
    rw [h, div_mul_eq_mul_div, div_le_iff₀ q] at b; have : 0 < u := h ▸ sin_pos_of_pos_of_lt_pi h0 (by linarith)
    nlinarith
  have d := sin_gt_sub_cube h0; rw [h] at a d; refine ⟨a, ?_⟩; have : θ ^ 3 ≤ (2 * u) ^ 3 := by gcongr
  nlinarith
/-- Primer 4: mejni kot očesa v radianih za D = 3,0 mm in λ = 550 nm.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#oko-kot
besedilo: »Mejni kot: $\theta \approx 1{,}22 \cdot 5{,}50 \cdot 10^{-7}/3{,}0 \cdot 10^{-3} \approx 2{,}24 \cdot 10^{-4}\,\mathrm{rad}$, ker uklon na okrogli odprtini zenice razmaže vsako točko v kolobarček.« -/
theorem oko_kot (θ : ℝ) (h0 : 0 < θ) (h1 : θ ≤ π / 2) (h : sin θ = 1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ))) :
    |(1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ)) : ℝ) - 2.24 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) ∧ |θ - 2.24 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) := by
  have k := mali h0 h1 h; refine ⟨by norm_num [abs_lt], ?_⟩
  norm_num at k
  rw [abs_lt]; norm_num; constructor <;> linarith [k.1, k.2]
/-- pomozno -/ theorem okop : 0 < arcsin (1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ))) ∧
    sin (arcsin (1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ)))) = 1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ)) :=
  ⟨arcsin_pos.2 (by norm_num), sin_arcsin (by norm_num) (by norm_num)⟩
example := oko_kot _ okop.1 (arcsin_le_pi_div_two _) okop.2
/-- Primer 4: za 0 < θ < 1/1000 se sin θ in tan θ od θ razlikujeta za manj kot milijonino vrednosti θ, zato je s = L tan θ na milijonino enak Lθ.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#oko-mali-kot
besedilo: »Kot je tako majhen, da je $\sin\theta \approx \tan\theta \approx \theta$ v radianih, zato velja $s \approx L\theta$.« -/
theorem oko_mali (θ L : ℝ) (h0 : 0 < θ) (h1 : θ < 0.001) (hL : 0 < L) : |sin θ - θ| < 0.000001 * θ ∧ |tan θ - θ| < 0.000001 * θ ∧ |L * tan θ - L * θ| < 0.000001 * (L * θ) := by
  have p := pi_gt_three; have a := sin_lt h0; have b := sin_gt_sub_cube h0; have c : 1 - θ ^ 2 / 2 ≤ cos θ := one_sub_sq_div_two_le_cos
  have q : θ ^ 2 < 0.000001 := by nlinarith
  have q3 : θ ^ 3 < 0.000001 * θ := by nlinarith
  have cp : 0 < cos θ := by linarith
  have t := lt_tan h0 (by linarith)
  have t' : tan θ < θ + 0.000001 * θ := by rw [tan_eq_sin_div_cos, div_lt_iff₀ cp]; nlinarith
  have u : |tan θ - θ| < 0.000001 * θ := by rw [abs_lt]; constructor <;> linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, u, ?_⟩
  rw [← mul_sub, abs_mul, abs_of_pos hL]; nlinarith
example := oko_mali 0.000224 4.5 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4: največja razdalja iz s = Lθ; dlje od nje je vidni kot točk manjši od mejnega.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#oko-razdalja
besedilo: »$L = s/\theta = 1{,}0 \cdot 10^{-3}/2{,}24 \cdot 10^{-4}\,\mathrm{m} \approx 4{,}5\,\mathrm{m}$. Z večje razdalje se kolobarčka točk prekrivata in vidimo eno samo točko.« -/
theorem oko_razdalja (L θ : ℝ) (h0 : 0 < θ) (h1 : θ ≤ π / 2) (h : sin θ = 1.22 * (5.50 * 10 ^ (-7 : ℤ)) / (3.0 * 10 ^ (-3 : ℤ))) (hL : 1.0 * 10 ^ (-3 : ℤ) = L * θ) :
    L = 1.0 * 10 ^ (-3 : ℤ) / θ ∧ |(1.0 * 10 ^ (-3 : ℤ) / (2.24 * 10 ^ (-4 : ℤ)) : ℝ) - 4.5| < 0.05 ∧ |L - 4.5| < 0.05 ∧ ∀ L', L < L' → 1.0 * 10 ^ (-3 : ℤ) / L' < θ := by
  have k := mali h0 h1 h; have e : L = 1.0 * 10 ^ (-3 : ℤ) / θ := by rw [hL]; field_simp
  have lp : 0 < L := by rw [e]; positivity
  refine ⟨e, by norm_num [abs_lt], ?_, fun L' h' => ?_⟩
  · norm_num at k
    rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]; norm_num; constructor <;> linarith [k.1, k.2]
  · rw [div_lt_iff₀ (lp.trans h'), hL]; nlinarith
example := oko_razdalja _ _ okop.1 (arcsin_le_pi_div_two _) okop.2 (div_mul_cancel₀ _ okop.1.ne').symm
example := (oko_razdalja _ _ okop.1 (arcsin_le_pi_div_two _) okop.2 (div_mul_cancel₀ _ okop.1.ne').symm).2.2.2 _ (lt_add_one _)

/-! ## Pogoste napake -/
/-- Napaka: v optično gostejšo snov lomljeni žarek obstaja pri vsakem vpadnem kotu, v redkejšo ga nad mejnim kotom ni.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#napaka-smer
besedilo: »**Totalni odboj v napačni smeri.** Mogoč je le pri prehodu v optično redkejšo snov.« -/
theorem napaka_smer (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : (∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom n₁ n₂ x y) ↔ n₂ < n₁ := by
  constructor
  · rintro ⟨x, x0, x9, h⟩
    by_contra hh
    exact h ⟨_, lom_prica' n₁ n₂ x h1 (not_lt.1 hh) x0 x9⟩
  · intro h
    obtain ⟨a, b, c⟩ := mej_p h2 h; refine ⟨90, by norm_num, le_rfl, ?_⟩
    rw [((mejni h1 h2 a b c).2 90 (by norm_num) le_rfl).1, not_le]
    exact ks_o (by positivity) ((div_lt_one h1).2 h)
example := napaka_smer 2 1 two_pos one_pos
/-- Slika realnega predmeta (a, P > 0) pri razpršilni leči.
pomozno -/
theorem razprsilna {f a P b y : ℝ} (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ |b| < a ∧ 0 < y ∧ y < P := by
  obtain ⟨h1, h2⟩ := slika_lin hf.ne ha.ne' hP.ne' h; have q : 0 < a - f := by linarith
  have b0 : b < 0 := by
    by_contra hh
    have := mul_nonneg (not_lt.1 hh) q.le
    nlinarith
  have y0 : 0 < y := by
    by_contra hh
    nlinarith
  refine ⟨b0, ?_, y0, ?_⟩
  · rw [abs_of_neg b0]; by_contra hh; nlinarith
  · by_contra hh; nlinarith
/-- Napaka: razpršilna leča ima gorišče pred seboj (f < 0) in da realnemu predmetu navidezno sliko, b < 0; navidezna slika je pokončna.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#napaka-predznaki
besedilo: »**Predznaki pri lečah.** Razpršilna leča ima $f < 0$, navidezna slika $b < 0$.« -/
theorem napaka_predznaki (f a P b y : ℝ) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : (f < 0 → b < 0) ∧ (0 < y ↔ b < 0) :=
  ⟨fun hf => (razprsilna hf ha hP h).1, (vrsta_slike f a P b y ha hP h).2.symm⟩
example := napaka_predznaki (-10) 10 2 (-5) 1 (by norm_num) two_pos slr
example := (napaka_predznaki (-10) 10 2 (-5) 1 (by norm_num) two_pos slr).1 (by norm_num)
/-- Napaka: 25 cm je 0,25 m, lomnost 1/f je 4 na meter; s centimetri bi dobili 0,04.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#napaka-dioptrije
besedilo: »$f$ mora biti v **metrih**: $f = 25\,\mathrm{cm}$ pomeni $4\,\mathrm{dpt}$.« -/
theorem napaka_dioptrije (f : ℝ) (h : f = 25 / 100) : 1 / f = 4 ∧ (1 / 25 : ℝ) = 0.04 ∧ 1 / f ≠ 0.04 := by rw [h]; norm_num
example := napaka_dioptrije (25 / 100) rfl
/-- Napaka: prava lega ojačitve je L tan θ; približek mλL/d = L sin θ je za 0 < θ < 90 vedno premajhen, relativna napaka je največ θ²/2 (θ v radianih).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#napaka-majhni-koti
besedilo: »**Približek majhnih kotov pri mrežici.** $\Delta y = \lambda L/d$ velja le pri majhnih kotih; pri mrežici računaj s $\sin$ in $\tan$.« -/
theorem napaka_majhni (lam L d θ : ℝ) (m : ℕ) (hL : 0 < L) (hd : 0 < d) (h0 : 0 < θ) (h9 : θ < 90) (h : d * sin (st θ) = m * lam) :
    m * (lam * L / d) = L * sin (st θ) ∧ m * (lam * L / d) < L * tan (st θ) ∧ L * tan (st θ) - m * (lam * L / d) ≤ L * tan (st θ) * (st θ ^ 2 / 2) := by
  have c := cos_poz h0.le h9; have s : 0 < sin (st θ) := by rw [← s0]; exact sin_raste le_rfl h0 h9.le
  have e : m * (lam * L / d) = L * sin (st θ) := by field_simp; linarith
  have c1 : cos (st θ) < 1 := by nlinarith [sin_sq_add_cos_sq (st θ)]
  have t : sin (st θ) < tan (st θ) := by rw [tan_eq_sin_div_cos, lt_div_iff₀ c]; nlinarith
  refine ⟨e, by rw [e]; gcongr, ?_⟩
  have p := priblizek (st θ) c.ne'; rw [abs_of_pos (sub_pos.2 t), abs_of_pos (s.trans t)] at p; rw [e, ← mul_sub, mul_assoc]; exact mul_le_mul_of_nonneg_left p hL.le
example := napaka_majhni (1 / 2) 1 1 30 1 one_pos one_pos (by norm_num) (by norm_num) (by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]; norm_num)
/-- Napaka: isti pogoj z m ≠ 0 pomeni pri eni reži temo, pri mrežici ojačitev.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#napaka-ena-reza
besedilo: »Pri eni reži da $D\sin\theta = m\lambda$ **temne** proge, pri mrežici $d\sin\theta = m\lambda$ **svetle**.« -/
theorem napaka_reza (N : ℕ) (lam D d θ : ℝ) (hN : 2 ≤ N) (hl : 0 < lam) (hD : 0 < D) : (∀ m : ℤ, m ≠ 0 → D * sin θ = m * lam → tema lam D θ) ∧ ∀ m : ℤ, d * sin θ = m * lam → Mrezica N lam d θ :=
  ⟨fun m h0 h => (tema_iff hl hD θ).2 ⟨m, h0, h⟩, fun m h => (mr_iff hN hl.ne' d θ).2 ⟨m, h⟩⟩
example := napaka_reza 2 1 2 2 (π / 6) le_rfl one_pos two_pos
example := (napaka_reza 2 1 2 2 (π / 6) le_rfl one_pos two_pos).1 1 one_ne_zero (by rw [sin_pi_div_six]; norm_num)
example := (napaka_reza 2 1 2 2 (π / 6) le_rfl one_pos two_pos).2 1 (by rw [sin_pi_div_six]; norm_num)

/-! ## Povzetek in izpit -/
/-- Povzetek: hitrosti c₁ = c₀/n₁, c₂ = c₀/n₂, ista frekvenca, enaka časa front; mejni kot pri n₁ > n₂.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povzetek-lom
besedilo: »$n = c_0/c$, $\lambda = \lambda_0/n$; lomni zakon $n_1\sin\alpha = n_2\sin\beta$; mejni kot $\sin\alpha_m = n_2/n_1$ ($n_1 > n_2$).« -/
theorem povzetek_lom (n₁ n₂ c₀ c₁ c₂ lam₀ lam₁ ν α β : ℝ) (h1 : 0 < c₁) (h2 : 0 < c₂) (h0 : 0 < c₀) (hν : 0 < ν) (e1 : n₁ = c₀ / c₁) (e2 : n₂ = c₀ / c₂)
    (f0 : c₀ = lam₀ * ν) (f1 : c₁ = lam₁ * ν) (h : sin α / c₁ = sin β / c₂) : lam₁ = lam₀ / n₁ ∧ n₁ * sin α = n₂ * sin β ∧
      (n₂ < n₁ → ∃ a, 0 ≤ a ∧ a ≤ 90 ∧ Lom n₁ n₂ a 90 ∧ sin (st a) = n₂ / n₁) := by
  have p1 : 0 < n₁ := by rw [e1]; positivity
  have p2 : 0 < n₂ := by rw [e2]; positivity
  refine ⟨?_, lomni_zakon n₁ n₂ c₀ c₁ c₂ 1 α β one_pos e1 e2 (by rw [one_mul, one_mul, h]), fun g => ?_⟩
  · have : lam₀ = c₀ / ν := by rw [f0]; field_simp
    rw [this, e1, eq_div_iff (by positivity)]; field_simp; linarith
  · obtain ⟨a, b, c⟩ := mej_p p2 g
    exact ⟨_, a, b, c, mejni_kot n₁ n₂ _ p1 c⟩
example := povzetek_lom 2 1 2 1 2 2 1 1 (π / 6) (π / 2) one_pos two_pos two_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two, sin_pi_div_six]; norm_num)
example := (povzetek_lom 2 1 2 1 2 2 1 1 (π / 6) (π / 2) one_pos two_pos two_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sin_pi_div_two, sin_pi_div_six]; norm_num)).2.2 one_lt_two
/-- Povzetek: leča.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povzetek-leca
besedilo: »Leča: $1/a + 1/b = 1/f$, $M = -b/a$; $b < 0$ navidezna slika, $f < 0$ razpršilna leča; lomnost $1/f$ v dioptrijah.« -/
theorem povzetek_leca (f a P b y M : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) (hM : M = y / P) : 1 / a + 1 / b = 1 / f ∧ M = -(b / a) ∧ (b < 0 ↔ 0 < y) ∧ (f < 0 → b < 0) :=
  ⟨enacba_lece f a P b y hf ha.ne' hP.ne' h, povecava f a P b y M hP.ne' h hM, (vrsta_slike f a P b y ha hP h).2, fun g => (razprsilna g ha hP h).1⟩
example := povzetek_leca (-10) 10 2 (-5) 1 0.5 (by norm_num) (by norm_num) two_pos slr (by norm_num)
example := (povzetek_leca (-10) 10 2 (-5) 1 0.5 (by norm_num) (by norm_num) two_pos slr (by norm_num)).2.2.2 (by norm_num)
/-- Povzetek: interferenca.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povzetek-interferenca
besedilo: »Interferenca: ojačitev pri razliki poti $m\lambda$, oslabitev pri $(m + \tfrac{1}{2})\lambda$.« -/
theorem povzetek_interferenca (lam D : ℝ) (hl : 0 < lam) : (Ojacitev lam D ↔ ∃ m : ℤ, D = m * lam) ∧ (Oslabitev lam D ↔ ∃ m : ℤ, D = (m + 1 / 2) * lam) :=
  ⟨oj_iff hl.ne' D, os_iff hl.ne' D⟩
example := povzetek_interferenca 1 2 one_pos
/-- Povzetek: dve reži in mrežica; sosednji progi v približku y = L sin θ.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povzetek-mrezica
besedilo: »Dve reži in mrežica: $d\sin\theta = m\lambda$; dve reži pri majhnih kotih $\Delta y = \lambda L/d$.« -/
theorem povzetek_mrezica (N : ℕ) (lam L d θ : ℝ) (hN : 2 ≤ N) (hl : 0 < lam) (hd : 0 < d) : (Ojacitev lam (d * sin θ) ↔ ∃ m : ℤ, d * sin θ = m * lam) ∧
    (Mrezica N lam d θ ↔ ∃ m : ℤ, d * sin θ = m * lam) ∧ ∀ (m : ℤ) (θ₁ θ₂ : ℝ), d * sin θ₁ = m * lam → d * sin θ₂ = (m + 1 : ℤ) * lam → L * sin θ₂ - L * sin θ₁ = lam * L / d := by
  refine ⟨oj_iff hl.ne' _, mr_iff hN hl.ne' d θ, fun m θ₁ θ₂ h h' => ?_⟩
  rw [eq_div_iff hd.ne']; push_cast at h'; linear_combination L * h' - L * h
example := povzetek_mrezica 2 1 5 2 0 le_rfl one_pos two_pos
example := (povzetek_mrezica 2 1 5 2 0 le_rfl one_pos two_pos).2.2 0 0 (π / 6) (by norm_num) (by rw [sin_pi_div_six]; norm_num)
/-- Povzetek: temne proge pri eni reži.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#povzetek-uklon
besedilo: »Uklon na reži: temne proge pri $D\sin\theta = m\lambda$« -/
theorem povzetek_uklon (lam D θ : ℝ) (hl : 0 < lam) (hD : 0 < D) : tema lam D θ ↔ ∃ m : ℤ, m ≠ 0 ∧ D * sin θ = m * lam := tema_iff hl hD θ
example := povzetek_uklon 1 2 1 one_pos two_pos
/-- Za izpit: vpadni kot, nad katerim ni lomljenega žarka, obstaja natanko pri n₁ > n₂; njegov sinus je n₂/n₁.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#izpit-mejni-kot
besedilo: »pogoj za totalni odboj ($n_1 > n_2$) in izpeljavo mejnega kota;« -/
theorem izpit_mejni (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : ((∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom n₁ n₂ x y) ↔ n₂ < n₁) ∧
    ∀ a, 0 ≤ a → a ≤ 90 → Lom n₁ n₂ a 90 → sin (st a) = n₂ / n₁ ∧ ∀ x, 0 ≤ x → x ≤ 90 → ((∃ y, Lom n₁ n₂ x y) ↔ x ≤ a) :=
  ⟨napaka_smer n₁ n₂ h1 h2, fun _ a0 a9 h => ⟨(mejni h1 h2 a0 a9 h).1, fun x x0 x9 => ((mejni h1 h2 a0 a9 h).2 x x0 x9).1⟩⟩
example := izpit_mejni 2 1 two_pos one_pos
example := (izpit_mejni 2 1 two_pos one_pos).2 _ (mej_p one_pos one_lt_two).1 (mej_p one_pos one_lt_two).2.1 (mej_p one_pos one_lt_two).2.2
/-- Za izpit: slika iz vzporednega in sredinskega žarka je natanko tam, kjer velja enačba leče, z višino −P·b/a.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#izpit-leca
besedilo: »njeno izpeljavo iz dveh značilnih žarkov in povečavo $M = -b/a$;« -/
theorem izpit_leca (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) : Slika f a P b y ↔ b ≠ 0 ∧ 1 / f = 1 / a + 1 / b ∧ y / P = -(b / a) := by
  rw [slika_iff f a P b y hf ha hP, div_eq_iff hP, show -(b / a) * P = -(P * (b / a)) by ring]
example := izpit_leca 10 15 2 30 (-4) (by norm_num) (by norm_num) (by norm_num)
/-- Za izpit: pogoji za svetle proge, razmik, največji red in plast s faznim skokom pri enem odboju.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#izpit-interferenca
besedilo: »izpeljavo $d\sin\theta = m\lambda$, $\Delta y = \lambda L/d$ in $m_{\max} \le d/\lambda$ ter pogoj za tanko plast s faznim skokom;« -/
theorem izpit_interferenca (lam d L : ℝ) (hl : 0 < lam) (hd : 0 < d) : (∀ θ, Ojacitev lam (d * sin θ) ↔ ∃ m : ℤ, d * sin θ = m * lam) ∧
    (∀ (m : ℤ) (θ₁ θ₂ : ℝ), d * sin θ₁ = m * lam → d * sin θ₂ = (m + 1 : ℤ) * lam → L * sin θ₂ - L * sin θ₁ = lam * L / d) ∧ (∀ (m : ℤ) (θ : ℝ), d * sin θ = m * lam → |(m : ℝ)| ≤ d / lam) ∧
    ∀ n h, (∀ τ, odbita lam n h 1 0 τ = 2 * sin (2 * π * τ - π)) ↔ ∃ m : ℤ, 2 * n * h = (m + 1 / 2) * lam :=
  ⟨fun _ => oj_iff hl.ne' _, (povzetek_mrezica 2 lam L d 0 le_rfl hl hd).2.2, fun m θ => (mrezica.2 2 lam d θ le_rfl hl hd).2.2.1 m, milnica hl.ne'⟩
example := izpit_interferenca 1 2 5 one_pos two_pos
example := (izpit_interferenca 1 2 5 one_pos two_pos).2.1 0 0 (π / 6) (by norm_num) (by rw [sin_pi_div_six]; norm_num)
example := (izpit_interferenca 1 2 5 one_pos two_pos).2.2.1 1 (π / 6) (by rw [sin_pi_div_six]; norm_num)

/-! ## Naloga 1: optično vlakno -/
/-- pomozno -/ theorem mf {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.48 1.46 a 90) : 80.56 < a ∧ a < 80.58 :=
  kot _ _ h0 h9 (mejni_kot _ _ a (by norm_num) h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja' 80.56 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja' 80.58 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem mf_p : 0 ≤ ks (1.46 / 1.48) ∧ ks (1.46 / 1.48) ≤ 90 ∧ Lom 1.48 1.46 (ks (1.46 / 1.48)) 90 := mej_p (by norm_num) (by norm_num)
/-- Naloga 1: mejni kot jedro–plašč.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-mejni-kot
besedilo: »Mejni kot: $\sin\alpha_m = 1{,}46/1{,}48 \approx 0{,}9865$, $\alpha_m \approx 80{,}6^\circ$; totalni odboj je mogoč, ker je jedro optično gostejše.« -/
theorem vlakno_mejni (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.48 1.46 a 90) : sin (st a) = 1.46 / 1.48 ∧ |(1.46 / 1.48 : ℝ) - 0.9865| < 0.00005 ∧ |a - 80.6| < 0.05 ∧
    ∀ x, a < x → x ≤ 90 → ¬∃ y, Lom 1.48 1.46 x y := by
  have k := mf h0 h9 h; refine ⟨mejni_kot _ _ a (by norm_num) h, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2], fun x hx x9 => ?_⟩
  rw [((mejni (by norm_num) (by norm_num) h0 h9 h).2 x (h0.trans hx.le) x9).1, not_le]; exact hx
example := vlakno_mejni _ mf_p.1 mf_p.2.1 mf_p.2.2
example := (vlakno_mejni _ mf_p.1 mf_p.2.1 mf_p.2.2).2.2.2 90 (ks_o (by norm_num) (by norm_num)) le_rfl
/-- Naloga 1: žarek, ki z osjo oklepa g, pade na plašč pod kotom 90 − g; ujet je (ne uide z lomnim kotom pod 90) natanko pri g ≤ 90 − α_m.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-ujet-zarek
besedilo: »Pravokotnica na plašč je pravokotna na os, zato ujet žarek z osjo oklepa največ $\gamma = 90^\circ - \alpha_m \approx 9{,}4^\circ$.« -/
theorem vlakno_ujet (a : ℝ) (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.48 1.46 a 90) : |90 - a - 9.4| < 0.05 ∧ ∀ g, 0 ≤ g → g ≤ 90 → ((¬∃ y, y < 90 ∧ Lom 1.48 1.46 (90 - g) y) ↔ g ≤ 90 - a) := by
  have k := mf h0 h9 h; have e := h.1; rw [s90] at e; refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], fun g g0 g9 => ⟨fun hh => ?_, ?_⟩⟩
  · by_contra q
    have s := sin_raste (x := 90 - g) (y := a) (by linarith) (by linarith) h9
    have l := lom_prica 1.48 1.46 (90 - g) (by norm_num) (by norm_num) (by linarith) (by linarith) (by linarith)
    refine hh ⟨_, lt_of_le_of_ne l.2.2 fun E => ?_, l⟩
    have := l.1; rw [E, s90] at this; linarith
  · rintro q ⟨y, hy, l⟩
    have s := sin_raste l.2.1 hy le_rfl; rw [s90] at s; have := l.1
    rcases (show a ≤ 90 - g by linarith).lt_or_eq with r | r
    · have := sin_raste h0 r (by linarith); linarith
    · rw [← r] at this; linarith
example := vlakno_ujet _ mf_p.1 mf_p.2.1 mf_p.2.2
example := (vlakno_ujet _ mf_p.1 mf_p.2.1 mf_p.2.2).2 5 (by norm_num) (by norm_num)
/-- pomozno -/ theorem ck (x : ℝ) : sin (st (90 - x)) = cos (st x) := by rw [sin_kompl]; congr 2; ring
/-- Naloga 1: lom na čelu (iz zraka v jedro pod kotom γ = 90 − α_m), splošno za n₁ > n₂ > 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-celo
besedilo: »Lom na čelu: $1{,}00 \cdot \sin\theta_0 = n_1\sin\gamma = n_1\cos\alpha_m = n_1\sqrt{1 - (n_2/n_1)^2} = \sqrt{n_1^2 - n_2^2}$.« -/
theorem vlakno_celo (n₁ n₂ a t : ℝ) (h2 : 0 < n₂) (h : n₂ < n₁) (a0 : 0 ≤ a) (a9 : a < 90) (ha : Lom n₁ n₂ a 90) (ht : 1.00 * sin (st t) = n₁ * sin (st (90 - a))) :
    1.00 * sin (st t) = n₁ * cos (st a) ∧ n₁ * cos (st a) = n₁ * √(1 - (n₂ / n₁) ^ 2) ∧ n₁ * √(1 - (n₂ / n₁) ^ 2) = √(n₁ ^ 2 - n₂ ^ 2) := by
  have h1 := h2.trans h; refine ⟨by rw [ht, ck], ?_, ?_⟩
  · rw [← mejni_kot n₁ n₂ a h1 ha, ← cos_sq', sqrt_sq (cos_poz a0 a9).le]
  · rw [show n₁ ^ 2 - n₂ ^ 2 = n₁ ^ 2 * (1 - (n₂ / n₁) ^ 2) by field_simp, sqrt_mul (by positivity), sqrt_sq h1.le]
/-- pomozno -/ theorem cel : 0 ≤ (1.48 * sin (st (90 - ks (1.46 / 1.48))) : ℝ) ∧ 1.48 * sin (st (90 - ks (1.46 / 1.48))) < 1 := by
  have c := cos_poz mf_p.1 (ks_o (by norm_num) (by norm_num))
  have q := sin_sq_add_cos_sq (st (ks (1.46 / 1.48))); rw [(ks_p (by norm_num) (by norm_num)).2.2] at q
  rw [ck]; constructor
  · positivity
  · nlinarith
/-- pomozno -/ theorem celk : 0 ≤ ks (1.48 * sin (st (90 - ks (1.46 / 1.48)))) ∧ ks (1.48 * sin (st (90 - ks (1.46 / 1.48)))) ≤ 90 :=
  ⟨(ks_p cel.1 cel.2.le).1, (ks_p cel.1 cel.2.le).2.1⟩
/-- pomozno -/ theorem celp : 1.00 * sin (st (ks (1.48 * sin (st (90 - ks (1.46 / 1.48)))))) = 1.48 * sin (st (90 - ks (1.46 / 1.48))) := by
  rw [(ks_p cel.1 cel.2.le).2.2]; norm_num
example := vlakno_celo 1.48 1.46 _ _ (by norm_num) (by norm_num) mf_p.1 (ks_o (by norm_num) (by norm_num)) mf_p.2.2 celp
/-- Vpadni kot t, pri katerem je kot z osjo v jedru ravno 90° − a, je največji: žarek z vpadnim kotom x (v jedru g) ostane ujet natanko tedaj, ko je x ≤ t.
pomozno -/
theorem vlakno_vstop (a t : ℝ) (a0 : 0 ≤ a) (a9 : a < 90) (ha : Lom 1.48 1.46 a 90) (p0 : 0 ≤ t) (p9 : t ≤ 90) (ht : 1.00 * sin (st t) = 1.48 * sin (st (90 - a))) :
    ∀ x g, 0 ≤ x → x ≤ 90 → Lom 1.00 1.48 x g → ((¬∃ y, y < 90 ∧ Lom 1.48 1.46 (90 - g) y) ↔ x ≤ t) := by
  intro x g x0 x9 l
  rw [(vlakno_ujet a a0 a9.le ha).2 g l.2.1 l.2.2, ← not_lt, ← not_lt, not_iff_not, ← sin_raste_iff (by linarith) (by linarith) l.2.1 l.2.2, ← sin_raste_iff p0 p9 x0 x9]
  have := l.1
  constructor <;> intro h <;> linarith
example := vlakno_vstop _ _ mf_p.1 (ks_o (by norm_num) (by norm_num)) mf_p.2.2 celk.1 celk.2 celp 10 _ (by norm_num) (by norm_num)
  (lom_prica' 1.00 1.48 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Naloga 1: vpadni kot t na čelu je največji, pri katerem žarek ostane ujet (x je vpadni kot, g kot z osjo v jedru); njegova vrednost.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-vpadni-kot
besedilo: »$\sin\theta_0 = \sqrt{1{,}48^2 - 1{,}46^2} = \sqrt{0{,}0588} \approx 0{,}242$, torej $\theta_0 \approx 14{,}0^\circ$.« -/
theorem vlakno_vpadni (a t : ℝ) (a0 : 0 ≤ a) (a9 : a < 90) (ha : Lom 1.48 1.46 a 90) (t0 : 0 ≤ t) (t9 : t ≤ 90) (ht : 1.00 * sin (st t) = 1.48 * sin (st (90 - a))) :
    sin (st t) = √(1.48 ^ 2 - 1.46 ^ 2) ∧ (1.48 ^ 2 - 1.46 ^ 2 : ℝ) = 0.0588 ∧ |√(0.0588 : ℝ) - 0.242| < 0.0005 ∧ |t - 14.0| < 0.05 ∧
    ∀ x g, 0 ≤ x → x ≤ 90 → Lom 1.00 1.48 x g → ((¬∃ y, y < 90 ∧ Lom 1.48 1.46 (90 - g) y) ↔ x ≤ t) := by
  obtain ⟨e1, e2, e3⟩ := vlakno_celo 1.48 1.46 a t (by norm_num) (by norm_num) a0 a9 ha ht
  have e : sin (st t) = √(1.48 ^ 2 - 1.46 ^ 2) := by rw [← e3, ← e2, ← e1]; norm_num
  have f : (1.48 ^ 2 - 1.46 ^ 2 : ℝ) = 0.0588 := by norm_num
  have l : (0.2424 : ℝ) < √0.0588 := (lt_sqrt (by norm_num)).2 (by norm_num)
  have u : √(0.0588 : ℝ) < 0.2425 := (sqrt_lt' (by norm_num)).2 (by norm_num)
  have k := kot 13.95 14.05 t0 t9 (e.trans (by rw [f])) (by norm_num) (by norm_num) (by norm_num)
    ((sin_meja 13.95 0 0.2424 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans l)
    (u.trans (sin_meja 14.05 0.2425 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  exact ⟨e, f, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], vlakno_vstop a t a0 a9 ha t0 t9 ht⟩
example := vlakno_vpadni _ _ mf_p.1 (ks_o (by norm_num) (by norm_num)) mf_p.2.2 celk.1 celk.2 celp
/-- Naloga 1: čas osnega žarka (pot L = 1000 m s hitrostjo v = c₀/n₁).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-osni
besedilo: »Osni žarek potuje s hitrostjo $c_0/n_1$: $t_0 = Ln_1/c_0 = 1000 \cdot 1{,}48/3{,}00 \cdot 10^8\,\mathrm{s} \approx 4{,}93 \cdot 10^{-6}\,\mathrm{s}$.« -/
theorem vlakno_osni (v t₀ : ℝ) (hv : v = c0 / 1.48) (h : 1000 = v * t₀) : t₀ = 1000 * 1.48 / (3.00 * 10 ^ 8) ∧ |t₀ - 4.93 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  have e : t₀ = 1000 * 1.48 / (3.00 * 10 ^ 8) := by rw [hv, c0] at h; norm_num at h ⊢; linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩
example := vlakno_osni _ (1000 * 1.48 / (3.00 * 10 ^ 8)) rfl (by norm_num [c0])
/-- Naloga 1: najbolj poševen ujet žarek (γ = 90 − α_m) prepotuje vzdolž osi L, torej pot s z s·cos γ = L; čas je s/(c₀/n₁).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-posevni
besedilo: »Najbolj poševen žarek prepotuje pot $L/\cos\gamma = L/\sin\alpha_m = Ln_1/n_2$, zato $t_1 = t_0n_1/n_2 = 4{,}933 \cdot 10^{-6} \cdot 1{,}48/1{,}46\,\mathrm{s} \approx 5{,}00 \cdot 10^{-6}\,\mathrm{s}$.« -/
theorem vlakno_posevni (n₁ n₂ a L s : ℝ) (h2 : 0 < n₂) (h : n₂ < n₁) (ha : Lom n₁ n₂ a 90) (hs : s * cos (st (90 - a)) = L) :
    s = L / cos (st (90 - a)) ∧ s = L / sin (st a) ∧ s = L * n₁ / n₂ ∧ s / (c0 / n₁) = L / (c0 / n₁) * n₁ / n₂ ∧
    |(4.933 * 10 ^ (-6 : ℤ) * 1.48 / 1.46 : ℝ) - 5.00 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  have h1 := h2.trans h; have e : cos (st (90 - a)) = sin (st a) := (sin_kompl a).symm; have m := mejni_kot n₁ n₂ a h1 ha
  have p : sin (st a) ≠ 0 := by rw [m]; positivity
  have q : s = L * n₁ / n₂ := by rw [← hs, e, m]; field_simp
  refine ⟨by rw [← hs, e]; field_simp, by rw [← hs, e]; field_simp, q, by rw [q]; ring, by norm_num [abs_lt]⟩
example := vlakno_posevni 1.48 1.46 _ (1 * cos (st (90 - ks (1.46 / 1.48)))) 1 (by norm_num) (by norm_num) mf_p.2.2 rfl
/-- pomozno -/ theorem zamik (t₀ t₁ : ℝ) (h0 : t₀ = 1000 / (c0 / 1.48)) (h1 : t₁ = t₀ * 1.48 / 1.46) : t₁ - t₀ = t₀ * (1.48 / 1.46 - 1) ∧ |t₁ - t₀ - 67.6 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) := by
  refine ⟨by rw [h1]; ring, ?_⟩
  rw [h1, h0, c0]; norm_num [abs_lt]
/-- Naloga 1: zamik najbolj poševnega žarka.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-zamik
besedilo: »Zamik: $\Delta t = t_0(n_1/n_2 - 1) = 4{,}933 \cdot 10^{-6} \cdot 0{,}0137\,\mathrm{s} \approx 6{,}8 \cdot 10^{-8}\,\mathrm{s}$.« -/
theorem vlakno_zamik (t₀ t₁ : ℝ) (h0 : t₀ = 1000 / (c0 / 1.48)) (h1 : t₁ = t₀ * 1.48 / 1.46) : t₁ - t₀ = t₀ * (1.48 / 1.46 - 1) ∧ |t₀ - 4.933 * 10 ^ (-6 : ℤ)| < 0.0005 * 10 ^ (-6 : ℤ) ∧
    |(1.48 / 1.46 - 1 : ℝ) - 0.0137| < 0.00005 ∧ |(4.933 * 10 ^ (-6 : ℤ) * 0.0137 : ℝ) - 6.8 * 10 ^ (-8 : ℤ)| < 0.05 * 10 ^ (-8 : ℤ) ∧ |t₁ - t₀ - 6.8 * 10 ^ (-8 : ℤ)| < 0.05 * 10 ^ (-8 : ℤ) := by
  refine ⟨(zamik t₀ t₁ h0 h1).1, by rw [h0, c0]; norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], ?_⟩
  rw [h1, h0, c0]; norm_num [abs_lt]
example := vlakno_zamik _ _ rfl rfl
/-- Naloga 1, odgovor: mejni kot a; žarek ostane ujet natanko pri vpadnih kotih do t ≈ 14,0°; zamik.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#vlakno-odgovor
besedilo: »mejni kot je okoli $80{,}6^\circ$, žarek mora vpasti pod kotom največ okoli $14{,}0^\circ$ glede na os, najbolj poševen ujet žarek pa po $1\,\mathrm{km}$ zamuja okoli $68\,\mathrm{ns}$« -/
theorem vlakno_odgovor (a t t₀ t₁ : ℝ) (a0 : 0 ≤ a) (a9 : a < 90) (ha : Lom 1.48 1.46 a 90) (p0 : 0 ≤ t) (p9 : t ≤ 90) (ht : 1.00 * sin (st t) = 1.48 * sin (st (90 - a)))
    (h0 : t₀ = 1000 / (c0 / 1.48)) (h1 : t₁ = t₀ * 1.48 / 1.46) : |a - 80.6| < 0.05 ∧ |t - 14.0| < 0.05 ∧
    (∀ x g, 0 ≤ x → x ≤ 90 → Lom 1.00 1.48 x g → ((¬∃ y, y < 90 ∧ Lom 1.48 1.46 (90 - g) y) ↔ x ≤ t)) ∧ |t₁ - t₀ - 68 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) := by
  refine ⟨(vlakno_mejni a a0 a9.le ha).2.2.1, (vlakno_vpadni a t a0 a9 ha p0 p9 ht).2.2.2.1, vlakno_vstop a t a0 a9 ha p0 p9 ht, ?_⟩
  rw [h1, h0, c0]; norm_num [abs_lt]
example := vlakno_odgovor _ _ _ _ mf_p.1 (ks_o (by norm_num) (by norm_num)) mf_p.2.2 celk.1 celk.2 celp rfl rfl

/-! ## Naloga 2 -/
/-- Naloga 2: dogovor o predznakih v dveh žarkih: slika je za lečo (b > 0) natanko pri f > 0 in a > f; pri f < 0 ali a < f je pred njo.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#dogovor-predznaki
besedilo: »Predznaki: $a > 0$ za predmet pred lečo; $b > 0$ za realno sliko za lečo, $b < 0$ za navidezno sliko pred njo; $f > 0$ za zbiralno, $f < 0$ za razpršilno lečo.« -/
theorem dogovor (f a P b y : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : (0 < b ↔ 0 < f ∧ f < a) ∧ (b < 0 ↔ f < 0 ∨ a < f) := by
  have b0 := ((slika_iff f a P b y hf ha.ne' hP.ne').1 h).1; have k : 0 < b ↔ 0 < f ∧ f < a := by
    constructor
    · intro g
      rcases lt_or_gt_of_ne hf with q | q
      · linarith [(razprsilna q ha hP h).1]
      · exact ⟨q, ((leca_prva 30 (-4) l1p).2.2.2 f a P b y q ha hP h).1 g⟩
    · rintro ⟨q, r⟩; exact (realna q r hP h).1
  refine ⟨k, ?_⟩
  have af : a ≠ f := by
    rintro rfl
    have := (slika_lin hf ha.ne' hP.ne' h).2; rw [sub_self, mul_zero, eq_comm, neg_eq_zero] at this; exact mul_ne_zero hP.ne' hf this
  constructor
  · intro g
    by_contra hh; push Not at hh
    linarith [k.2 ⟨lt_of_le_of_ne hh.1 hf.symm, lt_of_le_of_ne hh.2 af.symm⟩]
  · intro g
    refine lt_of_le_of_ne (not_lt.1 fun q => ?_) b0
    have := k.1 q
    rcases g with g | g <;> linarith
example := dogovor 10 15 2 30 (-4) (by norm_num) (by norm_num) two_pos sl1
/-- Naloga 2: žarek skozi središče gre naravnost skozi vrh predmeta (−a, P) in vrh slike (b, y), y < 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#podobna-sredisce
besedilo: »Predmet z višino $y$ stoji na razdalji $a > f$, slika z višino $|y'|$ nastane na razdalji $b$. Žarek skozi središče se ne lomi, zato podobna trikotnika dasta $|y'|/y = b/a$.« -/
theorem podobna_sredisce (a P b y : ℝ) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : P / -a = y / b) : |y| / P = b / a := by
  have e : y = -(P / a * b) := by rw [div_neg, eq_div_iff hb.ne'] at h; linarith
  have : 0 < P / a * b := by positivity
  rw [e, abs_neg, abs_of_pos this]; field_simp
example := podobna_sredisce 15 2 30 (-4) (by norm_num) two_pos (by norm_num) (by norm_num)
/-- Naloga 2: vzporedni žarek gre od (0, P) skozi gorišče (f, 0) do vrha slike (b, y), b > f.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#podobna-gorisce
besedilo: »Žarek, vzporeden z osjo, zadene lečo na višini $y$ in gre skozi gorišče za lečo; podobna trikotnika s katetama $f$, $y$ in $b - f$, $|y'|$ dasta $|y'|/y = (b - f)/f$.« -/
theorem podobna_gorisce (f P b y : ℝ) (hf : 0 < f) (hP : 0 < P) (hb : f < b) (h : (0 - P) / (f - 0) = (y - 0) / (b - f)) : |y| / P = (b - f) / f := by
  have q := sub_pos.2 hb; have e : y = -(P / f * (b - f)) := by rw [eq_div_iff q.ne'] at h; rw [← sub_zero y, ← h]; ring
  have : 0 < P / f * (b - f) := by positivity
  rw [e, abs_neg, abs_of_pos this]; field_simp
example := podobna_gorisce 10 2 30 (-4) (by norm_num) two_pos (by norm_num) (by norm_num)
/-- Naloga 2: algebra izpeljave za a, b, f ≠ 0.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#izenacimo
besedilo: »Izenačimo: $b/a = (b - f)/f$, torej $bf = ab - af$; deljenje z $abf$ da $1/a + 1/b = 1/f$.« -/
theorem izenacimo (a b f : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) (hf : f ≠ 0) (h : b / a = (b - f) / f) : b * f = a * b - a * f ∧ 1 / a + 1 / b = 1 / f := by
  rw [div_eq_div_iff ha hf] at h; refine ⟨by linarith, ?_⟩
  field_simp; linarith
example := izenacimo 15 30 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 2: povečava; isti enačbi veljata za vsako f ≠ 0 in vsako lego slike.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#naloga-povecava
besedilo: »Povečava: realna slika je obrnjena, zato je $y'$ negativen in $M = y'/y = -b/a$; za navidezne slike in razpršilne leče isti postopek z dogovorom o predznakih da isti enačbi.« -/
theorem naloga_povecava (f a P b y M : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) (hM : M = y / P) : (0 < b → y < 0) ∧ M = -(b / a) ∧ 1 / a + 1 / b = 1 / f :=
  ⟨(vrsta_slike f a P b y ha hP h).1.1, povecava f a P b y M hP.ne' h hM, enacba_lece f a P b y hf ha.ne' hP.ne' h⟩
example := naloga_povecava 10 15 2 30 (-4) (-2) (by norm_num) (by norm_num) two_pos sl1 (by norm_num)
example := (naloga_povecava 10 15 2 30 (-4) (-2) (by norm_num) (by norm_num) two_pos sl1 (by norm_num)).1 (by norm_num)
/-- Naloga 2: razpršilna leča.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#razprsilna-leca
besedilo: »Razpršilna leča: $f < 0$ in $a > 0$, zato $1/b = 1/f - 1/a < 0$ in $b < 0$ za vsak $a$. Ker je $1/|b| = 1/|f| + 1/a > 1/a$, je $|b| < a$ in $0 < M < 1$.« -/
theorem razprsilna_leca (f a P b y M : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) (hM : M = y / P) : 1 / b = 1 / f - 1 / a ∧ 1 / f - 1 / a < 0 ∧ b < 0 ∧
    1 / |b| = 1 / |f| + 1 / a ∧ 1 / |f| + 1 / a > 1 / a ∧ |b| < a ∧ 0 < M ∧ M < 1 := by
  obtain ⟨b0, c, d, e⟩ := razprsilna hf ha hP h; have k := enacba_lece f a P b y hf.ne ha.ne' hP.ne' h; have i : 1 / f < 0 := one_div_neg.2 hf
  have j : 0 < 1 / a := by positivity
  refine ⟨by linarith, by linarith, b0, ?_, ?_, c, by rw [hM]; positivity, by rw [hM, div_lt_one hP]; exact e⟩
  · rw [abs_of_neg b0, abs_of_neg hf, one_div_neg_eq_neg_one_div, one_div_neg_eq_neg_one_div]; linarith
  · rw [abs_of_neg hf, one_div_neg_eq_neg_one_div]; linarith
example := razprsilna_leca (-10) 10 2 (-5) 1 0.5 (by norm_num) (by norm_num) two_pos slr (by norm_num)
/-- Naloga 2, odgovor: pri razpršilni leči je slika realnega predmeta vedno med predmetom in lečo (−a < b < 0), pokončna in pomanjšana.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#razprsilna-odgovor
besedilo: »razpršilna leča da realnemu predmetu vedno navidezno, pokončno in pomanjšano sliko med predmetom in lečo.« -/
theorem razprsilna_odgovor (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : (-a < b ∧ b < 0) ∧ 0 < y ∧ y < P := by
  obtain ⟨b0, c, d, e⟩ := razprsilna hf ha hP h; rw [abs_of_neg b0] at c; exact ⟨⟨by linarith, b0⟩, d, e⟩
example := razprsilna_odgovor (-10) 10 2 (-5) 1 (by norm_num) (by norm_num) two_pos slr

/-! ## Drugače -/
/-- Na sliki: žarka za lečo sta premici P − (P/f)x in −(P/a)x; pri 0 < a < f se sekata le pri x < 0 (podaljška nazaj), pri a > f za lečo.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#presecisce-zarkov
besedilo: »Slika z lečo nastane v presečišču žarka, vzporednega z osjo, in žarka skozi središče; pri $a < f$ se sekata le podaljška nazaj.« -/
theorem presecisce (f a P : ℝ) (hf : 0 < f) (ha : 0 < a) (hP : 0 < P) : (a < f → ∀ x, P - P / f * x = -(P / a) * x → x < 0) ∧ (f < a → ∃ x > 0, P - P / f * x = -(P / a) * x) := by
  refine ⟨fun h x e => (lupa ha h hP ⟨rfl, e⟩).1, fun h => ?_⟩
  have s := slika_obstaja f a P hf.ne' ha.ne' h.ne'; exact ⟨_, div_pos (by positivity) (sub_pos.2 h), s.vzporedni.symm.trans s.sredinski⟩
example := presecisce 10 6 2 (by norm_num) (by norm_num) two_pos
example := (presecisce 10 6 2 (by norm_num) (by norm_num) two_pos).1 (by norm_num) (-15) (by norm_num)
example := (presecisce 10 15 2 (by norm_num) (by norm_num) two_pos).2 (by norm_num)
/-- Uporaba: najtanjša protiodbojna plast MgF₂ za 550 nm (dolžine v nm).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#protiodbojna-plast
besedilo: »Plast $\mathrm{MgF_2}$ ($n = 1{,}38$) z debelino $h = \lambda_0/(4n) \approx 550\,\mathrm{nm}/(4 \cdot 1{,}38) \approx 100\,\mathrm{nm}$ na lečah skoraj odpravi odboj zelene svetlobe.« -/
theorem protiodbojna_plast (h : ℝ) (H : IsLeast {h | 0 < h ∧ ∀ τ, odbita 550 1.38 h 1 1 τ = 0} h) : h = 550 / (4 * 1.38) ∧ |h - 100| < 0.5 := by
  have e := H.unique (najtanjsa (lam₀ := 550) (n := 1.38) (by norm_num) (by norm_num))
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩
example := protiodbojna_plast _ (najtanjsa (by norm_num) (by norm_num))

/-- Čas od A = (0, h₁) do B = (D, −h₂) prek točke (x, 0) na meji. -/
noncomputable def cas (n₁ n₂ c₀ h₁ h₂ D x : ℝ) : ℝ := n₁ * √(h₁ ^ 2 + x ^ 2) / c₀ + n₂ * √(h₂ ^ 2 + (D - x) ^ 2) / c₀
/-- Bolj natančno: čas je vsota razdalj (Pitagora), deljenih s hitrostma c₀/n₁ in c₀/n₂.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#fermat-cas
besedilo: »$$t(x) = \frac{n_1\sqrt{h_1^2 + x^2}}{c_0} + \frac{n_2\sqrt{h_2^2 + (D - x)^2}}{c_0}.$$« -/
theorem fermat_cas (n₁ n₂ c₀ h₁ h₂ D x : ℝ) : √((x - 0) ^ 2 + (0 - h₁) ^ 2) / (c₀ / n₁) + √((D - x) ^ 2 + (-h₂ - 0) ^ 2) / (c₀ / n₂) = cas n₁ n₂ c₀ h₁ h₂ D x := by
  rw [cas, show (x - 0) ^ 2 + (0 - h₁) ^ 2 = h₁ ^ 2 + x ^ 2 by ring, show (D - x) ^ 2 + (-h₂ - 0) ^ 2 = h₂ ^ 2 + (D - x) ^ 2 by ring, div_div_eq_mul_div, div_div_eq_mul_div,
    mul_comm n₁, mul_comm n₂]
/-- Bolj natančno: t'(x) = 0 je lomni zakon za kota α, β ob pravokotnici (sinus je nasprotna kateta, deljena s hipotenuzo).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#fermat-odvod
besedilo: »Pogoj $t'(x) = 0$ da $n_1\,x/\sqrt{h_1^2 + x^2} = n_2\,(D - x)/\sqrt{h_2^2 + (D - x)^2}$, kar je ravno $n_1\sin\alpha = n_2\sin\beta$.« -/
theorem fermat_odvod (n₁ n₂ c₀ h₁ h₂ D x α β : ℝ) (h0 : 0 < c₀) (h1 : 0 < h₁) (h2 : 0 < h₂) (hα : sin α = x / √(h₁ ^ 2 + x ^ 2)) (hβ : sin β = (D - x) / √(h₂ ^ 2 + (D - x) ^ 2)) :
    (deriv (cas n₁ n₂ c₀ h₁ h₂ D) x = 0 ↔ n₁ * x / √(h₁ ^ 2 + x ^ 2) = n₂ * (D - x) / √(h₂ ^ 2 + (D - x) ^ 2)) ∧ (deriv (cas n₁ n₂ c₀ h₁ h₂ D) x = 0 ↔ n₁ * sin α = n₂ * sin β) := by
  have p1 : 0 < h₁ ^ 2 + x ^ 2 := by positivity
  have p2 : 0 < h₂ ^ 2 + (D - x) ^ 2 := by positivity
  have q1 := sqrt_pos.2 p1; have q2 := sqrt_pos.2 p2; have d1 : HasDerivAt (fun x => √(h₁ ^ 2 + x ^ 2)) (x / √(h₁ ^ 2 + x ^ 2)) x := by
    refine ((((hasDerivAt_id' x).fun_pow 2).const_add (h₁ ^ 2)).sqrt p1.ne').congr_deriv ?_
    field_simp; norm_num
  have d2 : HasDerivAt (fun x => √(h₂ ^ 2 + (D - x) ^ 2)) (-((D - x) / √(h₂ ^ 2 + (D - x) ^ 2))) x := by
    refine (((((hasDerivAt_id' x).const_sub D).fun_pow 2).const_add (h₂ ^ 2)).sqrt p2.ne').congr_deriv ?_
    field_simp; ring
  have d : deriv (cas n₁ n₂ c₀ h₁ h₂ D) x = (n₁ * x / √(h₁ ^ 2 + x ^ 2) - n₂ * (D - x) / √(h₂ ^ 2 + (D - x) ^ 2)) / c₀ := by
    refine ((((d1.const_mul n₁).div_const c₀).add ((d2.const_mul n₂).div_const c₀)).congr_deriv ?_).deriv
    ring
  have k : deriv (cas n₁ n₂ c₀ h₁ h₂ D) x = 0 ↔ n₁ * x / √(h₁ ^ 2 + x ^ 2) = n₂ * (D - x) / √(h₂ ^ 2 + (D - x) ^ 2) := by
    rw [d, div_eq_zero_iff, sub_eq_zero]; simp [h0.ne']
  exact ⟨k, by rw [k, hα, hβ, mul_div_assoc, mul_div_assoc]⟩
example := fermat_odvod 1 1 1 1 1 0 0 0 0 one_pos one_pos one_pos (by simp) (by simp)
/-- Bolj natančno: polji E₀ sin(2πτ) in E₀ sin(2πτ − δ) z δ = 2πd sin θ/λ.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#amplituda-dveh-rez
besedilo: »Polji s fazno razliko $\delta = 2\pi d\sin\theta/\lambda$ dasta amplitudo $2E_0\cos(\delta/2)$, jakost pa je sorazmerna s kvadratom amplitude:« -/
theorem amplituda (E₀ lam d θ δ k : ℝ) (h : δ = 2 * π * d * sin θ / lam) : (∀ τ, E₀ * sin (2 * π * (τ - d * sin θ / lam)) = E₀ * sin (2 * π * τ - δ)) ∧
    (∀ τ, E₀ * sin (2 * π * τ) + E₀ * sin (2 * π * τ - δ) = 2 * E₀ * cos (δ / 2) * sin (2 * π * τ - δ / 2)) ∧ k * (2 * E₀ * cos (δ / 2)) ^ 2 = 4 * (k * E₀ ^ 2) * cos (δ / 2) ^ 2 := by
  refine ⟨fun τ => by rw [h]; congr 2; ring, fun τ => ?_, by ring⟩
  have a := sin_add (2 * π * τ - δ / 2) (δ / 2); have b := sin_sub (2 * π * τ - δ / 2) (δ / 2); rw [show 2 * π * τ - δ / 2 + δ / 2 = 2 * π * τ by ring] at a
  rw [show 2 * π * τ - δ / 2 - δ / 2 = 2 * π * τ - δ by ring] at b
  rw [a, b]; ring
example := amplituda 1 1 1 1 _ 1 rfl
/-- Bolj natančno: jakost k·(amplituda)² vsote valov dveh rež; j₁ = kE₀² je jakost ene. Velja za vsak par (A, φ), ki opiše vsoto kot A sin(2πτ − φ).
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#jakost-dveh-rez
besedilo: »$$j(\theta) = 4j_1\cos^2\!\left(\frac{\pi d\sin\theta}{\lambda}\right).$$« -/
theorem jakost (E₀ lam d θ k A φ j j₁ : ℝ) (h : ∀ τ, E₀ * sin (2 * π * τ) + E₀ * sin (2 * π * (τ - d * sin θ / lam)) = A * sin (2 * π * τ - φ)) (hj : j = k * A ^ 2) (h1 : j₁ = k * E₀ ^ 2) :
    j = 4 * j₁ * cos (π * d * sin θ / lam) ^ 2 := by
  obtain ⟨a, b, -⟩ := amplituda E₀ lam d θ _ k rfl
  have e : ∀ τ, A * sin (2 * π * τ - φ) = 2 * E₀ * cos (π * d * sin θ / lam) * sin (2 * π * τ - π * d * sin θ / lam) := fun τ => by
    rw [← h, a, b]; congr 3 <;> ring_nf
  have u := e 0; have v := e (1 / 4); rw [show 2 * π * (1 / 4) = π / 2 by ring, sin_pi_div_two_sub, sin_pi_div_two_sub] at v
  rw [mul_zero, zero_sub, zero_sub, sin_neg, sin_neg] at u; have x := sin_sq_add_cos_sq φ; have y := sin_sq_add_cos_sq (π * d * sin θ / lam)
  generalize π * d * sin θ / lam = ψ at *
  have AB : A ^ 2 = (2 * E₀ * cos ψ) ^ 2 := by
    calc A ^ 2 = (A * -sin φ) ^ 2 + (A * cos φ) ^ 2 := by linear_combination -(A ^ 2) * x
      _ = (2 * E₀ * cos ψ * -sin ψ) ^ 2 + (2 * E₀ * cos ψ * cos ψ) ^ 2 := by rw [u, v]
      _ = (2 * E₀ * cos ψ) ^ 2 := by linear_combination (2 * E₀ * cos ψ) ^ 2 * y
  rw [hj, h1, AB]; ring
example := jakost 1 1 1 0 1 2 0 4 1 (fun τ => by simp; ring) (by norm_num) (by norm_num)
/-- Vsota N valov s sosedno fazno razliko b.
pomozno -/
theorem vsota (a b : ℝ) (N : ℕ) : 2 * sin (b / 2) * ∑ k ∈ Finset.range N, sin (a - k * b) = cos (a - N * b + b / 2) - cos (a + b / 2) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, mul_add, ih]; have x := cos_add (a - N * b) (b / 2); have y := cos_sub (a - N * b) (b / 2)
    push_cast
    rw [show a - (N + 1) * b + b / 2 = a - N * b - b / 2 by ring, x, y]; ring
/-- Bolj natančno, mrežica z N ≥ 2 režami: v glavni ojačitvi je amplituda N-kratna, jakost N²-kratna; pri sin θ, večjem za λ/(Nd), je vsota že nič; ojačitev reda m za λ + Δλ
pade v ta prvi minimum λ natanko pri λ/Δλ = mN.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#locljivost-mrezice
besedilo: »Pri mrežici z $N$ režami so glavne ojačitve $N^2$-krat svetlejše in široke le okoli $\lambda/(Nd)$, zato ima mrežica **ločljivost** $\lambda/\Delta\lambda = mN$.« -/
theorem locljivost (N : ℕ) (lam dl d θ θ' : ℝ) (m : ℕ) (hN : 2 ≤ N) (hl : 0 < lam) (hd : 0 < d) (h1 : 0 < dl) (h : d * sin θ = m * lam) (h' : sin θ' = sin θ + lam / (N * d)) :
    (∀ E₀ k τ : ℝ, ∑ i ∈ Finset.range N, E₀ * sin (2 * π * (τ - i * (d * sin θ / lam))) = N * E₀ * sin (2 * π * τ) ∧ k * (N * E₀) ^ 2 = N ^ 2 * (k * E₀ ^ 2)) ∧
    (∀ τ, ∑ i ∈ Finset.range N, sin (2 * π * (τ - i * (d * sin θ' / lam))) = 0) ∧ (d * sin θ' = m * (lam + dl) ↔ lam / dl = m * N) := by
  have n0 : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have e : d * sin θ' = m * lam + lam / N := by rw [h', mul_add, h]; field_simp
  refine ⟨fun E₀ k τ => ⟨?_, by ring⟩, fun τ => ?_, ?_⟩
  · have := (mr_iff hN hl.ne' d θ).2 ⟨m, by rw [h]; push_cast; rfl⟩ τ
    rw [← Finset.mul_sum, this]; ring
  · have q : d * sin θ' / lam = m + 1 / N := by rw [e]; field_simp
    have v := vsota (2 * π * τ) (2 * π * (m + 1 / N)) N
    have w : 2 * π * τ - N * (2 * π * (m + 1 / N)) + 2 * π * (m + 1 / N) / 2 = 2 * π * τ + 2 * π * (m + 1 / N) / 2 - ((N * m + 1 : ℕ) : ℝ) * (2 * π) := by
      push_cast; field_simp; ring
    rw [w, cos_sub_nat_mul_two_pi, sub_self] at v; have s : sin (2 * π * (m + 1 / N) / 2) ≠ 0 := by
      rw [show 2 * π * (m + 1 / N) / 2 = π / N + m * π by ring, sin_add_nat_mul_pi]
      have : 0 < sin (π / N) := sin_pos_of_pos_of_lt_pi (by positivity) (div_lt_self pi_pos (by exact_mod_cast (by omega : 1 < N)))
      positivity
    have r := (mul_eq_zero.1 v).resolve_left (mul_ne_zero two_ne_zero s); rw [q, ← r]; exact Finset.sum_congr rfl fun i _ => by congr 1; ring
  · rw [e, mul_add, add_right_inj, div_eq_iff n0.ne', div_eq_iff h1.ne']
    constructor <;> intro g <;> linarith
example := locljivost 2 1 1 2 0 (arcsin (1 / 4)) 0 le_rfl one_pos two_pos one_pos (by simp) (by rw [sin_arcsin] <;> norm_num)

/-! ## Preveri se -/
/-- pomozno -/ theorem ms {a : ℝ} (h0 : 0 ≤ a) (h9 : a ≤ 90) (h : Lom 1.50 1.00 a 90) : 41.8 < a ∧ a < 41.82 :=
  kot _ _ h0 h9 (mejni_kot _ _ a (by norm_num) h) (by norm_num) (by norm_num) (by norm_num)
    (sin_meja 41.8 0 _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (sin_meja 41.82 _ 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem ms_p : 0 ≤ ks (1.00 / 1.50) ∧ ks (1.00 / 1.50) ≤ 90 ∧ Lom 1.50 1.00 (ks (1.00 / 1.50)) 90 := mej_p (by norm_num) (by norm_num)
/-- Vprašanje 1, napačna pot 48,8°: kot s sinusom 0,752 (mejni kot za vodo), za steklo je za skoraj 7° manjši.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz1-voda
besedilo: »To je $\arcsin 0{,}752$, mejni kot za vodo z $n = 1{,}33$; vzel si lomni količnik vode namesto stekla.« -/
theorem kviz1_voda (x a : ℝ) (x0 : 0 ≤ x) (x9 : x ≤ 90) (hx : Lom 1.33 1.00 x 90) (a0 : 0 ≤ a) (a9 : a ≤ 90) (ha : Lom 1.50 1.00 a 90) :
    |sin (st x) - 0.752| < 0.0005 ∧ |x - 48.8| < 0.05 ∧ 6 < x - a := by
  have k := mv x0 x9 hx; have k' := ms a0 a9 ha
  exact ⟨by rw [mejni_kot _ _ x (by norm_num) hx]; norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by linarith [k.1, k'.2]⟩
example := kviz1_voda _ _ mv_p.1 mv_p.2.1 mv_p.2.2 ms_p.1 ms_p.2.1 ms_p.2.2
/-- pomozno -/ theorem ktp : 0 ≤ kt 1.50 ∧ kt 1.50 < 90 ∧ tan (st (kt 1.50)) = 1.50 := kt_p (by norm_num)
/-- Vprašanje 1, napačna pot 56,3°: kot s tangensom 1,50; njegov sinus ni n₂/n₁ in ni mejni kot.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz1-tangens
besedilo: »To je $\arctan 1{,}50$; pri mejnem kotu velja $\sin\alpha_m = n_2/n_1$, ne tangens.« -/
theorem kviz1_tangens (x a : ℝ) (x0 : 0 ≤ x) (x9 : x < 90) (hx : tan (st x) = 1.50) (a0 : 0 ≤ a) (a9 : a ≤ 90) (ha : Lom 1.50 1.00 a 90) :
    |x - 56.3| < 0.05 ∧ sin (st a) = 1.00 / 1.50 ∧ sin (st x) ≠ 1.00 / 1.50 ∧ a ≠ x := by
  have s := sin_t 0.832 0.8321 x0 x9 hx (by norm_num) (by norm_num) (by norm_num)
  have k := kot 56.25 56.35 x0 x9.le rfl (by norm_num) (by norm_num) (by norm_num)
    ((sin_meja 56.25 0 0.832 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.trans s.1)
    (s.2.trans (sin_meja 56.35 0.8321 1 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  have k' := ms a0 a9 ha; refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], mejni_kot _ _ a (by norm_num) ha, fun e => ?_, fun e => by linarith [k.1, k'.2]⟩
  rw [e] at s; norm_num at s
example := kviz1_tangens _ _ ktp.1 ktp.2.1 ktp.2.2 ms_p.1 ms_p.2.1 ms_p.2.2
/-- Vprašanje 1.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz1-izid
besedilo: »$\sin\alpha_m = 1{,}00/1{,}50 = 0{,}667$, torej $\alpha_m \approx 41{,}8^\circ$.« -/
theorem kviz1_izid (a : ℝ) (a0 : 0 ≤ a) (a9 : a ≤ 90) (ha : Lom 1.50 1.00 a 90) : sin (st a) = 1.00 / 1.50 ∧ |(1.00 / 1.50 : ℝ) - 0.667| < 0.0005 ∧ |a - 41.8| < 0.05 := by
  have k := ms a0 a9 ha; exact ⟨mejni_kot _ _ a (by norm_num) ha, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩
example := kviz1_izid _ ms_p.1 ms_p.2.1 ms_p.2.2
/-- Vprašanje 2, napačna pot z navidezno sliko: ta nastane pri zbiralni leči natanko pri a < f, tu pa je a = 40 = 2·20.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz2-navidezna
besedilo: »Navidezna slika nastane le, ko je predmet znotraj goriščne razdalje ($a < f$); tu je $a = 2f$.« -/
theorem kviz2_navidezna : (∀ f a P b y : ℝ, 0 < f → 0 < a → 0 < P → Slika f a P b y → (b < 0 ↔ a < f)) ∧ (40 : ℝ) = 2 * 20 ∧ ¬(40 : ℝ) < 20 := by
  refine ⟨fun f a P b y hf ha hP h => ?_, by norm_num, by norm_num⟩
  rw [(dogovor f a P b y hf.ne' ha hP h).2]; exact ⟨fun g => g.resolve_left (not_lt.2 hf.le), Or.inr⟩
example := kviz2_navidezna.1 10 6 2 (-15) 5 (by norm_num) (by norm_num) two_pos sl2
/-- pomozno -/ theorem kv2 {P b y : ℝ} (hP : 0 < P) (h : Slika 20 40 P b y) : b = 40 ∧ y = -P := by
  obtain ⟨p, q⟩ := slika_lin (by norm_num) (by norm_num) hP.ne' h
  constructor <;> linarith
/-- pomozno -/ theorem kv2p : Slika 20 40 1 40 (-1) := by constructor <;> norm_num
/-- Vprašanje 2, napačna pot s sliko v gorišču: pri nobeni končni razdalji a slika ni pri f (razlika b − f = f²/(a − f) gre proti 0, ko a raste); tu je b = 40.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz2-gorisce
besedilo: »Misliš, da slika nastane v gorišču; tam nastane le slika zelo oddaljenega predmeta. Enačba leče da $b = 40\,\mathrm{cm}$.« -/
theorem kviz2_gorisce : (∀ f a P b y : ℝ, 0 < f → f < a → 0 < P → Slika f a P b y → b - f = f ^ 2 / (a - f) ∧ b ≠ f) ∧
    (∀ f : ℝ, Filter.Tendsto (fun a => f ^ 2 / (a - f)) Filter.atTop (nhds 0)) ∧ ∀ P b y : ℝ, 0 < P → Slika 20 40 P b y → b = 40 := by
  refine ⟨fun f a P b y hf ha hP h => ?_, fun f => ?_, fun P b y hP h => (kv2 hP h).1⟩
  · have q := sub_pos.2 ha
    have k := (slika_lin hf.ne' (hf.trans ha).ne' hP.ne' h).1; have e : b - f = f ^ 2 / (a - f) := by rw [eq_div_iff q.ne']; linarith
    have : 0 < f ^ 2 / (a - f) := by positivity
    exact ⟨e, fun g => by rw [g, sub_self] at e; linarith⟩
  · exact Filter.Tendsto.div_atTop tendsto_const_nhds (Filter.tendsto_atTop_add_const_right _ _ Filter.tendsto_id)
example := kviz2_gorisce.1 10 15 2 30 (-4) (by norm_num) (by norm_num) two_pos sl1
example := kviz2_gorisce.2.2 1 40 (-1) one_pos kv2p
/-- Vprašanje 2.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz2-izid
besedilo: »$1/b = 1/20 - 1/40 = 1/40$, torej $b = 40\,\mathrm{cm}$ in $M = -40/40 = -1$.« -/
theorem kviz2_izid (P b y M : ℝ) (hP : 0 < P) (h : Slika 20 40 P b y) (hM : M = y / P) : 1 / b = 1 / 20 - 1 / 40 ∧ (1 / 20 - 1 / 40 : ℝ) = 1 / 40 ∧ b = 40 ∧ M = -40 / 40 ∧ M = -1 := by
  obtain ⟨rfl, rfl⟩ := kv2 hP h; have : M = -1 := by rw [hM]; field_simp
  rw [this]; norm_num
example := kviz2_izid 1 40 (-1) (-1) one_pos kv2p (by norm_num)
/-- Vprašanje 3: razmik λL/d je obratno sorazmeren z d: pri dvakratnem d je pol manjši.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz3-izid
besedilo: »$\Delta y = \lambda L/d$ je obratno sorazmeren z $d$.« -/
theorem kviz3_izid (lam L d : ℝ) (m : ℤ) (a b a' b' : ℝ) (hd : 0 < d) (h1 : d * sin a = m * lam) (h2 : d * sin b = (m + 1 : ℤ) * lam) (h3 : 2 * d * sin a' = m * lam)
    (h4 : 2 * d * sin b' = (m + 1 : ℤ) * lam) : L * sin b - L * sin a = lam * L / d ∧ L * sin b' - L * sin a' = (L * sin b - L * sin a) / 2 ∧ ∀ k : ℝ, lam * L / (k * d) = lam * L / d / k := by
  push_cast at h2 h4
  have e : L * sin b - L * sin a = lam * L / d := by rw [eq_div_iff hd.ne']; linear_combination L * h2 - L * h1
  refine ⟨e, ?_, fun k => by rw [div_div, mul_comm d k]⟩
  rw [e, div_div, eq_div_iff (by positivity)]; linear_combination L * h4 - L * h3
example := kviz3_izid 1 1 2 0 0 (π / 6) 0 (arcsin (1 / 4)) two_pos (by simp) (by rw [sin_pi_div_six]; norm_num) (by simp) (by rw [sin_arcsin] <;> norm_num)
/-- Vprašanje 4, napačna pot 0,04: obratna vrednost centimetrov; pravilna je 100-krat večja.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz4-centimetri
besedilo: »To je $1/25$ s centimetri; dioptrija je $\mathrm{m^{-1}}$, zato mora biti $f$ v metrih.« -/
theorem kviz4_centimetri : (1 / 25 : ℝ) = 0.04 ∧ (1 / (25 / 100) : ℝ) = 100 * (1 / 25) ∧ (1 / (25 / 100) : ℝ) ≠ 0.04 := by norm_num
/-- Vprašanje 4.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz4-izid
besedilo: »Lomnost je $1/f$ z $f$ v metrih: $1/0{,}25\,\mathrm{m} = 4\,\mathrm{m^{-1}} = 4\,\mathrm{dpt}$.« -/
theorem kviz4_izid (f : ℝ) (h : f = 25 / 100) : f = 0.25 ∧ 1 / f = 1 / 0.25 ∧ 1 / f = 4 := by rw [h]; norm_num
example := kviz4_izid (25 / 100) rfl
/-- Vprašanje 5, napačna pot zrak → steklo (n₁ < n₂): lomljeni žarek obstaja vedno, lomni kot je manjši od vpadnega in pod 90.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz5-gostejsa
besedilo: »Pri prehodu v optično gostejšo snov se žarek lomi k pravokotnici, zato je lomni kot vedno manjši od $90^\circ$ in lomljeni žarek vedno obstaja.« -/
theorem kviz5_gostejsa (n₁ n₂ x : ℝ) (h1 : 0 < n₁) (h : n₁ < n₂) (x0 : 0 < x) (x9 : x ≤ 90) : (∃ y, Lom n₁ n₂ x y) ∧ ∀ y, Lom n₁ n₂ x y → y < x ∧ y < 90 :=
  ⟨⟨_, lom_prica' n₁ n₂ x h1 h.le x0.le x9⟩, fun _ l => ⟨lom_smer l h1 x0 x9 h, (lom_smer l h1 x0 x9 h).trans_le x9⟩⟩
example := kviz5_gostejsa 1.00 1.50 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (kviz5_gostejsa 1.00 1.50 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 _ (lom_prica' 1.00 1.50 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
/-- Vprašanje 5, napačna pot »vsak prehod«: sin α = n₂/n₁ ima pri n₂ > n₁ nobeno rešitev, pri n₂ < n₁ pa mejni kot pod 90.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz5-vsak-prehod
besedilo: »Misliš, da dovolj velik vpadni kot vedno zadošča; mejni kot obstaja le, če je $n_2/n_1 < 1$; pri prehodu v gostejšo snov enačba $\sin\alpha_m = n_2/n_1$ nima rešitve.« -/
theorem kviz5_vsak (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : (n₁ < n₂ → ¬∃ α : ℝ, sin α = n₂ / n₁) ∧ ((∃ x, 0 ≤ x ∧ x < 90 ∧ sin (st x) = n₂ / n₁) ↔ n₂ / n₁ < 1) := by
  refine ⟨fun h => ?_, ?_, fun h => ?_⟩
  · rintro ⟨α, e⟩
    have := sin_le_one α; rw [e, div_le_one h1] at this; linarith
  · rintro ⟨x, x0, x9, e⟩
    have := sin_raste x0 x9 le_rfl
    rwa [s90, e] at this
  · have q : 0 ≤ n₂ / n₁ := by positivity
    exact ⟨_, (ks_p q h.le).1, ks_o q h, (ks_p q h.le).2.2⟩
example := kviz5_vsak 1 2 one_pos two_pos
example := (kviz5_vsak 1 2 one_pos two_pos).1 one_lt_two
/-- Vprašanje 5: iz vode v zrak lomljenega žarka ni natanko nad mejnim kotom 48,8°; v gostejšo ali enako snov vedno obstaja.
trditev: UNI-ULFKKT-FIZ/geometrijska-in-valovna-optika#kviz5-izid
besedilo: »Totalni odboj je mogoč le pri prehodu iz optično gostejše v redkejšo snov, tu pri vpadnih kotih nad $48{,}8^\circ$.« -/
theorem kviz5_izid (a : ℝ) (a0 : 0 ≤ a) (a9 : a ≤ 90) (ha : Lom 1.33 1.00 a 90) : |a - 48.8| < 0.05 ∧ (∀ x, 0 ≤ x → x ≤ 90 → ((¬∃ y, Lom 1.33 1.00 x y) ↔ a < x)) ∧
    ∀ n₁ n₂ : ℝ, 0 < n₁ → 0 < n₂ → ((∃ x, 0 ≤ x ∧ x ≤ 90 ∧ ¬∃ y, Lom n₁ n₂ x y) ↔ n₂ < n₁) :=
  ⟨(lom_mejni a a0 a9 ha).2.2.1, fun x x0 x9 => by rw [((mejni (by norm_num) (by norm_num) a0 a9 ha).2 x x0 x9).1, not_le], napaka_smer⟩
example := kviz5_izid _ mv_p.1 mv_p.2.1 mv_p.2.2
example := (kviz5_izid _ mv_p.1 mv_p.2.1 mv_p.2.2).2.1 60 (by norm_num) (by norm_num)
example := (kviz5_izid _ mv_p.1 mv_p.2.1 mv_p.2.2).2.2 1.33 1.00 (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.GeometrijskaInValovnaOptika
