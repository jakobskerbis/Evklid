/-
vir: content/lessons/MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku.md
sha256: 08f661272801a3a620ed58d153348beb235d8d81ae3c17f6b886c54ae656ecd5
Model: pravokotni trikotnik je `Prav A B C` (∠BCA = π/2, A ≠ C, B ≠ C) v evklidskem prostoru: a = |BC| je nasprotna, b = |AC|
priležna kateta kota α = ∠CAB, c = |AB| hipotenuza, β = ∠CBA; zveze zbere `Zv`. Koti so v radianih (θ° = θ·π/180, 30° = π/6 …),
dolžine brez enot, tan⁻¹ je `arctan`, »≈ a« na k decimalk je |vrednost − a| < ½·10⁻ᵏ. Ploščina `ploscina` je polovica zmnožka
stranice AC in višine c·sin α nanjo (enaka ab/2). Primer 3: `Stolp` (dve opazovališči, kota 45° in 30°, razlika 20). Naloga 2:
`Romb` je vsak romb z diagonalama 10 in 6 v evklidskem prostoru (`naloga2_romb` je konkretni romb v ℂ). Numerične vrednosti sin/cos so
dokazane s Taylorjevim polinomom stopnje 9 z ostankom (`Complex.exp_bound`, n = 10) in mejo |π − 3,1415926536| ≤ 10⁻¹⁰; kote nad
57° prevedemo na komplementarne; tan⁻¹ z monotonostjo.
Ni v Leanu: zgodovina (Galilei), simulacija in risbe, vrtenje hipotenuze kot opis (dokazana je monotonost), poimenovanje katet kot
besedilo, delovanje računala (DEG/RAD, tipke; dokazani so sin 30 ≈ −0,988 za 30 rad, sin 30° = 0,5, arcsin 0,5 = 30°), da za sončni
žarek, lestev, palico in stolp nastane pravokotni trikotnik (vzeto kot model), »definicije v trikotniku, ki ni pravokoten« (opis),
ploščina romba e·f/2 = |AB|·v kot mera (dokazan je račun 10·6/2 = 30 = √34·30/√34), Postopek (navodila), vprašanja, točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.KotneFunkcijeVPravokotnemTrikotniku

open Real EuclideanGeometry Set

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-! ## Pomožne numerične ocene (Taylorjev polinom stopnje 9 z ostankom, kot v `MAT_SS_3`) -/
/-- Pomožna trditev (Taylor z ostankom iz `Complex.exp_bound`, n = 10): za `|x| ≤ 1` sta `cos x` in `sin x` oddaljena od Taylorjevih polinomov največ
`|x|¹⁰·11/36288000`.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) :
    |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num); have h2 : Complex.I ^ 2 = -1 := Complex.I_sq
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
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9, Nat.factorial]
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
  rw [hk] at hb; constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]
/-- Pomožna trditev: `|π − 3,1415926536| ≤ 10⁻¹⁰` (iz `pi_gt_d20`, `pi_lt_d20`).
pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20; have h2 := pi_lt_d20; rw [abs_le]; constructor <;> norm_num at * <;> linarith
/-- Pomožna trditev: `cos` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v `q = θ·3,1415926536/180`.
pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).1; rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul, abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.cos (θ * π / 180) - Real.cos q) +
        (Real.cos q - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_cos_sub_cos_le _ _).trans hd) ht)
/-- Pomožna trditev: `sin` pri kotu `θ°` (`0 ≤ θ ≤ 57`) je blizu Taylorjevega polinoma v `q = θ·3,1415926536/180`.
pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2; rw [abs_of_nonneg hq0] at ht
  have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul, abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)
/-- Pomožna trditev: spodnja in zgornja meja za `sin θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
pomozno -/
theorem sin_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (hlo : lo ≤ ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : ((θ * 3.1415926536 / 180) - (θ * 3.1415926536 / 180) ^ 3 / 6 +
      (θ * 3.1415926536 / 180) ^ 5 / 120 - (θ * 3.1415926536 / 180) ^ 7 / 5040 +
      (θ * 3.1415926536 / 180) ^ 9 / 362880) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.sin (θ * π / 180) ∧ Real.sin (θ * π / 180) ≤ hi := by
  have h := sin_stopinj θ _ rfl h0 h1; rw [abs_le] at h; constructor <;> linarith [h.1, h.2]
/-- Pomožna trditev: spodnja in zgornja meja za `cos θ°` (`0 ≤ θ ≤ 57`); pogoja na meje preveri `norm_num`.
pomozno -/
theorem cos_meja (θ lo hi : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) (hlo : lo ≤ (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) -
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)))
    (hhi : (1 - (θ * 3.1415926536 / 180) ^ 2 / 2 + (θ * 3.1415926536 / 180) ^ 4 / 24 -
      (θ * 3.1415926536 / 180) ^ 6 / 720 + (θ * 3.1415926536 / 180) ^ 8 / 40320) +
      (θ / 180 * (1 / 10 ^ 10) + (θ * 3.1415926536 / 180) ^ 10 * (11 / 36288000)) ≤ hi) :
    lo ≤ Real.cos (θ * π / 180) ∧ Real.cos (θ * π / 180) ≤ hi := by
  have h := cos_stopinj θ _ rfl h0 h1; rw [abs_le] at h; constructor <;> linarith [h.1, h.2]
/-- Pomožna trditev: če je tan lo° < v < tan hi° (zapisano kot sin lo° < v·cos lo° in v·cos hi° < sin hi°) za 0 ≤ lo ≤ hi ≤ 57, je lo < arctan v ·
180/π < hi (kot v stopinjah).
pomozno -/
theorem arctan_stopinj (v lo hi : ℝ) (h0 : 0 ≤ lo) (hlh : lo ≤ hi) (h1 : hi ≤ 57) (hs1 : Real.sin (lo * π / 180) < v * Real.cos (lo * π / 180))
    (hs2 : v * Real.cos (hi * π / 180) < Real.sin (hi * π / 180)) :
    lo < Real.arctan v * 180 / π ∧ Real.arctan v * 180 / π < hi := by
  have hp := Real.pi_pos; have p1 := Real.pi_gt_d2
  have hlo1 : -(π / 2) < lo * π / 180 := by nlinarith
  have hlo2 : lo * π / 180 < π / 2 := by nlinarith
  have hhi1 : -(π / 2) < hi * π / 180 := by nlinarith
  have hhi2 : hi * π / 180 < π / 2 := by nlinarith
  have c1 : 0 < Real.cos (lo * π / 180) := Real.cos_pos_of_mem_Ioo ⟨hlo1, hlo2⟩
  have c2 : 0 < Real.cos (hi * π / 180) := Real.cos_pos_of_mem_Ioo ⟨hhi1, hhi2⟩
  have t1 : Real.tan (lo * π / 180) < v := by rw [Real.tan_eq_sin_div_cos, div_lt_iff₀ c1]; linarith
  have t2 : v < Real.tan (hi * π / 180) := by rw [Real.tan_eq_sin_div_cos, lt_div_iff₀ c2]; linarith
  have a1 : lo * π / 180 < Real.arctan v := by have := Real.arctan_strictMono t1; rwa [Real.arctan_tan hlo1 hlo2] at this
  have a2 : Real.arctan v < hi * π / 180 := by have := Real.arctan_strictMono t2; rwa [Real.arctan_tan hhi1 hhi2] at this
  constructor
  · rw [lt_div_iff₀ hp]; linarith
  · rw [div_lt_iff₀ hp]; linarith

/-! ## Pomožne trditve -/
/-- Pomožna trditev: če je lo·y < x < hi·y za y > 0, je lo < x/y < hi.
pomozno -/
theorem div_med (x y lo hi : ℝ) (hy : 0 < y) (h1 : lo * y < x) (h2 : x < hi * y) : lo < x / y ∧ x / y < hi :=
  ⟨(lt_div_iff₀ hy).mpr h1, (div_lt_iff₀ hy).mpr h2⟩
/-- Pomožna trditev: cos θ° > 0 za 0 ≤ θ ≤ 57.
pomozno -/
theorem cos_poz (θ : ℝ) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : 0 < cos (θ * π / 180) := by
  have hp := pi_pos
  exact cos_pos_of_mem_Ioo ⟨by nlinarith, by nlinarith⟩
/-- Pomožna trditev: 1,732050 < √3 < 1,732051 in (√3)² = 3.
pomozno -/
theorem koren3 : (1.732050 : ℝ) < √3 ∧ √3 < 1.732051 ∧ √3 ^ 2 = 3 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num, Real.sq_sqrt (by norm_num)⟩
/-- Pomožna trditev: 1,41421 < √2 < 1,41422 in (√2)² = 2.
pomozno -/
theorem koren2 : (1.41421 : ℝ) < √2 ∧ √2 < 1.41422 ∧ √2 ^ 2 = 2 :=
  ⟨by rw [Real.lt_sqrt (by norm_num)]; norm_num, by rw [Real.sqrt_lt' (by norm_num)]; norm_num, Real.sq_sqrt (by norm_num)⟩
/-- Pomožna trditev (kot v stopinjah): 70° = 90° − 20°, zato sin 70° = cos 20° in cos 70° = sin 20°.
pomozno -/
theorem kot70 : sin (70 * π / 180) = cos (20 * π / 180) ∧ cos (70 * π / 180) = sin (20 * π / 180) := by
  rw [show (70:ℝ) * π / 180 = π / 2 - 20 * π / 180 by ring, sin_pi_div_two_sub, cos_pi_div_two_sub]
  exact ⟨rfl, rfl⟩

/-! ## Razlaga -/
/-- Razlaga 1, 2, Povzetek in Ustno vprašanje 1 (definicije): v trikotniku ABC s pravim kotom pri C je za α = ∠CAB in β = ∠CBA (a = |BC|, b = |AC|, c
= |AB|): sin α = a/c, cos α = b/c, tan α = a/b, cot α = b/a, sin β = b/c, cos β = a/c, tan β = b/a in α + β = 90°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#definicije
besedilo: »$$\sin \alpha = \frac{\text{nasprotna kateta}}{\text{hipotenuza}} = \frac{a}{c}$$ $$\cos \alpha = \frac{\text{priležna kateta}}{\text{hipotenuza}} = \frac{b}{c}$$ $$\tan \alpha = \frac{\text{nasprotna kateta}}{\text{priležna kateta}} = \frac{a}{b}$$ Za kot $\beta$ velja $\sin \beta = \dfrac{b}{c}$, $\cos \beta = \dfrac{a}{c}$, $\tan \beta = \dfrac{b}{a}$. Tangens ponekod pišejo tudi $\operatorname{tg} \alpha$. Obratna vrednost tangensa je **kotangens**, $\cot \alpha = \dfrac{b}{a}$.« -/
theorem definicije {A B C : P} (h : ∠ B C A = π / 2) (hA : A ≠ C) (hB : B ≠ C) :
    sin (∠ C A B) = dist B C / dist A B ∧ cos (∠ C A B) = dist A C / dist A B ∧
    tan (∠ C A B) = dist B C / dist A C ∧ cot (∠ C A B) = dist A C / dist B C ∧
    sin (∠ C B A) = dist A C / dist A B ∧ cos (∠ C B A) = dist B C / dist A B ∧ tan (∠ C B A) = dist A C / dist B C ∧ ∠ C A B + ∠ C B A = π / 2 := by
  have h' : ∠ A C B = π / 2 := by rw [angle_comm]; exact h
  have s1 := sin_angle_of_angle_eq_pi_div_two h (Or.inl hB); have c1 := cos_angle_of_angle_eq_pi_div_two h; rw [dist_comm B A] at s1 c1
  have hBC : dist B C ≠ 0 := dist_ne_zero.mpr hB
  have hAB : dist A B ≠ 0 := by rw [dist_ne_zero]; intro hab; subst hab; rw [angle_self_of_ne (by assumption)] at h'; linarith [pi_pos]
  have sum := angle_add_angle_add_angle_eq_pi B hA; rw [h, angle_comm A B C] at sum
  refine ⟨s1, c1, tan_angle_of_angle_eq_pi_div_two h, ?_, sin_angle_of_angle_eq_pi_div_two h' (Or.inl hA),
    cos_angle_of_angle_eq_pi_div_two h', tan_angle_of_angle_eq_pi_div_two h', by linarith⟩
  rw [cot_eq_cos_div_sin, s1, c1]; field_simp
/-- Povzetek »Iz stranice in kota« in Ponovitev: a = c·sin α, b = c·cos α, a = b·tan α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#iz-stranice-in-kota
besedilo: »$$a = c \sin \alpha, \quad b = c \cos \alpha$$ $$a = b \tan \alpha$$« -/
theorem iz_stranice_in_kota {A B C : P} (h : ∠ B C A = π / 2) (hA : A ≠ C) :
    dist B C = dist A B * sin (∠ C A B) ∧ dist A C = dist A B * cos (∠ C A B) ∧ dist B C = dist A C * tan (∠ C A B) := by
  have s := sin_angle_mul_dist_of_angle_eq_pi_div_two h; have c := cos_angle_mul_dist_of_angle_eq_pi_div_two h
  have t := tan_angle_mul_dist_of_angle_eq_pi_div_two h (Or.inr hA); rw [dist_comm B A] at s c
  exact ⟨by rw [← s]; ring, by rw [← c]; ring, by rw [← t]; ring⟩
/-- Ustno vprašanje 1, Drugače: Bolj natančno in Preveri se 3: vrednost je odvisna le od kota: dva pravokotna trikotnika z enakim ostrim kotom imata
enako razmerje nasprotne katete in hipotenuze; pri podobnih trikotnikih (a' = ka, c' = kc, k > 0) je a'/c' = a/c.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#le-od-kota
besedilo: »Sledi $\dfrac{a'}{c'} = \dfrac{k a}{k c} = \dfrac{a}{c}$. Razmerje torej ni odvisno od velikosti trikotnika, ampak le od kota, in vsakemu ostremu kotu priredi natanko eno število.« -/
theorem le_od_kota {A B C A' B' C' : P} (h : ∠ B C A = π / 2) (h' : ∠ B' C' A' = π / 2) (hB : B ≠ C) (hB' : B' ≠ C') (hα : ∠ C A B = ∠ C' A' B') :
    dist B C / dist B A = dist B' C' / dist B' A' ∧ ∀ a c k : ℝ, 0 < k → (k * a) / (k * c) = a / c := by
  refine ⟨?_, fun a c k hk => mul_div_mul_left a c hk.ne'⟩
  rw [← sin_angle_of_angle_eq_pi_div_two h (Or.inl hB), ← sin_angle_of_angle_eq_pi_div_two h' (Or.inl hB'), hα]
/-- Zakaj se tega učimo in Razlaga 2 (senca): s = 1,75 m / tan 25° ≈ 3,75 m, kar je več od 1,75 m (senca je daljša).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#senca
besedilo: »$s = \dfrac{1{,}75\,\text{m}}{\tan 25^\circ} \approx 3{,}75\,\text{m}$« -/
theorem senca : |1.75 / tan (25 * π / 180) - 3.75| < 0.005 ∧ 1.75 < 1.75 / tan (25 * π / 180) := by
  obtain ⟨s1, s2⟩ := sin_meja 25 0.422618261655 0.422618261835 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 25 0.906307787015 0.906307787195 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [tan_eq_sin_div_cos, div_div_eq_mul_div]
  obtain ⟨l, u⟩ := div_med (1.75 * cos (25 * π / 180)) (sin (25 * π / 180)) 3.745 3.755 (by linarith) (by linarith) (by linarith)
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith⟩
/-- Pomožna trditev (ravnina ℂ): razdalja točk z razliko a + bi je √(a² + b²).
pomozno -/
theorem razd (z w : ℂ) (a b : ℝ) (h : z - w = a + b * Complex.I) : dist z w = √(a ^ 2 + b ^ 2) := by
  rw [dist_eq_norm, h, Complex.norm_def, Complex.normSq_apply]; simp; ring_nf
/-- Pomožna trditev (ravnina ℂ): kosinus kota ∠ABC iz koordinat vektorjev BA→ = a + bi in BC→ = c + di.
pomozno -/
theorem kos (A B C : ℂ) (a b c d : ℝ) (h1 : A - B = a + b * Complex.I) (h2 : C - B = c + d * Complex.I) :
    cos (∠ A B C) = (a * c + b * d) / (√(a ^ 2 + b ^ 2) * √(c ^ 2 + d ^ 2)) := by
  rw [EuclideanGeometry.angle, InnerProductGeometry.cos_angle, vsub_eq_sub, vsub_eq_sub,
    ← dist_eq_norm, ← dist_eq_norm, razd _ _ _ _ h1, razd _ _ _ _ h2, h1, h2]
  simp [Complex.inner]; ring
/-- Pomožna trditev (ravnina ℂ): če je skalarni produkt vektorjev BA→ = a + bi in BC→ = c + di enak 0, je ∠ABC = 90°.
pomozno -/
theorem pravi (A B C : ℂ) (a b c d : ℝ) (h1 : A - B = a + b * Complex.I) (h2 : C - B = c + d * Complex.I)
    (h : a * c + b * d = 0) : ∠ A B C = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, vsub_eq_sub, vsub_eq_sub, h1, h2]
  simp [Complex.inner]; linarith
/-- Naloga 2 (romb): če se diagonali sekata v M, ki razpolavlja BD (MD→ = −MB→), in sta stranici AB in AD enako dolgi, je ∠AMB = 90° (diagonali romba
sta pravokotni): |AB|² = |MA→ − MB→|² in |AD|² = |MA→ + MB→|² se razlikujeta za 4·⟨MA→, MB→⟩.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#romb-pravi-kot
besedilo: »Diagonali romba se razpolavljata in sta pravokotni« -/
theorem romb_pravi_kot {A B D M : P} (hM : D -ᵥ M = -(B -ᵥ M)) (h : dist A B = dist A D) :
    ∠ A M B = π / 2 := by
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  have e1 : dist A B = ‖(A -ᵥ M) - (B -ᵥ M)‖ := by rw [dist_eq_norm_vsub V, vsub_sub_vsub_cancel_right]
  have e2 : dist A D = ‖(A -ᵥ M) + (B -ᵥ M)‖ := by rw [dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right A D M, hM, sub_neg_eq_add]
  have := congrArg (· ^ 2) (e1.symm.trans (h.trans e2)); rw [norm_sub_sq_real, norm_add_sq_real] at this; linarith
/-- Pravokotni trikotnik ABC s pravim kotom pri C (kateti a = |BC|, b = |AC|, hipotenuza c = |AB|, α = ∠CAB, β = ∠CBA). -/
structure Prav (A B C : P) : Prop where
  kot : ∠ B C A = π / 2
  hA : A ≠ C
  hB : B ≠ C
/-- Osnovne zveze v pravokotnem trikotniku (za lažje sklicevanje na `definicije`). -/
structure Zv (A B C : P) : Prop where
  sA : sin (∠ C A B) = dist B C / dist A B
  cA : cos (∠ C A B) = dist A C / dist A B
  tA : tan (∠ C A B) = dist B C / dist A C
  oA : cot (∠ C A B) = dist A C / dist B C
  sB : sin (∠ C B A) = dist A C / dist A B
  cB : cos (∠ C B A) = dist B C / dist A B
  tB : tan (∠ C B A) = dist A C / dist B C
  ab : ∠ C A B + ∠ C B A = π / 2
  pit : dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2
  pa : 0 < dist B C
  pb : 0 < dist A C
  pc : 0 < dist A B
  ac : dist B C < dist A B
  bc : dist A C < dist A B
  a0 : 0 < ∠ C A B
  a1 : ∠ C A B < π / 2
/-- Pomožna trditev: zveze `Zv` veljajo v vsakem pravokotnem trikotniku.
pomozno -/
theorem zv {A B C : P} (h : Prav A B C) : Zv A B C := by
  obtain ⟨d1, d2, d3, d4, d5, d6, d7, d8⟩ := definicije h.kot h.hA h.hB; have pa := dist_pos.mpr h.hB; have pb := dist_pos.mpr h.hA
  have pit : dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 := by
    have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two B C A).2 h.kot; rw [dist_comm B A] at this; linarith
  have pc : 0 < dist A B := by
    refine lt_of_le_of_ne dist_nonneg fun h0 => ?_
    rw [← h0] at pit; nlinarith
  have n1 := angle_nonneg C A B; have n2 := angle_nonneg C B A
  refine ⟨d1, d2, d3, d4, d5, d6, d7, d8, pit, pa, pb, pc, by nlinarith, by nlinarith, lt_of_le_of_ne n1 fun h0 => ?_,
    lt_of_le_of_ne (by linarith) fun h0 => ?_⟩
  · rw [← h0, sin_zero] at d1; have := div_pos pa pc; linarith
  · rw [h0, cos_pi_div_two] at d2; have := div_pos pb pc; linarith
/-- Pomožna trditev (zgled za izpolnitev predpostavk): A = b, B = ai, C = 0 v ℂ je pravokotni trikotnik s katetama a, b.
pomozno -/
theorem prica (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : Prav (b : ℂ) (a * Complex.I) 0 ∧ dist (a * Complex.I) (0:ℂ) = a ∧
    dist (b : ℂ) 0 = b ∧ dist (b : ℂ) (a * Complex.I) = √(a ^ 2 + b ^ 2) := by
  refine ⟨⟨pravi _ _ _ 0 a b 0 (by push_cast; ring) (by push_cast; ring) (by ring), by exact_mod_cast hb.ne', by simp [ha.ne']⟩, ?_, ?_, ?_⟩
  · rw [razd _ _ 0 a (by push_cast; ring), show (0:ℝ) ^ 2 + a ^ 2 = a ^ 2 by ring, Real.sqrt_sq ha.le]
  · rw [razd _ _ b 0 (by push_cast; ring), show b ^ 2 + (0:ℝ) ^ 2 = b ^ 2 by ring, Real.sqrt_sq hb.le]
  · rw [razd _ _ b (-a) (by push_cast; ring)]; congr 1; ring
/-- Trikotnik s katetama 3 in 4.
pomozno -/
theorem p34 : Prav ((4:ℝ) : ℂ) ((3:ℝ) * Complex.I) 0 ∧ dist (((3:ℝ) : ℂ) * Complex.I) 0 = 3 ∧ dist ((4:ℝ) : ℂ) 0 = 4 ∧
    dist ((4:ℝ) : ℂ) ((3:ℝ) * Complex.I) = √(3 ^ 2 + 4 ^ 2) := prica 3 4 (by norm_num) (by norm_num)
/-- Trikotnik s katetama 5 in 12.
pomozno -/
theorem p512 : Prav ((12:ℝ) : ℂ) ((5:ℝ) * Complex.I) 0 ∧ dist (((5:ℝ) : ℂ) * Complex.I) 0 = 5 ∧ dist ((12:ℝ) : ℂ) 0 = 12 ∧
    dist ((12:ℝ) : ℂ) ((5:ℝ) * Complex.I) = √(5 ^ 2 + 12 ^ 2) := prica 5 12 (by norm_num) (by norm_num)
/-- Trikotnik s katetama 2 in 1.
pomozno -/
theorem p21 : Prav ((1:ℝ) : ℂ) ((2:ℝ) * Complex.I) 0 ∧ dist (((2:ℝ) : ℂ) * Complex.I) 0 = 2 ∧ dist ((1:ℝ) : ℂ) 0 = 1 ∧
    dist ((1:ℝ) : ℂ) ((2:ℝ) * Complex.I) = √(2 ^ 2 + 1 ^ 2) := prica 2 1 (by norm_num) (by norm_num)
/-- Trikotnik s katetama 1 in 1.
pomozno -/
theorem p11 : Prav ((1:ℝ) : ℂ) ((1:ℝ) * Complex.I) 0 ∧ dist (((1:ℝ) : ℂ) * Complex.I) 0 = 1 ∧ dist ((1:ℝ) : ℂ) 0 = 1 ∧
    dist ((1:ℝ) : ℂ) ((1:ℝ) * Complex.I) = √(1 ^ 2 + 1 ^ 2) := prica 1 1 (by norm_num) (by norm_num)
example := definicije (h := p34.1.kot) (hA := p34.1.hA) (hB := p34.1.hB)
example := iz_stranice_in_kota (h := p34.1.kot) (hA := p34.1.hA)
example := le_od_kota (h := p34.1.kot) (h' := p34.1.kot) (hB := p34.1.hB) (hB' := p34.1.hB) (hα := rfl)
/-- Pomožna trditev: ostri kot je določen s tangensom, zato je v trikotniku s katetama a, b kot α enak θ, če je tan θ = a/b.
pomozno -/
theorem kot_iz_tan {A B C : P} (h : Prav A B C) {θ : ℝ} (h0 : 0 < θ) (h1 : θ < π / 2) (ht : tan θ = dist B C / dist A C) : ∠ C A B = θ := by
  have z := zv h; have := pi_pos; exact injOn_tan ⟨by linarith [z.a0], z.a1⟩ ⟨by linarith, h1⟩ (z.tA.trans ht.symm)
/-- Pomožna trditev (zgled): pravokotni trikotnik s hipotenuzo c in ostrim kotom θ.
pomozno -/
theorem prica_kot (c θ : ℝ) (hc : 0 < c) (h0 : 0 < θ) (h1 : θ < π / 2) :
    ∃ A B C : ℂ, Prav A B C ∧ dist A B = c ∧ ∠ C A B = θ := by
  have hs : 0 < sin θ := sin_pos_of_pos_of_lt_pi h0 (by linarith); have hk : 0 < cos θ := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  obtain ⟨p, d1, d2, d3⟩ := prica (c * sin θ) (c * cos θ) (by positivity) (by positivity)
  refine ⟨_, _, _, p, ?_, kot_iz_tan p h0 h1 ?_⟩
  · rw [d3, show (c * sin θ) ^ 2 + (c * cos θ) ^ 2 = c ^ 2 * (sin θ ^ 2 + cos θ ^ 2) by ring, sin_sq_add_cos_sq, mul_one, Real.sqrt_sq hc.le]
  · rw [d1, d2, mul_div_mul_left _ _ hc.ne', tan_eq_sin_div_cos]
/-- Razlaga 1: pravi kot je γ = ∠BCA = 90°, ostra kota sta komplementarna, α + β = 90°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#oznake
besedilo: »Ostra kota sta komplementarna: $\alpha + \beta = 90^\circ$.« -/
theorem oznake {A B C : P} (h : Prav A B C) : ∠ C A B + ∠ C B A = π / 2 := (zv h).ab
example := oznake (h := p34.1)
/-- Razlaga 2 (definicija): sin α = nasprotna kateta/hipotenuza = a/c.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#sinus
besedilo: »$$\sin \alpha = \frac{\text{nasprotna kateta}}{\text{hipotenuza}} = \frac{a}{c}$$« -/
theorem sinus {A B C : P} (h : Prav A B C) : sin (∠ C A B) = dist B C / dist A B := (zv h).sA
example := sinus (h := p34.1)
/-- Razlaga 2 (definicija): cos α = priležna kateta/hipotenuza = b/c.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kosinus
besedilo: »$$\cos \alpha = \frac{\text{priležna kateta}}{\text{hipotenuza}} = \frac{b}{c}$$« -/
theorem kosinus {A B C : P} (h : Prav A B C) : cos (∠ C A B) = dist A C / dist A B := (zv h).cA
example := kosinus (h := p34.1)
/-- Razlaga 2 (definicija): tan α = nasprotna kateta/priležna kateta = a/b.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#tangens
besedilo: »$$\tan \alpha = \frac{\text{nasprotna kateta}}{\text{priležna kateta}} = \frac{a}{b}$$« -/
theorem tangens {A B C : P} (h : Prav A B C) : tan (∠ C A B) = dist B C / dist A C := (zv h).tA
example := tangens (h := p34.1)
/-- Razlaga 2: za kot β je sin β = b/c, cos β = a/c, tan β = b/a; kotangens je obratna vrednost tangensa, cot α = b/a.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kot-beta
besedilo: »Za kot $\beta$ velja $\sin \beta = \dfrac{b}{c}$, $\cos \beta = \dfrac{a}{c}$, $\tan \beta = \dfrac{b}{a}$. Tangens ponekod pišejo tudi $\operatorname{tg} \alpha$. Obratna vrednost tangensa je **kotangens**, $\cot \alpha = \dfrac{b}{a}$.« -/
theorem kot_beta {A B C : P} (h : Prav A B C) :
    sin (∠ C B A) = dist A C / dist A B ∧ cos (∠ C B A) = dist B C / dist A B ∧ tan (∠ C B A) = dist A C / dist B C ∧
    cot (∠ C A B) = (tan (∠ C A B))⁻¹ ∧ cot (∠ C A B) = dist A C / dist B C := by
  have z := zv h
  exact ⟨z.sB, z.cB, z.tB, by rw [z.oA, z.tA, inv_div], z.oA⟩
example := kot_beta (h := p34.1)
/-- Razlaga 3: kateta je krajša od hipotenuze, zato 0 < sin α < 1 in 0 < cos α < 1; tangens ostrega kota zavzame vsako pozitivno vrednost; pri 45° (in
le tam) sta kateti enaki, tan 45° = 1; ko gre kot proti 90°, gre tangens čez vse meje; ko se ostri kot veča, sinus in tangens rasteta, kosinus pada.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#med-0-in-1
besedilo: »Kateta je vedno krajša od hipotenuze, zato za ostri kot velja $0 < \sin \alpha < 1$ in $0 < \cos \alpha < 1$. Tangens je lahko poljubno pozitivno število: pri $45^\circ$ sta kateti enaki in je $\tan 45^\circ = 1$, pri kotih blizu $90^\circ$ je tangens zelo velik. Ko se kot veča, sinus in tangens rasteta, kosinus pa pada.« -/
theorem med_0_in_1 {A B C : P} (h : Prav A B C) :
    (dist B C < dist A B ∧ dist A C < dist A B) ∧ (0 < sin (∠ C A B) ∧ sin (∠ C A B) < 1) ∧
    (0 < cos (∠ C A B) ∧ cos (∠ C A B) < 1) ∧ (∀ t : ℝ, 0 < t → ∃ α ∈ Ioo 0 (π / 2), tan α = t) ∧
    (∠ C A B = π / 4 ↔ dist B C = dist A C) ∧ tan (π / 4) = 1 ∧ Filter.Tendsto tan (nhdsWithin (π / 2) (Iio (π / 2))) Filter.atTop ∧
    StrictMonoOn sin (Ioo 0 (π / 2)) ∧ StrictMonoOn tan (Ioo 0 (π / 2)) ∧ StrictAntiOn cos (Ioo 0 (π / 2)) := by
  have z := zv h; have hp := pi_pos
  refine ⟨⟨z.ac, z.bc⟩, ?_, ?_, fun t ht => ⟨arctan t, ⟨arctan_pos.mpr ht, arctan_lt_pi_div_two t⟩, tan_arctan t⟩,
    ⟨fun e => ?_, fun e => kot_iz_tan h (by linarith) (by linarith) ?_⟩, tan_pi_div_four, tendsto_tan_pi_div_two,
    strictMonoOn_sin.mono fun x hx => ⟨by linarith [hx.1], hx.2.le⟩,
    strictMonoOn_tan.mono fun x hx => ⟨by linarith [hx.1], hx.2⟩, strictAntiOn_cos.mono fun x hx => ⟨hx.1.le, by linarith [hx.2]⟩⟩
  · rw [z.sA]; exact ⟨div_pos z.pa z.pc, (div_lt_one z.pc).mpr z.ac⟩
  · rw [z.cA]; exact ⟨div_pos z.pb z.pc, (div_lt_one z.pc).mpr z.bc⟩
  · have := z.tA
    rw [e, tan_pi_div_four, eq_comm, div_eq_one_iff_eq z.pb.ne'] at this; exact this
  · rw [tan_pi_div_four, e, div_self z.pb.ne']
example := ((med_0_in_1 (h := p34.1)).2.2.2.1) 1 one_pos
/-- Razlaga 2, Preizkus: v trikotniku C = 0, A = 4, B = 3i (v ℂ) s pravim kotom pri C je a = |BC| = 3, b = |AC| = 4, c = |AB| = 5 (3² + 4² = 5²), zato
je po `definicije` cos α = cos ∠CAB = b/c = 4/5. Drugače: Na sliki: pri c = 1 je sin α = a/1 = a in cos α = b/1 = b.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#preizkus2
besedilo: »trikotnik ima $a = 3$, $b = 4$, $c = 5$. Koliko je $\cos \alpha$? ($\dfrac{4}{5}$.)« -/
theorem preizkus2 :
    ∠ (3 * Complex.I) (0:ℂ) 4 = π / 2 ∧ dist (3 * Complex.I) (0:ℂ) = 3 ∧ dist (4:ℂ) 0 = 4 ∧
    dist (4:ℂ) (3 * Complex.I) = 5 ∧ (3:ℝ) ^ 2 + 4 ^ 2 = 5 ^ 2 ∧ cos (∠ (0:ℂ) 4 (3 * Complex.I)) = 4 / 5 ∧ ∀ a b : ℝ, a / 1 = a ∧ b / 1 = b := by
  have h : ∠ (3 * Complex.I) (0:ℂ) 4 = π / 2 :=
    pravi _ _ _ 0 3 4 0 (by push_cast; ring) (by push_cast; ring) (by norm_num)
  have dA : dist (4:ℂ) 0 = 4 := by rw [razd _ _ 4 0 (by push_cast; ring)]; norm_num [show (16:ℝ) = 4 ^ 2 by norm_num]
  have dAB : dist (4:ℂ) (3 * Complex.I) = 5 := by rw [razd _ _ 4 (-3) (by push_cast; ring)]; norm_num [show (25:ℝ) = 5 ^ 2 by norm_num]
  have c := (definicije h (by norm_num) (by simp)).2.1
  refine ⟨h, by rw [razd _ _ 0 3 (by push_cast; ring)]; norm_num [show (9:ℝ) = 3 ^ 2 by norm_num], dA, dAB,
    by norm_num, by rw [c, dA, dAB], fun a b => ⟨div_one a, div_one b⟩⟩
/-- Razlaga 3 in Povzetek: za ostri kot je 0 < sin α < 1, 0 < cos α < 1 in tan α > 0; tan 45° = 1; tangens je lahko poljubno velik (za vsak M obstaja
ostri kot s tan α > M).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ostri-kot
besedilo: »Za ostri kot je $0 < \sin \alpha < 1$, $0 < \cos \alpha < 1$ in $\tan \alpha > 0$.« -/
theorem ostri_kot :
    (∀ α : ℝ, 0 < α → α < π / 2 → (0 < sin α ∧ sin α < 1) ∧ (0 < cos α ∧ cos α < 1) ∧ 0 < tan α) ∧
    tan (π / 4) = 1 ∧ ∀ M : ℝ, ∃ α : ℝ, 0 < α ∧ α < π / 2 ∧ M < tan α := by
  have hp := pi_pos
  refine ⟨fun α h0 h1 => ⟨⟨sin_pos_of_pos_of_lt_pi h0 (by linarith), ?_⟩,
    ⟨cos_pos_of_mem_Ioo ⟨by linarith, h1⟩, ?_⟩, tan_pos_of_pos_of_lt_pi_div_two h0 h1⟩, tan_pi_div_four,
    fun M => ⟨arctan (|M| + 1), arctan_pos.mpr (by positivity), arctan_lt_pi_div_two _, ?_⟩⟩
  · rw [← sin_pi_div_two]
    exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) le_rfl h1
  · rw [← cos_zero]
    exact cos_lt_cos_of_nonneg_of_le_pi le_rfl (by linarith) h0
  · rw [tan_arctan]; linarith [le_abs_self M]
/-- Razlaga 3, Premisli 1: sin α = 1,2 ni mogoč (sin ≤ 1); tan α = 1,2 pa da α = arctan 1,2 ≈ 50,19° > 45°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#premisli1
besedilo: »Sinus ne, ker bi bila kateta daljša od hipotenuze. Tangens pa lahko: nasprotna kateta je lahko daljša od priležne. To se zgodi pri kotih nad $45^\circ$, za $\tan \alpha = 1{,}2$ je $\alpha \approx 50{,}19^\circ$.« -/
theorem premisli1 :
    (∀ α : ℝ, sin α ≠ 1.2) ∧ tan (arctan 1.2) = 1.2 ∧ π / 4 < arctan 1.2 ∧ |arctan 1.2 * 180 / π - 50.19| < 0.005 := by
  refine ⟨fun α h => by linarith [sin_le_one α], tan_arctan _, ?_, ?_⟩
  · rw [← arctan_one]; exact arctan_strictMono (by norm_num)
  · obtain ⟨s1, s2⟩ := sin_meja 50.185 0.768115842152 0.768116003337 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    obtain ⟨c1, c2⟩ := cos_meja 50.185 0.640310805924 0.640310967109 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    obtain ⟨s3, s4⟩ := sin_meja 50.195 0.768227585624 0.768227747130 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    obtain ⟨c3, c4⟩ := cos_meja 50.195 0.640176734639 0.640176896146 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    obtain ⟨l, u⟩ := arctan_stopinj 1.2 50.185 50.195 (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
    rw [abs_lt]; constructor <;> linarith
example := (ostri_kot.1) (π / 4) (by positivity) (by linarith [pi_pos])
/-- Razlaga 4 (Pitagorov izrek): a² + b² = c².
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#pitagora
besedilo: »Pitagorovega izreka $a^2 + b^2 = c^2$« -/
theorem pitagora {A B C : P} (h : Prav A B C) : dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 := (zv h).pit
example := pitagora (h := p34.1)
/-- Razlaga 4 (izpeljava): Pitagorov izrek, deljen s c², da (a/c)² + (b/c)² = 1, to je sin²α + cos²α = 1; količnik a/c in b/c je a/b, to je sin α/cos
α = tan α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#izpeljava-zvez
besedilo: »Prvo zvezo dobimo tako, da Pitagorov izrek delimo s $c^2$: $\left(\dfrac{a}{c}\right)^2 + \left(\dfrac{b}{c}\right)^2 = 1$. Drugo dobimo, ko $\dfrac{a}{c}$ delimo z $\dfrac{b}{c}$.« -/
theorem izpeljava_zvez {A B C : P} (h : Prav A B C) :
    (dist B C / dist A B) ^ 2 + (dist A C / dist A B) ^ 2 = 1 ∧
    (dist B C / dist A B) ^ 2 + (dist A C / dist A B) ^ 2 = sin (∠ C A B) ^ 2 + cos (∠ C A B) ^ 2 ∧
    (dist B C / dist A B) / (dist A C / dist A B) = dist B C / dist A C ∧ sin (∠ C A B) / cos (∠ C A B) = tan (∠ C A B) := by
  have z := zv h
  refine ⟨?_, by rw [z.sA, z.cA], div_div_div_cancel_right₀ z.pc.ne' _ _, (tan_eq_sin_div_cos _).symm⟩
  rw [div_pow, div_pow, ← add_div, z.pit, div_self (pow_pos z.pc 2).ne']
example := izpeljava_zvez (h := p34.1)
/-- Razlaga 4, Preizkus: noben kot nima hkrati sin α = 0,5 in cos α = 0,5, ker je 0,5² + 0,5² = 0,25 + 0,25 = 0,5 ≠ 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#preizkus4
besedilo: »(Ne, ker je $0{,}25 + 0{,}25 = 0{,}5$ in ne $1$.)« -/
theorem preizkus4 : (¬ ∃ α : ℝ, sin α = 0.5 ∧ cos α = 0.5) ∧ (0.5:ℝ) ^ 2 + 0.5 ^ 2 = 0.25 + 0.25 ∧ (0.25:ℝ) + 0.25 = 0.5 ∧ (0.5:ℝ) ≠ 1 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rintro ⟨α, h1, h2⟩
  have := sin_sq_add_cos_sq α; rw [h1, h2] at this; norm_num at this
/-- Razlaga 4, Povzetek, Ponovitev in Ustno vprašanje 3: sin²α + cos²α = 1 in tan α = sin α/cos α; izpeljava iz trikotnika: iz a² + b² = c² (c ≠ 0) je
(a/c)² + (b/c)² = 1 in (a/c)/(b/c) = a/b; preizkus: 0,5² + 0,5² = 0,5 ≠ 1, zato sin α in cos α nista hkrati 0,5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#zveze
besedilo: »$$\sin^2 \alpha + \cos^2 \alpha = 1, \qquad \tan \alpha = \frac{\sin \alpha}{\cos \alpha}$$« -/
theorem zveze :
    (∀ α : ℝ, sin α ^ 2 + cos α ^ 2 = 1 ∧ tan α = sin α / cos α) ∧ (∀ a b c : ℝ, c ≠ 0 → a ^ 2 + b ^ 2 = c ^ 2 → (a / c) ^ 2 + (b / c) ^ 2 = 1) ∧
    (∀ a b c : ℝ, c ≠ 0 → (a / c) / (b / c) = a / b) ∧ (0.5:ℝ) ^ 2 + 0.5 ^ 2 = 0.5 ∧ (0.5:ℝ) ≠ 1 := by
  refine ⟨fun α => ⟨sin_sq_add_cos_sq α, tan_eq_sin_div_cos α⟩, fun a b c hc h => ?_, fun a b c hc => ?_, by norm_num, by norm_num⟩
  · rw [div_pow, div_pow, ← add_div, h, div_self (pow_ne_zero 2 hc)]
  · rw [div_div_div_cancel_right₀ hc]
example := (zveze.2.1) 3 4 5 (by norm_num) (by norm_num)
/-- Razlaga 5: a = |BC| je nasprotna kateta kota α in priležna kateta kota β = 90° − α, zato je a/c hkrati sin α in cos β (in b/c hkrati cos α in sin
β).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#komplementarna-kota
besedilo: »Nasprotna kateta kota $\alpha$ je priležna kateta kota $\beta = 90^\circ - \alpha$.« -/
theorem komplementarna_kota {A B C : P} (h : Prav A B C) :
    ∠ C B A = π / 2 - ∠ C A B ∧ (sin (∠ C A B) = dist B C / dist A B ∧ cos (∠ C B A) = dist B C / dist A B) ∧
    (cos (∠ C A B) = dist A C / dist A B ∧ sin (∠ C B A) = dist A C / dist A B) := by
  have z := zv h; exact ⟨by linarith [z.ab], ⟨z.sA, z.cB⟩, z.cA, z.sB⟩
example := komplementarna_kota (h := p34.1)
/-- Razlaga 5: sin 30° = cos 60°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#sin30-cos60
besedilo: »Na primer $\sin 30^\circ = \cos 60^\circ$.« -/
theorem sin30_cos60 : sin (30 * π / 180) = cos (60 * π / 180) := by
  rw [show (30:ℝ) * π / 180 = π / 6 by ring, show (60:ℝ) * π / 180 = π / 3 by ring, sin_pi_div_six, cos_pi_div_three]
/-- Razlaga 5, Povzetek in Premisli 2: sin α = cos(90° − α), cos α = sin(90° − α); sin 30° = cos 60°; sin 20° = cos 70° (20° + 70° = 90°).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#komplementarna
besedilo: »$$\sin \alpha = \cos (90^\circ - \alpha), \qquad \cos \alpha = \sin (90^\circ - \alpha)$$« -/
theorem komplementarna :
    (∀ α : ℝ, sin α = cos (π / 2 - α) ∧ cos α = sin (π / 2 - α)) ∧ sin (π / 6) = cos (π / 3) ∧
    sin (20 * π / 180) = cos (70 * π / 180) ∧ (20:ℝ) + 70 = 90 := by
  refine ⟨fun α => ⟨(cos_pi_div_two_sub α).symm, (sin_pi_div_two_sub α).symm⟩, ?_, kot70.2.symm, by norm_num⟩
  rw [sin_pi_div_six, cos_pi_div_three]
/-- Razlaga 5, Premisli 2: sin 20° = cos 70°: v pravokotnem trikotniku z α = 20° je β = 70° (20° + 70° = 90°), kateta nasproti α je priležna β,
hipotenuza je ista.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#premisli2
besedilo: »Enaka sta. Kota $20^\circ$ in $70^\circ$ sta ostra kota istega pravokotnega trikotnika, saj je $20^\circ + 70^\circ = 90^\circ$. Kateta nasproti kota $20^\circ$ je priležna kotu $70^\circ$, hipotenuza pa je ista.« -/
theorem premisli2 {A B C : P} (h : Prav A B C) (h1 : ∠ C A B = 20 * π / 180) :
    ∠ C B A = 70 * π / 180 ∧ (20:ℝ) + 70 = 90 ∧ sin (20 * π / 180) = dist B C / dist A B ∧
    cos (70 * π / 180) = dist B C / dist A B ∧ sin (20 * π / 180) = cos (70 * π / 180) := by
  have z := zv h
  have hb : ∠ C B A = 70 * π / 180 := by have := z.ab; rw [h1] at this; linarith
  exact ⟨hb, by norm_num, by rw [← h1, z.sA], by rw [← hb, z.cB], by rw [← h1, ← hb, z.sA, z.cB]⟩
example : ∃ A B C : ℂ, Prav A B C ∧ ∠ C A B = 20 * π / 180 ∧ sin (20 * π / 180) = cos (70 * π / 180) := by
  obtain ⟨A, B, C, h, -, h1⟩ := prica_kot 1 (20 * π / 180) one_pos (by positivity) (by linarith [pi_pos])
  exact ⟨A, B, C, h, h1, (premisli2 (h := h) (h1 := h1)).2.2.2.2⟩
/-- Razlaga 6 (tabela), Povzetek, Ponovitev, Ustno vprašanje 2 in Preveri se 1: sin 30° = 1/2, cos 30° = √3/2, tan 30° = √3/3; sin 45° = cos 45° =
√2/2, tan 45° = 1; sin 60° = √3/2, cos 60° = 1/2, tan 60° = √3; preizkus tan 30°·tan 60° = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#posebne-vrednosti
besedilo: »| $\sin \alpha$ | $\frac{1}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{\sqrt{3}}{2}$ | | $\cos \alpha$ | $\frac{\sqrt{3}}{2}$ | $\frac{\sqrt{2}}{2}$ | $\frac{1}{2}$ | | $\tan \alpha$ | $\frac{\sqrt{3}}{3}$ | $1$ | $\sqrt{3}$ |« -/
theorem posebne_vrednosti :
    sin (π / 6) = 1 / 2 ∧ cos (π / 6) = √3 / 2 ∧ tan (π / 6) = √3 / 3 ∧ sin (π / 4) = √2 / 2 ∧
    cos (π / 4) = √2 / 2 ∧ tan (π / 4) = 1 ∧ sin (π / 3) = √3 / 2 ∧ cos (π / 3) = 1 / 2 ∧ tan (π / 3) = √3 ∧
    tan (π / 6) * tan (π / 3) = 1 ∧ (30:ℝ) * π / 180 = π / 6 ∧ (45:ℝ) * π / 180 = π / 4 ∧ (60:ℝ) * π / 180 = π / 3 := by
  have h3 := koren3.2.2; have h3p : (0:ℝ) < √3 := Real.sqrt_pos.mpr (by norm_num)
  have t6 : tan (π / 6) = √3 / 3 := by rw [tan_pi_div_six]; field_simp; nlinarith [h3]
  refine ⟨sin_pi_div_six, cos_pi_div_six, t6, sin_pi_div_four, cos_pi_div_four, tan_pi_div_four,
    sin_pi_div_three, cos_pi_div_three, tan_pi_div_three, ?_, by ring, by ring, by ring⟩
  rw [t6, tan_pi_div_three]; nlinarith [h3]
/-- Razlaga 6, Preizkus: tan 30°·tan 60° = √3/3·√3 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#preizkus6
besedilo: »($\dfrac{\sqrt{3}}{3} \cdot \sqrt{3} = 1$.)« -/
theorem preizkus6 : tan (30 * π / 180) * tan (60 * π / 180) = √3 / 3 * √3 ∧ √3 / 3 * √3 = 1 := by
  rw [show (30:ℝ) * π / 180 = π / 6 by ring, show (60:ℝ) * π / 180 = π / 3 by ring, posebne_vrednosti.2.2.1, tan_pi_div_three]
  exact ⟨rfl, by linarith [koren3.2.2, pow_two √3]⟩
/-- Razlaga 7: za ostri kot je sin α = 0,5 natanko pri α = 30°; 1° = 60', zato se 22,62° od 22°37' = (22 + 37/60)° razlikuje za manj kot pol minute.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#racunalo-kot
besedilo: »Na primer iz $\sin \alpha = 0{,}5$ dobimo $\alpha = 30^\circ$. Kote zapisujemo v stopinjah in minutah: $1^\circ = 60'$, zato je $22{,}62^\circ \approx 22^\circ 37'$.« -/
theorem racunalo_kot :
    (∀ α ∈ Ioo 0 (π / 2), sin α = 0.5 ↔ α = 30 * π / 180) ∧ |(22.62:ℝ) - (22 + 37 / 60)| < 0.5 / 60 := by
  have hp := pi_pos
  have e : sin (30 * π / 180) = 0.5 := by rw [show (30:ℝ) * π / 180 = π / 6 by ring, sin_pi_div_six]; norm_num
  refine ⟨fun α hα => ⟨fun h => ?_, fun h => by rw [h, e]⟩, by rw [abs_lt]; constructor <;> norm_num⟩
  exact injOn_sin ⟨by linarith [hα.1], hα.2.le⟩ ⟨by linarith, by linarith⟩ (h.trans e.symm)
example := (racunalo_kot.1) (π / 4) ⟨by positivity, by linarith [pi_pos]⟩
/-- Razlaga 8: pravokotni trikotnik je določen z dvema stranicama ali z eno stranico in ostrim kotom: če se trikotnika ujemata v teh podatkih, se
ujemata v vseh stranicah in ostrih kotih.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#dolocen
besedilo: »Poleg pravega kota je trikotnik določen, če poznamo dve stranici ali eno stranico in en ostri kot.« -/
theorem dolocen {A B C A' B' C' : P} (h : Prav A B C) (h' : Prav A' B' C')
    (hd : dist B C = dist B' C' ∧ dist A C = dist A' C' ∨ dist B C = dist B' C' ∧ dist A B = dist A' B' ∨
      dist A C = dist A' C' ∧ dist A B = dist A' B' ∨ ∠ C A B = ∠ C' A' B' ∧
        (dist B C = dist B' C' ∨ dist A C = dist A' C' ∨ dist A B = dist A' B')) :
    dist B C = dist B' C' ∧ dist A C = dist A' C' ∧ dist A B = dist A' B' ∧ ∠ C A B = ∠ C' A' B' ∧ ∠ C B A = ∠ C' B' A' := by
  have z := zv h; have w := zv h'
  have sq : ∀ {x y : ℝ}, 0 < x → 0 < y → x ^ 2 = y ^ 2 → x = y := fun hx hy e =>
    (pow_left_inj₀ hx.le hy.le two_ne_zero).mp e
  have fin : dist B C = dist B' C' → dist A C = dist A' C' → dist B C = dist B' C' ∧ dist A C = dist A' C' ∧
      dist A B = dist A' B' ∧ ∠ C A B = ∠ C' A' B' ∧ ∠ C B A = ∠ C' B' A' := fun e1 e2 => by
    have k : ∠ C A B = ∠ C' A' B' := kot_iz_tan h w.a0 w.a1 (by rw [w.tA, e1, e2])
    exact ⟨e1, e2, sq z.pc w.pc (by rw [← z.pit, ← w.pit, e1, e2]), k, by linarith [z.ab, w.ab]⟩
  rcases hd with ⟨e1, e2⟩ | ⟨e1, e2⟩ | ⟨e1, e2⟩ | ⟨k, e⟩
  · exact fin e1 e2
  · exact fin e1 (sq z.pb w.pb (by have := z.pit; rw [e1, e2, ← w.pit] at this; linarith))
  · exact fin (sq z.pa w.pa (by have := z.pit; rw [e1, e2, ← w.pit] at this; linarith)) e1
  · have s := z.sA.symm.trans ((congrArg sin k).trans w.sA)
    have c := z.cA.symm.trans ((congrArg cos k).trans w.cA); rw [div_eq_div_iff z.pc.ne' w.pc.ne'] at s c
    have hc : dist A B = dist A' B' := by
      rcases e with e | e | e
      · rw [e] at s; exact (mul_left_cancel₀ w.pa.ne' s).symm
      · rw [e] at c; exact (mul_left_cancel₀ w.pb.ne' c).symm
      · exact e
    rw [hc] at s c; exact fin (mul_right_cancel₀ w.pc.ne' s) (mul_right_cancel₀ w.pc.ne' c)
example := have p := p34.1
  dolocen (h := p) (h' := p) (hd := Or.inl ⟨rfl, rfl⟩)
/-- Razlaga 8: drugi ostri kot je β = 90° − α, tretjo stranico da Pitagorov izrek: c = √(a² + b²), a = √(c² − b²), b = √(c² − a²).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#tretja-stranica
besedilo: »drugi ostri kot dobiš iz $\beta = 90^\circ - \alpha$, tretjo stranico tudi s Pitagorovim izrekom.« -/
theorem tretja_stranica {A B C : P} (h : Prav A B C) :
    ∠ C B A = π / 2 - ∠ C A B ∧ dist A B = √(dist B C ^ 2 + dist A C ^ 2) ∧
    dist B C = √(dist A B ^ 2 - dist A C ^ 2) ∧ dist A C = √(dist A B ^ 2 - dist B C ^ 2) := by
  have z := zv h
  refine ⟨by linarith [z.ab], ?_, ?_, ?_⟩
  · rw [z.pit, Real.sqrt_sq z.pc.le]
  · rw [← z.pit, add_sub_cancel_right, Real.sqrt_sq z.pa.le]
  · rw [← z.pit, add_sub_cancel_left, Real.sqrt_sq z.pb.le]
example := tretja_stranica (h := p34.1)
/-- Razlaga 7, Pogoste napake: iz sin α = 0,5 dobimo α = sin⁻¹ 0,5 = 30° (π/6), medtem ko je 1/sin 30° = 2; 22,62° ≈ 22°37' (0,62·60' = 37,2'), 40,5°
= 40°30' (0,5·60' = 30').
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#racunalo
besedilo: »Iz $\sin \alpha = 0{,}5$ dobiš $\alpha = 30^\circ$, medtem ko je $\dfrac{1}{\sin 30^\circ} = 2$.« -/
theorem racunalo :
    arcsin 0.5 = π / 6 ∧ 1 / sin (π / 6) = 2 ∧ (0.62:ℝ) * 60 = 37.2 ∧ |(37.2:ℝ) - 37| < 0.5 ∧ (0.5:ℝ) * 60 = 30 := by
  refine ⟨?_, by rw [sin_pi_div_six]; norm_num, by norm_num, by rw [abs_lt]; constructor <;> norm_num, by norm_num⟩
  rw [show (0.5 : ℝ) = 1 / 2 by norm_num, ← sin_pi_div_six, arcsin_sin (by linarith [pi_pos]) (by linarith [pi_pos])]

/-! ## Rešeni primeri -/
/-- Primer 1, koraka 1 in 2: c = √(5² + 12²) = √169 = 13; sin α = 5/13 ≈ 0,3846, cos α = 12/13 ≈ 0,9231, tan α = 5/12 ≈ 0,4167.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-vrednosti
besedilo: »Hipotenuza: $c = \sqrt{5^2 + 12^2}\,\text{cm} = \sqrt{169}\,\text{cm} = 13\,\text{cm}$. 2. $\sin \alpha = \dfrac{5}{13} \approx 0{,}3846$, $\;\cos \alpha = \dfrac{12}{13} \approx 0{,}9231$, $\;\tan \alpha = \dfrac{5}{12} \approx 0{,}4167$.« -/
theorem primer1_vrednosti :
    √((5:ℝ) ^ 2 + 12 ^ 2) = √169 ∧ √(169:ℝ) = 13 ∧ |(5:ℝ) / 13 - 0.3846| < 0.00005 ∧
    |(12:ℝ) / 13 - 0.9231| < 0.00005 ∧ |(5:ℝ) / 12 - 0.4167| < 0.00005 := by
  refine ⟨by norm_num, ?_, ?_, ?_, ?_⟩
  · rw [show (169:ℝ) = 13 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  all_goals rw [abs_lt]; constructor <;> norm_num
/-- Primer 1, korak 1: pri katetah 5 in 12 je c = √(5² + 12²) = √169 = 13.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-c
besedilo: »Hipotenuza: $c = \sqrt{5^2 + 12^2}\,\text{cm} = \sqrt{169}\,\text{cm} = 13\,\text{cm}$.« -/
theorem primer1_c {A B C : P} (h : Prav A B C) (h1 : dist B C = 5) (h2 : dist A C = 12) :
    dist A B = √(5 ^ 2 + 12 ^ 2) ∧ √((5:ℝ) ^ 2 + 12 ^ 2) = √169 ∧ √(169:ℝ) = 13 ∧ dist A B = 13 := by
  have e := (tretja_stranica h).2.1; rw [h1, h2] at e
  exact ⟨e, primer1_vrednosti.1, primer1_vrednosti.2.1, e.trans (primer1_vrednosti.1.trans primer1_vrednosti.2.1)⟩
example := primer1_c (h := p512.1) (h1 := p512.2.1) (h2 := p512.2.2.1)
/-- Primer 1, korak 2: sin α = 5/13 ≈ 0,3846, cos α = 12/13 ≈ 0,9231, tan α = 5/12 ≈ 0,4167.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-funkcije
besedilo: »$\sin \alpha = \dfrac{5}{13} \approx 0{,}3846$, $\;\cos \alpha = \dfrac{12}{13} \approx 0{,}9231$, $\;\tan \alpha = \dfrac{5}{12} \approx 0{,}4167$.« -/
theorem primer1_funkcije {A B C : P} (h : Prav A B C) (h1 : dist B C = 5) (h2 : dist A C = 12) :
    (sin (∠ C A B) = 5 / 13 ∧ |(5:ℝ) / 13 - 0.3846| < 0.00005) ∧ (cos (∠ C A B) = 12 / 13 ∧ |(12:ℝ) / 13 - 0.9231| < 0.00005) ∧
    (tan (∠ C A B) = 5 / 12 ∧ |(5:ℝ) / 12 - 0.4167| < 0.00005) := by
  have z := zv h; have c := (primer1_c h h1 h2).2.2.2; obtain ⟨-, -, a1, a2, a3⟩ := primer1_vrednosti
  exact ⟨⟨by rw [z.sA, h1, c], a1⟩, ⟨by rw [z.cA, h2, c], a2⟩, by rw [z.tA, h1, h2], a3⟩
example := primer1_funkcije (h := p512.1) (h1 := p512.2.1) (h2 := p512.2.2.1)
/-- Primer 1, koraki 3–5 (in Razlaga 7): α = tan⁻¹(5/12) ≈ 22,62° in res sin α = 5/13, cos α = 12/13; preizkus 25/169 + 144/169 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-kot
besedilo: »Odgovor: hipotenuza meri $13\,\text{cm}$, $\sin \alpha = \dfrac{5}{13}$, $\cos \alpha = \dfrac{12}{13}$, $\tan \alpha = \dfrac{5}{12}$ in $\alpha \approx 22{,}62^\circ$ (približno $22^\circ 37'$).« -/
theorem primer1_kot :
    |arctan (5 / 12) * 180 / π - 22.62| < 0.005 ∧ sin (arctan (5 / 12)) = 5 / 13 ∧
    cos (arctan (5 / 12)) = 12 / 13 ∧ (25:ℝ) / 169 + 144 / 169 = 1 := by
  have r : √(1 + (5 / 12 : ℝ) ^ 2) = 13 / 12 := by rw [show (1 + (5 / 12 : ℝ) ^ 2) = (13 / 12) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨?_, by rw [sin_arctan, r]; norm_num, by rw [cos_arctan, r]; norm_num, by norm_num⟩
  obtain ⟨s1, s2⟩ := sin_meja 22.615 0.384537005318 0.384537005400 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 22.615 0.923109577180 0.923109577262 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨s3, s4⟩ := sin_meja 22.625 0.384698112475 0.384698112557 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c3, c4⟩ := cos_meja 22.625 0.923042448752 0.923042448834 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l, u⟩ := arctan_stopinj (5 / 12) 22.615 22.625 (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
  rw [abs_lt]; constructor <;> linarith
/-- Primer 1, korak 3: α = tan⁻¹(5/12) ≈ 22,62°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-alfa
besedilo: »Kot izračunamo iz tangensa, ker vsebuje dani količini: $\alpha = \tan^{-1} \dfrac{5}{12} \approx 22{,}62^\circ$.« -/
theorem primer1_alfa {A B C : P} (h : Prav A B C) (h1 : dist B C = 5) (h2 : dist A C = 12) :
    ∠ C A B = arctan (5 / 12) ∧ |∠ C A B * 180 / π - 22.62| < 0.005 := by
  have e : ∠ C A B = arctan (5 / 12) :=
    kot_iz_tan h (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _) (by rw [tan_arctan, h1, h2])
  exact ⟨e, by rw [e]; exact primer1_kot.1⟩
example := primer1_alfa (h := p512.1) (h1 := p512.2.1) (h2 := p512.2.2.1)
/-- Primer 1, korak 4: sin²α + cos²α = 25/169 + 144/169 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer1-preverjanje
besedilo: »$\sin^2 \alpha + \cos^2 \alpha = \dfrac{25}{169} + \dfrac{144}{169} = 1$« -/
theorem primer1_preverjanje {A B C : P} (h : Prav A B C) (h1 : dist B C = 5) (h2 : dist A C = 12) :
    sin (∠ C A B) ^ 2 + cos (∠ C A B) ^ 2 = 25 / 169 + 144 / 169 ∧ (25:ℝ) / 169 + 144 / 169 = 1 := by
  rw [(primer1_funkcije h h1 h2).1.1, (primer1_funkcije h h1 h2).2.1.1]; norm_num
example := primer1_preverjanje (h := p512.1) (h1 := p512.2.1) (h2 := p512.2.2.1)
/-- Ploščina trikotnika ABC: ½·|AB|·|AC|·sin ∠CAB (polovica zmnožka stranice AC in višine c·sin α nanjo). -/
noncomputable def ploscina (A B C : P) : ℝ := dist A C * (dist A B * sin (∠ C A B)) / 2
/-- Primer 2 (obrazec): a = c·sin α, b = c·cos α, β = 90° − α, S = ab/2.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-obrazec
besedilo: »$a = c \cdot \sin \alpha$, $\;b = c \cdot \cos \alpha$, $\;\beta = 90^\circ - \alpha$, $\;S = \dfrac{a \cdot b}{2}$« -/
theorem primer2_obrazec {A B C : P} (h : Prav A B C) :
    dist B C = dist A B * sin (∠ C A B) ∧ dist A C = dist A B * cos (∠ C A B) ∧ ∠ C B A = π / 2 - ∠ C A B ∧
    ploscina A B C = dist B C * dist A C / 2 := by
  have e := iz_stranice_in_kota h.kot h.hA
  exact ⟨e.1, e.2.1, by linarith [(zv h).ab], by rw [ploscina, ← e.1]; ring⟩
example := primer2_obrazec (h := p34.1)
/-- Primer 2: a = 8·sin 35° ≈ 8·0,5736 ≈ 4,59 cm (nezaokroženo 4,5886), b = 8·cos 35° ≈ 8·0,8192 ≈ 6,55 cm (6,5532), β = 90° − 35° = 55°, S = ab/2 ≈
15,04 cm² (tudi 4,5886·6,5532/2 ≈ 15,04); preizkus a² + b² = 64 = 8² (4,5886² ≈ 21,06, 6,5532² ≈ 42,94, 21,06 + 42,94 = 64); Pogoste napake: 8/sin 35°
≈ 13,95 > 8 (napačna formula).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2
besedilo: »Odgovor: kateti merita približno $4{,}59\,\text{cm}$ in $6{,}55\,\text{cm}$, drugi ostri kot je $55^\circ$, ploščina pa je približno $15{,}04\,\text{cm}^2$.« -/
theorem primer2 :
    |sin (35 * π / 180) - 0.5736| < 0.00005 ∧ |8 * sin (35 * π / 180) - 4.5886| < 0.00005 ∧
    |8 * sin (35 * π / 180) - 4.59| < 0.005 ∧ |cos (35 * π / 180) - 0.8192| < 0.00005 ∧
    |8 * cos (35 * π / 180) - 6.5532| < 0.00005 ∧ |8 * cos (35 * π / 180) - 6.55| < 0.005 ∧
    (90:ℝ) - 35 = 55 ∧ |8 * sin (35 * π / 180) * (8 * cos (35 * π / 180)) / 2 - 15.04| < 0.005 ∧ |(4.5886:ℝ) * 6.5532 / 2 - 15.04| < 0.005 ∧
    (8 * sin (35 * π / 180)) ^ 2 + (8 * cos (35 * π / 180)) ^ 2 = 8 ^ 2 ∧
    |(4.5886:ℝ) ^ 2 - 21.06| < 0.005 ∧ |(6.5532:ℝ) ^ 2 - 42.94| < 0.005 ∧ (21.06:ℝ) + 42.94 = 64 ∧
    |8 / sin (35 * π / 180) - 13.95| < 0.005 ∧ 8 < 8 / sin (35 * π / 180) := by
  obtain ⟨s1, s2⟩ := sin_meja 35 0.573576434250 0.573576438676 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 35 0.819152044063 0.819152048489 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have sp : 0 < sin (35 * π / 180) := by linarith
  have cp : 0 < cos (35 * π / 180) := by linarith
  have p1 := mul_le_mul s1 c1 (by norm_num) sp.le; have p2 := mul_le_mul s2 c2 cp.le (by norm_num)
  obtain ⟨d1, d2⟩ := div_med 8 (sin (35 * π / 180)) 13.945 13.955 sp (by linarith) (by linarith)
  have e : (8 * sin (35 * π / 180)) ^ 2 + (8 * cos (35 * π / 180)) ^ 2 = 8 ^ 2 := by rw [mul_pow, mul_pow, ← mul_add, sin_sq_add_cos_sq, mul_one]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, by norm_num, ?_, ?_, e, ?_, ?_, by norm_num, ?_, ?_⟩
  all_goals first
    | (rw [abs_lt]; constructor <;> norm_num <;> nlinarith)
    | nlinarith
/-- Primer 2, korak 1: sin α = a/c, torej a = 8·sin 35° ≈ 8·0,5736 ≈ 4,59.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-a
besedilo: »$\sin \alpha = \dfrac{a}{c}$, torej $a = c \sin \alpha = 8\,\text{cm} \cdot \sin 35^\circ \approx 8\,\text{cm} \cdot 0{,}5736 \approx 4{,}59\,\text{cm}$.« -/
theorem primer2_a {A B C : P} (h : Prav A B C) (h1 : dist A B = 8) (h2 : ∠ C A B = 35 * π / 180) :
    sin (∠ C A B) = dist B C / dist A B ∧ dist B C = dist A B * sin (∠ C A B) ∧ dist B C = 8 * sin (35 * π / 180) ∧
    |sin (35 * π / 180) - 0.5736| < 0.00005 ∧ |(8:ℝ) * 0.5736 - 4.59| < 0.005 ∧ |dist B C - 4.59| < 0.005 := by
  have e := (primer2_obrazec h).1
  have e' : dist B C = 8 * sin (35 * π / 180) := by rw [e, h1, h2]
  exact ⟨(zv h).sA, e, e', primer2.1, by rw [abs_lt]; constructor <;> norm_num, by rw [e']; exact primer2.2.2.1⟩
/-- Primer 2, korak 2: b = 8·cos 35° ≈ 8·0,8192 ≈ 6,55.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-b
besedilo: »$b = c \cos \alpha = 8\,\text{cm} \cdot \cos 35^\circ \approx 8\,\text{cm} \cdot 0{,}8192 \approx 6{,}55\,\text{cm}$.« -/
theorem primer2_b {A B C : P} (h : Prav A B C) (h1 : dist A B = 8) (h2 : ∠ C A B = 35 * π / 180) :
    dist A C = dist A B * cos (∠ C A B) ∧ dist A C = 8 * cos (35 * π / 180) ∧
    |cos (35 * π / 180) - 0.8192| < 0.00005 ∧ |(8:ℝ) * 0.8192 - 6.55| < 0.005 ∧ |dist A C - 6.55| < 0.005 := by
  have e := (primer2_obrazec h).2.1
  have e' : dist A C = 8 * cos (35 * π / 180) := by rw [e, h1, h2]
  exact ⟨e, e', primer2.2.2.2.1, by rw [abs_lt]; constructor <;> norm_num, by rw [e']; exact primer2.2.2.2.2.2.1⟩
/-- Primer 2, korak 3: β = 90° − 35° = 55°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-beta
besedilo: »Drugi ostri kot: $\beta = 90^\circ - 35^\circ = 55^\circ$.« -/
theorem primer2_beta {A B C : P} (h : Prav A B C) (h2 : ∠ C A B = 35 * π / 180) :
    ∠ C B A = (90 - 35) * π / 180 ∧ (90:ℝ) - 35 = 55 ∧ ∠ C B A = 55 * π / 180 := by
  have e := (primer2_obrazec h).2.2.1; rw [h2] at e
  exact ⟨by linarith, by norm_num, by linarith⟩
/-- Primer 2, korak 4: S = ab/2, a ≈ 4,5886, b ≈ 6,5532, 4,5886·6,5532/2 ≈ 15,04 in S ≈ 15,04.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-s
besedilo: »$S = \dfrac{a \cdot b}{2} \approx \dfrac{4{,}5886 \cdot 6{,}5532}{2}\,\text{cm}^2 \approx 15{,}04\,\text{cm}^2$.« -/
theorem primer2_s {A B C : P} (h : Prav A B C) (h1 : dist A B = 8) (h2 : ∠ C A B = 35 * π / 180) :
    ploscina A B C = dist B C * dist A C / 2 ∧ |dist B C - 4.5886| < 0.00005 ∧ |dist A C - 6.5532| < 0.00005 ∧
    |(4.5886:ℝ) * 6.5532 / 2 - 15.04| < 0.005 ∧ |ploscina A B C - 15.04| < 0.005 := by
  obtain ⟨-, p2, -, -, p5, -, -, p8, p9, -⟩ := primer2; have e := (primer2_obrazec h).2.2.2; have a := (primer2_a h h1 h2).2.2.1
  have b := (primer2_b h h1 h2).2.1
  exact ⟨e, by rw [a]; exact p2, by rw [b]; exact p5, p9, by rw [e, a, b]; exact p8⟩
/-- Primer 2, korak 5: 4,5886² ≈ 21,06, 6,5532² ≈ 42,94, 21,06 + 42,94 = 64 = 8² = a² + b² (natančno).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer2-preverjanje
besedilo: »$4{,}5886^2 + 6{,}5532^2 \approx 21{,}06 + 42{,}94 = 64 = 8^2$« -/
theorem primer2_preverjanje {A B C : P} (h : Prav A B C) (h1 : dist A B = 8) :
    |(4.5886:ℝ) ^ 2 - 21.06| < 0.005 ∧ |(6.5532:ℝ) ^ 2 - 42.94| < 0.005 ∧ (21.06:ℝ) + 42.94 = 64 ∧ (64:ℝ) = 8 ^ 2 ∧
    dist B C ^ 2 + dist A C ^ 2 = 8 ^ 2 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, p1, p2, p3, -⟩ := primer2
  exact ⟨p1, p2, p3, by norm_num, by rw [(zv h).pit, h1]⟩
/-- Predpostavke trditev o trikotniku s c = 8 in α = 35° se dajo izpolniti. -/
example : ∃ A B C : ℂ, Prav A B C ∧ dist A B = 8 ∧ ∠ C A B = 35 * π / 180 ∧ |dist B C - 4.59| < 0.005 ∧ |dist A C - 6.55| < 0.005 ∧ ∠ C B A = 55 * π / 180 ∧
    |ploscina A B C - 15.04| < 0.005 ∧ dist B C ^ 2 + dist A C ^ 2 = 8 ^ 2 := by
  obtain ⟨A, B, C, h, h1, h2⟩ := prica_kot 8 (35 * π / 180) (by norm_num) (by positivity) (by linarith [pi_pos])
  exact ⟨A, B, C, h, h1, h2, (primer2_a (h := h) (h1 := h1) (h2 := h2)).2.2.2.2.2, (primer2_b (h := h) (h1 := h1) (h2 := h2)).2.2.2.2,
    (primer2_beta (h := h) (h2 := h2)).2.2, (primer2_s (h := h) (h1 := h1) (h2 := h2)).2.2.2.2, (primer2_preverjanje (h := h) (h1 := h1)).2.2.2.2⟩
/-- Primer 3 (obrazec): tan α = nasprotna/priležna kateta, tan 45° = 1, tan 30° = √3/3 = 1/√3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3-obrazec
besedilo: »$\tan \alpha = \dfrac{\text{nasprotna kateta}}{\text{priležna kateta}}$; $\;\tan 45^\circ = 1$, $\;\tan 30^\circ = \dfrac{\sqrt{3}}{3} = \dfrac{1}{\sqrt{3}}$« -/
theorem primer3_obrazec {A B C : P} (h : Prav A B C) :
    tan (∠ C A B) = dist B C / dist A C ∧ tan (45 * π / 180) = 1 ∧ tan (30 * π / 180) = √3 / 3 ∧ √3 / 3 = 1 / √3 := by
  have h3 : (0:ℝ) < √3 := by positivity
  rw [show (45:ℝ) * π / 180 = π / 4 by ring, show (30:ℝ) * π / 180 = π / 6 by ring]
  exact ⟨(zv h).tA, tan_pi_div_four, posebne_vrednosti.2.2.1, by
    rw [div_eq_div_iff (by norm_num) h3.ne']; linarith [koren3.2.2, pow_two √3]⟩
example := primer3_obrazec (h := p34.1)
/-- Primer 3, koraki 2–5: za d > 0 iz tan 45° = h/d sledi h = d, iz tan 30° = h/(d + 20) sledi h = (d + 20)/√3; z d = h in množenjem s √3 dobimo √3·h
= h + 20, h(√3 − 1) = 20 in h = 20/(√3 − 1); skupaj natanko h = d in h = 20/(√3 − 1) = 20(√3 + 1)/(3 − 1) = 10(√3 + 1) m ≈ 27,32 m.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3
besedilo: »$h = \dfrac{20(\sqrt{3} + 1)}{3 - 1}\,\text{m} = 10(\sqrt{3} + 1)\,\text{m} \approx 27{,}32\,\text{m}$« -/
theorem primer3 :
    (∀ h d : ℝ, 0 < d → tan (π / 4) = h / d → tan (π / 6) = h / (d + 20) →
      h = d ∧ h = (d + 20) / √3 ∧ √3 * h = h + 20 ∧ h * (√3 - 1) = 20 ∧ h = 20 / (√3 - 1)) ∧
    (∀ h d : ℝ, 0 < d → ((tan (π / 4) = h / d ∧ tan (π / 6) = h / (d + 20)) ↔ (h = 10 * (√3 + 1) ∧ d = h))) ∧
    20 / (√3 - 1) = 20 * (√3 + 1) / (3 - 1) ∧ 20 * (√3 + 1) / (3 - 1) = 10 * (√3 + 1) ∧ |10 * (√3 + 1) - 27.32| < 0.005 := by
  obtain ⟨r1, r2, r3⟩ := koren3
  have hne : √3 - 1 ≠ 0 := by intro h; linarith
  have hp : 0 < √3 := by linarith
  refine ⟨fun h d hd e1 e2 => ?_, fun h d hd => ?_, ?_, by ring, by rw [abs_lt]; constructor <;> linarith⟩
  · rw [tan_pi_div_four, eq_div_iff hd.ne'] at e1
    rw [tan_pi_div_six, div_eq_div_iff hp.ne' (by linarith)] at e2
    have hh : h = (d + 20) / √3 := by rw [eq_div_iff hp.ne']; linarith
    have k1 : √3 * h = h + 20 := by linarith
    have k2 : h * (√3 - 1) = 20 := by linarith
    exact ⟨by linarith, hh, k1, k2, by rw [eq_div_iff hne]; exact k2⟩
  · rw [tan_pi_div_four, tan_pi_div_six]
    have h3n : √3 ≠ 0 := hp.ne'; have hd' : d ≠ 0 := hd.ne'
    have k : (√3 - 1) * (√3 + 1) = 2 := by ring_nf; linarith [r3]
    constructor
    · rintro ⟨e1, e2⟩
      rw [eq_div_iff hd'] at e1
      have hdh : d = h := by linarith
      subst hdh; rw [div_eq_div_iff h3n (by linarith)] at e2
      have e4 : d * (√3 - 1) = 20 := by linarith
      have e5 : d * ((√3 - 1) * (√3 + 1)) = 20 * (√3 + 1) := by rw [← mul_assoc, e4]
      rw [k] at e5; exact ⟨by linarith, rfl⟩
    · rintro ⟨e1, rfl⟩
      refine ⟨(div_self hd').symm, ?_⟩
      rw [div_eq_div_iff h3n (by linarith), e1]; nlinarith [r3]
  · rw [div_eq_div_iff hne (by norm_num)]; nlinarith [r3]
example := (primer3.1) (10 * (√3 + 1)) (10 * (√3 + 1)) (by positivity)
  ((primer3.2.1 _ _ (by positivity)).2 ⟨rfl, rfl⟩).1 ((primer3.2.1 _ _ (by positivity)).2 ⟨rfl, rfl⟩).2
/-- Podatki primera 3: C je vznožje, B vrh stolpa, A bližje opazovališče (kot 45°), A' bolj oddaljeno (kot 30°), 20 m dlje. -/
structure Stolp (A A' B C : P) : Prop where
  t : Prav A B C
  t' : Prav A' B C
  k : ∠ C A B = π / 4
  k' : ∠ C A' B = π / 6
  d : dist A' C = dist A C + 20
/-- Pomožna trditev: taka lega obstaja (v ℂ: C = 0, B = hi, A = h, A' = h + 20 pri h = 10(√3 + 1)).
pomozno -/
theorem stolp_obstaja : Stolp ((10 * (√3 + 1) : ℝ) : ℂ) ((10 * (√3 + 1) + 20 : ℝ) : ℂ) ((10 * (√3 + 1) : ℝ) * Complex.I) 0 := by
  have hp : (0:ℝ) < 10 * (√3 + 1) := by positivity
  have p := prica (10 * (√3 + 1)) (10 * (√3 + 1)) hp hp; have q := prica (10 * (√3 + 1)) (10 * (√3 + 1) + 20) hp (by positivity)
  have e := (primer3.2.1 _ _ hp).2 ⟨rfl, rfl⟩; have := pi_pos
  exact ⟨p.1, q.1, kot_iz_tan p.1 (by linarith) (by linarith) (by rw [p.2.1, p.2.2.1]; exact e.1),
    kot_iz_tan q.1 (by linarith) (by linarith) (by rw [q.2.1, q.2.2.1]; exact e.2), by rw [p.2.2.1, q.2.2.1]⟩
/-- Primer 3, korak 2: tan 45° = h/d, torej h = d.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3-blizje
besedilo: »$\tan 45^\circ = \dfrac{h}{d}$, torej $h = d$.« -/
theorem primer3_blizje {A A' B C : P} (h : Stolp A A' B C) :
    tan (π / 4) = dist B C / dist A C ∧ dist B C = dist A C := by
  have e := (zv h.t).tA; rw [h.k] at e
  refine ⟨e, ?_⟩
  rw [tan_pi_div_four, eq_div_iff (zv h.t).pb.ne'] at e; linarith
example := primer3_blizje (h := stolp_obstaja)
/-- Primer 3, korak 3: tan 30° = h/(d + 20), torej h = (d + 20)/√3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3-dlje
besedilo: »$\tan 30^\circ = \dfrac{h}{d + 20}$, torej $h = \dfrac{d + 20}{\sqrt{3}}$.« -/
theorem primer3_dlje {A A' B C : P} (h : Stolp A A' B C) :
    tan (π / 6) = dist B C / (dist A C + 20) ∧ dist B C = (dist A C + 20) / √3 := by
  have e := (zv h.t').tA; rw [h.k', h.d] at e; have p := (zv h.t).pb
  refine ⟨e, ?_⟩
  rw [tan_pi_div_six, div_eq_div_iff (by positivity) (by positivity)] at e; rw [eq_div_iff (by positivity)]; linarith
example := primer3_dlje (h := stolp_obstaja)
/-- Primer 3, korak 4: z d = h je √3·h = h + 20, h(√3 − 1) = 20 in h = 20/(√3 − 1).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3-h
besedilo: »Vstavimo $d = h$ in pomnožimo s $\sqrt{3}$: $\sqrt{3}\,h = h + 20$, torej $h(\sqrt{3} - 1) = 20$ in $h = \dfrac{20}{\sqrt{3} - 1}\,\text{m}$.« -/
theorem primer3_h {A A' B C : P} (h : Stolp A A' B C) :
    √3 * dist B C = dist B C + 20 ∧ dist B C * (√3 - 1) = 20 ∧ dist B C = 20 / (√3 - 1) :=
  (primer3.1 _ _ (zv h.t).pb (primer3_blizje h).1 (primer3_dlje h).1).2.2
example := primer3_h (h := stolp_obstaja)
/-- Primer 3, korak 6: bolj oddaljeno opazovališče je 10(√3 + 1) + 20 ≈ 47,32 m od vznožja; 47,32·0,5774 ≈ 27,32 in 47,32·tan 30° ≈ 27,32; tan 30° ≈
0,5774.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer3-preverjanje
besedilo: »Preverjanje: bolj oddaljeno opazovališče je od vznožja oddaljeno $47{,}32\,\text{m}$; $\;47{,}32 \cdot \tan 30^\circ \approx 47{,}32 \cdot 0{,}5774 \approx 27{,}32$. ✓« -/
theorem primer3_preverjanje :
    |10 * (√3 + 1) + 20 - 47.32| < 0.005 ∧ |(47.32:ℝ) * 0.5774 - 27.32| < 0.005 ∧
    |47.32 * tan (π / 6) - 27.32| < 0.005 ∧ |tan (π / 6) - 0.5774| < 0.00005 := by
  obtain ⟨r1, r2, r3⟩ := koren3; have t : tan (π / 6) = √3 / 3 := posebne_vrednosti.2.2.1
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> norm_num, ?_, ?_⟩ <;>
    rw [t, abs_lt] <;> constructor <;> linarith
/-- Primer 4 (obrazec): v pravokotnem trikotniku z višino h = |BC| in senco s = |AC| je tan α = h/s, torej h = s·tan α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer4-obrazec
besedilo: »$\tan \alpha = \dfrac{h}{s}$, torej $h = s \cdot \tan \alpha$« -/
theorem primer4_obrazec {A B C : P} (h : Prav A B C) :
    tan (∠ C A B) = dist B C / dist A C ∧ dist B C = dist A C * tan (∠ C A B) :=
  ⟨(zv h).tA, (iz_stranice_in_kota h.kot h.hA).2.2⟩
example := primer4_obrazec (h := p34.1)
/-- Primer 4: h = 15 km·tan 6°, tan 6° ≈ 0,1051, h ≈ 15·0,1051 ≈ 1,58 km; senca je približno desetkrat (med 9- in 10-krat) daljša od višine gore.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#primer4
besedilo: »$\tan 6^\circ \approx 0{,}1051$, zato je $h \approx 15\,\text{km} \cdot 0{,}1051 \approx 1{,}58\,\text{km}$. Ker je Sonce nizko, je senca približno desetkrat daljša od višine gore.« -/
theorem primer4 :
    |tan (6 * π / 180) - 0.1051| < 0.00005 ∧ |15 * tan (6 * π / 180) - 1.58| < 0.005 ∧
    |(15:ℝ) * 0.1051 - 1.58| < 0.005 ∧ 9 < 15 / (15 * tan (6 * π / 180)) ∧ 15 / (15 * tan (6 * π / 180)) < 10 := by
  obtain ⟨s1, s2⟩ := sin_meja 6 0.104528463264 0.104528463272 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 6 0.994521895364 0.994521895372 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have cp : 0 < cos (6 * π / 180) := by linarith
  have t := tan_eq_sin_div_cos (6 * π / 180)
  obtain ⟨l, u⟩ := div_med (sin (6 * π / 180)) (cos (6 * π / 180)) 0.10505 0.10515 cp (by linarith) (by linarith); rw [← t] at l u
  have tp : 0 < tan (6 * π / 180) := by linarith
  obtain ⟨l2, u2⟩ := div_med 15 (15 * tan (6 * π / 180)) 9 10 (by positivity) (by nlinarith) (by nlinarith)
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> norm_num, l2, u2⟩

/-! ## Pogoste napake -/
/-- Pogoste napake (računalo v radianih): sin 30 (radianov) ≈ −0,988, v stopinjah pa sin 30° = 0,5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#radiani
besedilo: »Če dobiš $\sin 30^\circ \approx -0{,}988$, je računalo nastavljeno na radiane (RAD). Nastavi ga na stopinje (DEG) in preveri: $\sin 30^\circ = 0{,}5$.« -/
theorem radiani : |sin 30 - (-0.988)| < 0.0005 ∧ sin (30 * π / 180) = 0.5 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have e : sin 30 = -cos (30 - 19 * π / 2) := by
    have : sin 30 = sin ((30 - 19 * π / 2) + π / 2 + π + ((4:ℕ):ℝ) * (2 * π)) := by congr 1; push_cast; ring
    rw [this, sin_add_nat_mul_two_pi, sin_add_pi, sin_add_pi_div_two]
  set z := 30 - 19 * π / 2 with hz
  have z1 : 0.154 < z := by rw [hz]; linarith
  have z2 : z < 0.155 := by rw [hz]; linarith
  have lo := one_sub_sq_div_two_le_cos (x := z); have hb := cos_bound (x := z) (by rw [abs_of_pos (by linarith)]; linarith)
  rw [abs_of_pos (by linarith : (0:ℝ) < z), abs_le] at hb; have z4 : z ^ 4 < 0.155 ^ 4 := pow_lt_pow_left₀ z2 (by linarith) (by norm_num)
  refine ⟨?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> nlinarith
  · rw [show (30:ℝ) * π / 180 = π / 6 by ring, sin_pi_div_six]; norm_num
/-- Pogoste napake (deljenje namesto množenja): iz sin α = a/c sledi a = c·sin α; c/sin α je vedno več od hipotenuze, kateta pa manj, zato a ≠ c/sin
α; pri c = 8 in α = 35° bi dobili 13,95 > 8.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#deljenje
besedilo: »Iz $\sin \alpha = \dfrac{a}{c}$ sledi $a = c \cdot \sin \alpha$, ne $a = \dfrac{c}{\sin \alpha}$. Preveri smiselnost: kateta mora biti krajša od hipotenuze, pri $c = 8\,\text{cm}$ in $\alpha = 35^\circ$ bi napačna formula dala $13{,}95\,\text{cm}$.« -/
theorem deljenje {A B C : P} (h : Prav A B C) :
    sin (∠ C A B) = dist B C / dist A B ∧ dist B C = dist A B * sin (∠ C A B) ∧
    dist A B < dist A B / sin (∠ C A B) ∧ dist B C < dist A B ∧ dist B C ≠ dist A B / sin (∠ C A B) ∧ |8 / sin (35 * π / 180) - 13.95| < 0.005 := by
  have z := zv h; have m := (med_0_in_1 h).2.1
  have k : dist A B < dist A B / sin (∠ C A B) := by rw [lt_div_iff₀ m.1]; nlinarith [z.pc]
  exact ⟨z.sA, (primer2_obrazec h).1, k, z.ac, (z.ac.trans k).ne, primer2.2.2.2.2.2.2.2.2.2.2.2.2.2.1⟩
example := deljenje (h := p34.1)

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: γ = 90°, α + β = 90°, c je hipotenuza (daljša od katet a in b, a² + b² = c²).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-trikotnik
besedilo: »$\gamma = 90^\circ$, hipotenuza $c$, kateti $a$ in $b$, $\alpha + \beta = 90^\circ$.« -/
theorem povzetek_trikotnik {A B C : P} (h : Prav A B C) :
    ∠ B C A = π / 2 ∧ dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ∧ dist B C < dist A B ∧ dist A C < dist A B ∧
    ∠ C A B + ∠ C B A = π / 2 := ⟨h.kot, (zv h).pit, (zv h).ac, (zv h).bc, (zv h).ab⟩
example := povzetek_trikotnik (h := p34.1)
/-- Povzetek: sin α = a/c.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-sin
besedilo: »$$\sin \alpha = \frac{a}{c} = \frac{\text{nasprotna}}{\text{hipotenuza}}$$« -/
theorem povzetek_sin {A B C : P} (h : Prav A B C) : sin (∠ C A B) = dist B C / dist A B := (zv h).sA
example := povzetek_sin (h := p34.1)
/-- Povzetek: cos α = b/c.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-cos
besedilo: »$$\cos \alpha = \frac{b}{c} = \frac{\text{priležna}}{\text{hipotenuza}}$$« -/
theorem povzetek_cos {A B C : P} (h : Prav A B C) : cos (∠ C A B) = dist A C / dist A B := (zv h).cA
example := povzetek_cos (h := p34.1)
/-- Povzetek: tan α = a/b.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-tan
besedilo: »$$\tan \alpha = \frac{a}{b} = \frac{\text{nasprotna}}{\text{priležna}}$$« -/
theorem povzetek_tan {A B C : P} (h : Prav A B C) : tan (∠ C A B) = dist B C / dist A C := (zv h).tA
example := povzetek_tan (h := p34.1)
/-- Povzetek in Ponovitev: sin²α + cos²α = 1 (za vsak kot).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-kvadrata
besedilo: »$\sin^2 \alpha + \cos^2 \alpha = 1$« -/
theorem povzetek_kvadrata (α : ℝ) : sin α ^ 2 + cos α ^ 2 = 1 := sin_sq_add_cos_sq α
/-- Povzetek: tan α = sin α/cos α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-kolicnik
besedilo: »$$\tan \alpha = \frac{\sin \alpha}{\cos \alpha}$$« -/
theorem povzetek_kolicnik (α : ℝ) : tan α = sin α / cos α := tan_eq_sin_div_cos α
/-- Povzetek: sin α = cos(90° − α).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-komplementarna
besedilo: »$$\sin \alpha = \cos (90^\circ - \alpha)$$« -/
theorem povzetek_komplementarna (α : ℝ) : sin α = cos (π / 2 - α) := (cos_pi_div_two_sub α).symm
/-- Povzetek: sin 30° = cos 60° = 1/2.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-30
besedilo: »$$\sin 30^\circ = \cos 60^\circ = \frac{1}{2}$$« -/
theorem povzetek_30 : sin (30 * π / 180) = cos (60 * π / 180) ∧ cos (60 * π / 180) = 1 / 2 := by
  refine ⟨sin30_cos60, ?_⟩
  rw [show (60:ℝ) * π / 180 = π / 3 by ring, cos_pi_div_three]
/-- Povzetek: sin 45° = cos 45° = √2/2.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-45
besedilo: »$$\sin 45^\circ = \cos 45^\circ = \frac{\sqrt{2}}{2}$$« -/
theorem povzetek_45 : sin (45 * π / 180) = cos (45 * π / 180) ∧ cos (45 * π / 180) = √2 / 2 := by
  rw [show (45:ℝ) * π / 180 = π / 4 by ring, sin_pi_div_four, cos_pi_div_four]; exact ⟨rfl, rfl⟩
/-- Povzetek: tan 45° = 1, tan 60° = √3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-tangens
besedilo: »$$\tan 45^\circ = 1, \quad \tan 60^\circ = \sqrt{3}$$« -/
theorem povzetek_tangens : tan (45 * π / 180) = 1 ∧ tan (60 * π / 180) = √3 := by
  rw [show (45:ℝ) * π / 180 = π / 4 by ring, show (60:ℝ) * π / 180 = π / 3 by ring]
  exact ⟨tan_pi_div_four, tan_pi_div_three⟩
/-- Povzetek (iz stranice in kota): a = c·sin α, b = c·cos α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-hipotenuza
besedilo: »$$a = c \sin \alpha, \quad b = c \cos \alpha$$« -/
theorem povzetek_hipotenuza {A B C : P} (h : Prav A B C) :
    dist B C = dist A B * sin (∠ C A B) ∧ dist A C = dist A B * cos (∠ C A B) :=
  ⟨(primer2_obrazec h).1, (primer2_obrazec h).2.1⟩
example := povzetek_hipotenuza (h := p34.1)
/-- Povzetek (iz stranice in kota): a = b·tan α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#povzetek-kateti
besedilo: »$$a = b \tan \alpha$$« -/
theorem povzetek_kateti {A B C : P} (h : Prav A B C) : dist B C = dist A C * tan (∠ C A B) := (primer4_obrazec h).2
example := povzetek_kateti (h := p34.1)
/-- Ponovitev in Primer 1 (obrazec; c² = a² + b² je `pitagora`): sin α = a/c, cos α = b/c, tan α = a/b.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ponovitev-definicije
besedilo: »$\sin \alpha = \dfrac{a}{c}$, $\;\cos \alpha = \dfrac{b}{c}$, $\;\tan \alpha = \dfrac{a}{b}$« -/
theorem ponovitev_definicije {A B C : P} (h : Prav A B C) :
    sin (∠ C A B) = dist B C / dist A B ∧ cos (∠ C A B) = dist A C / dist A B ∧ tan (∠ C A B) = dist B C / dist A C :=
  ⟨(zv h).sA, (zv h).cA, (zv h).tA⟩
example := ponovitev_definicije (h := p34.1)
/-- Ponovitev: tan α = sin α/cos α, sin α = cos(90° − α).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ponovitev-zvezi
besedilo: »$\tan \alpha = \dfrac{\sin \alpha}{\cos \alpha}$, $\;\sin \alpha = \cos (90^\circ - \alpha)$« -/
theorem ponovitev_zvezi (α : ℝ) : tan α = sin α / cos α ∧ sin α = cos (π / 2 - α) :=
  ⟨tan_eq_sin_div_cos α, (cos_pi_div_two_sub α).symm⟩
/-- Ponovitev: sin 30° = 1/2, sin 45° = √2/2, tan 60° = √3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ponovitev-vrednosti
besedilo: »$\sin 30^\circ = \dfrac{1}{2}$, $\sin 45^\circ = \dfrac{\sqrt{2}}{2}$, $\tan 60^\circ = \sqrt{3}$« -/
theorem ponovitev_vrednosti : sin (30 * π / 180) = 1 / 2 ∧ sin (45 * π / 180) = √2 / 2 ∧ tan (60 * π / 180) = √3 :=
  ⟨povzetek_30.1.trans povzetek_30.2, povzetek_45.1.trans povzetek_45.2, povzetek_tangens.2⟩
/-- Pazi na: iz sin α = a/c sledi a = c·sin α (deljenje s sin α da nekaj drugega).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#pazi-na-deljenje
besedilo: »Iz $\sin \alpha = \dfrac{a}{c}$ sledi $a = c \sin \alpha$, ne deli s $\sin \alpha$.« -/
theorem pazi_na_deljenje {A B C : P} (h : Prav A B C) :
    sin (∠ C A B) = dist B C / dist A B ∧ dist B C = dist A B * sin (∠ C A B) ∧ dist B C ≠ dist A B / sin (∠ C A B) :=
  ⟨(deljenje h).1, (deljenje h).2.1, (deljenje h).2.2.2.2.1⟩
example := pazi_na_deljenje (h := p34.1)

/-! ## Preveri se -/
/-- Preveri se 1: pri 60° je (sin, cos, tan) = (√3/2, 1/2, √3); trojica (1/2, √3/2, √3/3) spada k 30°, (√2/2, √2/2, 1) k 45°, obrnjeni tangens √3/3 pa
ni tan 60°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz1
besedilo: »Pri $60^\circ$ je $\sin 60^\circ = \dfrac{\sqrt{3}}{2}$, $\cos 60^\circ = \dfrac{1}{2}$ in $\tan 60^\circ = \sqrt{3}$.« -/
theorem kviz1 :
    (sin (π / 3), cos (π / 3), tan (π / 3)) = (√3 / 2, 1 / 2, √3) ∧ (sin (π / 6), cos (π / 6), tan (π / 6)) = (1 / 2, √3 / 2, √3 / 3) ∧
    (sin (π / 4), cos (π / 4), tan (π / 4)) = (√2 / 2, √2 / 2, 1) ∧ √3 / 3 ≠ √3 ∧ cos (π / 3) < sin (π / 3) := by
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, -⟩ := posebne_vrednosti; obtain ⟨r1, r2, r3⟩ := koren3
  refine ⟨by rw [a7, a8, a9], by rw [a1, a2, a3], by rw [a4, a5, a6], fun h => by linarith, by
    rw [a7, a8]; linarith⟩
/-- Preveri se 1, napačna pot (obrnjen tangens): sin 60° = √3/2 in cos 60° = 1/2 sta prava, tan 60° = sin 60°/cos 60° = √3, obrnjeni količnik cos 60°/sin 60° = √3/3 pa ni tan 60°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz1-tangens
besedilo: »Sinus in kosinus sta prava, tangens pa je obrnjen. Velja $\tan 60^\circ = \dfrac{\sin 60^\circ}{\cos 60^\circ}$, ne obratno.« -/
theorem kviz1_tangens :
    sin (π / 3) = √3 / 2 ∧ cos (π / 3) = 1 / 2 ∧
    tan (π / 3) = sin (π / 3) / cos (π / 3) ∧ cos (π / 3) / sin (π / 3) = √3 / 3 ∧ tan (π / 3) ≠ cos (π / 3) / sin (π / 3) := by
  obtain ⟨r1, r2, r3⟩ := koren3
  have e : cos (π / 3) / sin (π / 3) = √3 / 3 := by rw [sin_pi_div_three, cos_pi_div_three]; field_simp; linarith
  exact ⟨sin_pi_div_three, cos_pi_div_three, tan_eq_sin_div_cos _, e, by rw [e, tan_pi_div_three]; intro h; linarith⟩
/-- Preveri se 2: sin 30° = 0,5 < sin 40° < sin 45° ≈ 0,71, sin 40° ≈ 0,643 (sinus ostrega kota raste).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz2
besedilo: »Sinus ostrega kota raste: $\sin 30^\circ = 0{,}5$ in $\sin 45^\circ \approx 0{,}71$, vmes je $\sin 40^\circ$. Računalo da $\sin 40^\circ \approx 0{,}643$.« -/
theorem kviz2 :
    (0.5:ℝ) < sin (40 * π / 180) ∧ sin (40 * π / 180) < 0.71 ∧ |sin (40 * π / 180) - 0.643| < 0.0005 ∧
    sin (π / 6) < sin (40 * π / 180) ∧ sin (40 * π / 180) < sin (π / 4) ∧ |sin (π / 4) - 0.71| < 0.005 := by
  obtain ⟨s1, s2⟩ := sin_meja 40 0.642787601808 0.642787618527 (by norm_num) (by norm_num) (by norm_num) (by norm_num); obtain ⟨q1, q2, _⟩ := koren2
  have hp := pi_pos
  refine ⟨by linarith, by linarith, by rw [abs_lt]; constructor <;> linarith, ?_, ?_, ?_⟩
  · exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  · exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  · rw [sin_pi_div_four, abs_lt]; constructor <;> linarith
/-- Preveri se 2, napačna pot »manj kot 0,5«: sin 30° = 0,5, sinus ostrega kota raste, zato je sin 40° > sin 30° = 0,5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz2-napaka
besedilo: »Velja $\sin 30^\circ = 0{,}5$, sinus pa z večanjem ostrega kota raste, zato je $\sin 40^\circ$ večji.« -/
theorem kviz2_napaka :
    sin (30 * π / 180) = 0.5 ∧ StrictMonoOn sin (Ioo 0 (π / 2)) ∧ sin (30 * π / 180) < sin (40 * π / 180) ∧ ¬ sin (40 * π / 180) < 0.5 := by
  have hp := pi_pos; have m : StrictMonoOn sin (Ioo 0 (π / 2)) := strictMonoOn_sin.mono fun x hx => ⟨by linarith [hx.1], hx.2.le⟩
  exact ⟨radiani.2, m, m ⟨by positivity, by linarith⟩ ⟨by positivity, by linarith⟩ (by linarith), by linarith [kviz2.1]⟩
/-- Preveri se 4: tan α = 1,5/2,6 ≈ 0,577 in α = tan⁻¹(1,5/2,6) ≈ 29,98° ≈ 30°; v radianih je kot ≈ 0,52, obratna vrednost razmerja pa 2,6/1,5 ≈ 1,73.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz4
besedilo: »$\tan \alpha = \dfrac{1{,}5\,\text{m}}{2{,}6\,\text{m}} \approx 0{,}577$, zato je $\alpha = \tan^{-1} 0{,}577 \approx 30^\circ$ (natančneje $29{,}98^\circ$).« -/
theorem kviz4 :
    |(1.5:ℝ) / 2.6 - 0.577| < 0.0005 ∧ |arctan (1.5 / 2.6) * 180 / π - 29.98| < 0.005 ∧
    |arctan (1.5 / 2.6) * 180 / π - 30| < 0.5 ∧ |arctan (1.5 / 2.6) - 0.52| < 0.005 ∧ |(2.6:ℝ) / 1.5 - 1.73| < 0.005 := by
  obtain ⟨s1, s2⟩ := sin_meja 29.975 0.499622077087 0.499622078052 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 29.975 0.866243487433 0.866243488399 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨s3, s4⟩ := sin_meja 29.985 0.499773257485 0.499773258453 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c3, c4⟩ := cos_meja 29.985 0.866156273737 0.866156274706 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l, u⟩ := arctan_stopinj (1.5 / 2.6) 29.975 29.985 (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith); have hp := pi_pos
  have p1 := pi_gt_d6; have p2 := pi_lt_d6; have l' := (lt_div_iff₀ hp).mp l; have u' := (div_lt_iff₀ hp).mp u
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by rw [abs_lt]; constructor <;> linarith,
    by rw [abs_lt]; constructor <;> linarith, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  rw [abs_lt]; constructor <;> nlinarith
/-- Preveri se 4, napačna pot »60°« (zamenjani kateti): palica 1,5 je nasprotna, senca 2,6 priležna kateta, zato tan α = 1,5/2,6 in α ≈ 30°; zamenjani
kateti dasta β = tan⁻¹(2,6/1,5) ≈ 60°, ki ni α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz4-napaka
besedilo: »Palica je nasprotna kateta kota ob konici sence, senca je priležna, zato $\tan \alpha = \dfrac{1{,}5}{2{,}6}$.« -/
theorem kviz4_napaka {A B C : P} (h : Prav A B C) (h1 : dist B C = 1.5) (h2 : dist A C = 2.6) :
    tan (∠ C A B) = 1.5 / 2.6 ∧ |∠ C A B * 180 / π - 30| < 0.5 ∧ ∠ C B A = arctan (2.6 / 1.5) ∧
    |∠ C B A * 180 / π - 60| < 0.5 ∧ ∠ C A B ≠ ∠ C B A := by
  have z := zv h
  have e : ∠ C A B = arctan (1.5 / 2.6) :=
    kot_iz_tan h (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _) (by rw [tan_arctan, h1, h2])
  have k := kviz4.2.2.1; rw [← e] at k
  have b : ∠ C B A = arctan (2.6 / 1.5) := by rw [← h1, ← h2, ← z.tB, arctan_tan (by linarith [z.a0, z.a1, z.ab]) (by linarith [z.a0, z.ab])]
  have s : ∠ C B A * 180 / π = 90 - ∠ C A B * 180 / π := by rw [show ∠ C B A = π / 2 - ∠ C A B by linarith [z.ab]]; field_simp; ring
  rw [abs_lt] at k
  have k' : |∠ C B A * 180 / π - 60| < 0.5 := by rw [s, abs_lt]; constructor <;> linarith
  refine ⟨by rw [z.tA, h1, h2], by rw [abs_lt]; exact k, b, k', fun hh => ?_⟩
  rw [← hh, abs_lt] at k'; linarith
example := have p := prica 1.5 2.6 (by norm_num) (by norm_num)
  kviz4_napaka (h := p.1) (h1 := p.2.1) (h2 := p.2.2.1)
/-- Preveri se 5: lestev 5 m pod kotom 70°: h = 5·sin 70° ≈ 4,70 m; napačni odgovori 5·cos 70° ≈ 1,71, 5/sin 70° ≈ 5,32, 5·tan 70° ≈ 13,74.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz5
besedilo: »Lestev je hipotenuza, višina je nasprotna kateta kota ob tleh: $h = 5\,\text{m} \cdot \sin 70^\circ \approx 4{,}70\,\text{m}$.« -/
theorem kviz5 :
    |5 * sin (70 * π / 180) - 4.70| < 0.005 ∧ |5 * cos (70 * π / 180) - 1.71| < 0.005 ∧
    |5 / sin (70 * π / 180) - 5.32| < 0.005 ∧ |5 * tan (70 * π / 180) - 13.74| < 0.005 := by
  obtain ⟨s1, s2⟩ := sin_meja 20 0.342020143307 0.342020143347 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 20 0.939692620773 0.939692620813 (by norm_num) (by norm_num) (by norm_num) (by norm_num); obtain ⟨k1, k2⟩ := kot70
  have sp : 0 < sin (20 * π / 180) := by linarith
  have cp : 0 < cos (20 * π / 180) := by linarith
  rw [tan_eq_sin_div_cos, k1, k2]; obtain ⟨d1, d2⟩ := div_med 5 (cos (20 * π / 180)) 5.315 5.325 cp (by linarith) (by linarith)
  obtain ⟨d3, d4⟩ := div_med (cos (20 * π / 180)) (sin (20 * π / 180)) 2.7472 2.7478 sp (by linarith) (by linarith)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Preveri se 5, napačna pot 5,32: 5/sin 70° ≈ 5,32 je več od dolžine lestve 5; iz sin 70° = h/5 sledi h = 5·sin 70° < 5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz5-napaka
besedilo: »Delil si, $\dfrac{5\,\text{m}}{\sin 70^\circ}$. Iz $\sin 70^\circ = \dfrac{h}{5\,\text{m}}$ sledi $h = 5\,\text{m} \cdot \sin 70^\circ$. Višina ne more biti večja od lestve.« -/
theorem kviz5_napaka {A B C : P} (h : Prav A B C) (h1 : dist A B = 5) (h2 : ∠ C A B = 70 * π / 180) :
    |5 / sin (70 * π / 180) - 5.32| < 0.005 ∧ sin (70 * π / 180) = dist B C / 5 ∧ dist B C = 5 * sin (70 * π / 180) ∧
    dist B C < 5 ∧ 5 < 5 / sin (70 * π / 180) := by
  have e := deljenje h; rw [h1, h2] at e; exact ⟨kviz5.2.2.1, e.1, e.2.1, e.2.2.2.1, e.2.2.1⟩
example : ∃ A B C : ℂ, Prav A B C ∧ ∠ C A B = 70 * π / 180 ∧ dist A B = 5 ∧ dist B C = 5 * sin (70 * π / 180) := by
  obtain ⟨A, B, C, h, h1, h2⟩ := prica_kot 5 (70 * π / 180) (by norm_num) (by positivity) (by linarith [pi_pos])
  exact ⟨A, B, C, h, h2, h1, (kviz5_napaka (h := h) (h1 := h1) (h2 := h2)).2.2.1⟩
/-- Preveri se 6: kateta 7 cm nasproti 30°: sin 30° = a/c = 1/2, zato c = 2a = 14 cm (napaka 7·sin 30° = 3,5).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz6
besedilo: »$\sin 30^\circ = \dfrac{a}{c} = \dfrac{1}{2}$, zato je $c = 2a = 2 \cdot 7\,\text{cm} = 14\,\text{cm}$.« -/
theorem kviz6 (c : ℝ) (hc : 0 < c) : (sin (π / 6) = 7 / c ↔ c = 14) ∧ 7 * sin (π / 6) = 3.5 := by
  rw [sin_pi_div_six]
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  rw [div_eq_div_iff (by norm_num) hc.ne'] at h; linarith
/-- Preveri se 6, napačna pot 3,5: 7·sin 30° = 3,5 < 7; iz sin 30° = a/c sledi c = a/sin 30° = 14, hipotenuza pa je daljša od katete.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#kviz6-napaka
besedilo: »To je $7\,\text{cm} \cdot \sin 30^\circ$. Iz $\sin 30^\circ = \dfrac{a}{c}$ sledi $c = \dfrac{a}{\sin 30^\circ}$, deliti moraš. Hipotenuza je najdaljša stranica, ne more biti krajša od katete.« -/
theorem kviz6_napaka {A B C : P} (h : Prav A B C) (h1 : dist B C = 7) (h2 : ∠ C A B = π / 6) :
    7 * sin (π / 6) = 3.5 ∧ sin (π / 6) = dist B C / dist A B ∧ dist A B = dist B C / sin (π / 6) ∧ dist A B = 14 ∧
    dist B C < dist A B ∧ dist A B ≠ 3.5 := by
  have z := zv h; have e := z.sA; rw [h2] at e
  have c : dist A B = dist B C / sin (π / 6) := by rw [e, div_div_cancel₀ z.pa.ne']
  have c' : dist A B = 14 := by rw [c, h1, sin_pi_div_six]; norm_num
  exact ⟨by rw [sin_pi_div_six]; norm_num, e, c, c', z.ac, by rw [c']; norm_num⟩
example : ∃ A B C : ℂ, Prav A B C ∧ ∠ C A B = π / 6 ∧ dist B C = 7 ∧ dist A B = 14 := by
  obtain ⟨A, B, C, h, h1, h2⟩ := prica_kot 14 (π / 6) (by norm_num) (by positivity) (by linarith [pi_pos])
  have a : dist B C = 7 := by rw [(primer2_obrazec h).1, h1, h2, sin_pi_div_six]; norm_num
  exact ⟨A, B, C, h, h2, a, (kviz6_napaka (h := h) (h1 := a) (h2 := h2)).2.2.2.1⟩
/-- Predpostavke trditve `kviz6` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 14 := by norm_num
  kviz6 (hc := w)

/-! ## Drugače -/
/-- Drugače: Korak za korakom: kvadrat s stranico 1 ima diagonalo √(1 + 1) = √2, sin 45° = 1/√2 = √2/2 ≈ 0,7071; enakostranični trikotnik s stranico 2
ima višino √(4 − 1) = √3, cos 30° = √3/2 ≈ 0,8660, tan 30° = 1/√3 = √3/3 ≈ 0,5774, tan 60° = √3 ≈ 1,7321.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#korak-za-korakom
besedilo: »Krajša kateta leži nasproti kota $30^\circ$: $\sin 30^\circ = \dfrac{1}{2}$, $\cos 30^\circ = \dfrac{\sqrt{3}}{2} \approx 0{,}8660$, $\tan 30^\circ = \dfrac{1}{\sqrt{3}} = \dfrac{\sqrt{3}}{3} \approx 0{,}5774$.« -/
theorem korak_za_korakom :
    √((1:ℝ) + 1) = √2 ∧ 1 / √2 = √2 / 2 ∧ |√2 / 2 - 0.7071| < 0.00005 ∧ √((4:ℝ) - 1) = √3 ∧
    |√3 / 2 - 0.8660| < 0.00005 ∧ 1 / √3 = √3 / 3 ∧ |√3 / 3 - 0.5774| < 0.00005 ∧ |√3 - 1.7321| < 0.00005 := by
  obtain ⟨q1, q2, q3⟩ := koren2; obtain ⟨r1, r2, r3⟩ := koren3
  have h2 : (0:ℝ) < √2 := by linarith
  have h3 : (0:ℝ) < √3 := by linarith
  refine ⟨by norm_num, by field_simp; nlinarith [q3], by rw [abs_lt]; constructor <;> linarith, by norm_num,
    by rw [abs_lt]; constructor <;> linarith, by field_simp; nlinarith [r3], by rw [abs_lt]; constructor <;> linarith,
    by rw [abs_lt]; constructor <;> linarith⟩
/-- Drugače: Na sliki: pri hipotenuzi c = 1 je sin α = a/1 = a in cos α = b.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#na-sliki
besedilo: »Ker je $c = 1$, velja $\sin \alpha = \dfrac{a}{1} = a$ in $\cos \alpha = b$« -/
theorem na_sliki {A B C : P} (h : Prav A B C) (h1 : dist A B = 1) :
    sin (∠ C A B) = dist B C / 1 ∧ dist B C / 1 = dist B C ∧ cos (∠ C A B) = dist A C := by
  have z := zv h
  exact ⟨by rw [z.sA, h1], div_one _, by rw [z.cA, h1, div_one]⟩
example : ∃ A B C : ℂ, Prav A B C ∧ dist A B = 1 ∧ cos (∠ C A B) = dist A C := by
  obtain ⟨A, B, C, h, h1, h2⟩ := prica_kot 1 (π / 6) (by norm_num) (by positivity) (by linarith [pi_pos])
  exact ⟨A, B, C, h, h1, (na_sliki (h := h) (h1 := h1)).2.2⟩
/-- Korak za korakom (45°): pri katetah 1 in 1 je hipotenuza √(1 + 1) = √2.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#diagonala
besedilo: »hipotenuza po Pitagorovem izreku $\sqrt{1 + 1} = \sqrt{2}$.« -/
theorem diagonala {A B C : P} (h : Prav A B C) (h1 : dist B C = 1) (h2 : dist A C = 1) :
    dist A B = √(1 + 1) ∧ √((1:ℝ) + 1) = √2 := by
  have e := (tretja_stranica h).2.1; rw [h1, h2] at e
  exact ⟨by rw [e]; norm_num, by norm_num⟩
example := diagonala (h := p11.1) (h1 := p11.2.1) (h2 := p11.2.2.1)
/-- Korak za korakom (45°): v trikotniku s katetama 1 in 1 je α = 45°, zato sin 45° = 1/√2 = √2/2 ≈ 0,7071, enako cos 45°, tan 45° = 1/1 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#vrednosti-45
besedilo: »$\sin 45^\circ = \dfrac{1}{\sqrt{2}} = \dfrac{\sqrt{2}}{2} \approx 0{,}7071$, enako $\cos 45^\circ$, $\tan 45^\circ = \dfrac{1}{1} = 1$.« -/
theorem vrednosti_45 {A B C : P} (h : Prav A B C) (h1 : dist B C = 1) (h2 : dist A C = 1) :
    ∠ C A B = π / 4 ∧ sin (π / 4) = 1 / √2 ∧ cos (π / 4) = 1 / √2 ∧ 1 / √2 = √2 / 2 ∧ |√2 / 2 - 0.7071| < 0.00005 ∧
    tan (π / 4) = 1 / 1 ∧ (1:ℝ) / 1 = 1 := by
  have z := zv h; have k : ∠ C A B = π / 4 := (med_0_in_1 h).2.2.2.2.1.2 (h1.trans h2.symm)
  have c := (diagonala h h1 h2).1.trans (diagonala h h1 h2).2; have s := z.sA; have s' := z.cA; have t := z.tA; rw [k, h1, c] at s
  rw [k, h2, c] at s'; rw [k, h1, h2] at t
  exact ⟨k, s, s', korak_za_korakom.2.1, korak_za_korakom.2.2.1, t, by norm_num⟩
example := vrednosti_45 (h := p11.1) (h1 := p11.2.1) (h2 := p11.2.2.1)
/-- Pomožna trditev (enakostranični trikotnik XYZ s stranico 2, M razpolovišče osnovnice XY): ZM je pravokotna na XY, trikotnik ZXM je pravokoten s
hipotenuzo |ZX| = 2 in kateto |XM| = 1.
pomozno -/
theorem polovica {X Y Z : P} (h1 : dist X Y = 2) (h2 : dist Y Z = 2) (h3 : dist Z X = 2) :
    Prav Z X (midpoint ℝ X Y) ∧ dist X (midpoint ℝ X Y) = 1 := by
  have d : dist X (midpoint ℝ X Y) = 1 := by rw [dist_left_midpoint, h1]; norm_num
  have o : inner ℝ (Z -ᵥ midpoint ℝ X Y) (Y -ᵥ X) = 0 :=
    inner_vsub_vsub_of_dist_eq_of_dist_eq (dist_left_midpoint_eq_dist_right_midpoint X Y) (by rw [dist_comm X Z, h3, h2])
  have e : X -ᵥ midpoint ℝ X Y = (-(1 / 2) : ℝ) • (Y -ᵥ X) := by
    rw [left_vsub_midpoint, ← neg_vsub_eq_vsub_rev Y X, invOf_eq_inv, smul_neg, neg_smul]; norm_num
  refine ⟨⟨?_, fun hz => ?_, fun hz => ?_⟩, d⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, e, inner_smul_left, real_inner_comm, o, mul_zero]
  · rw [← hz, dist_comm, h3] at d; norm_num at d
  · rw [← hz, dist_self] at d; norm_num at d
/-- Pomožna trditev (zgled): X = 0, Y = 2, Z = 1 + √3·i v ℂ je enakostranični trikotnik s stranico 2.
pomozno -/
theorem prica_enak : dist (0:ℂ) 2 = 2 ∧ dist (2:ℂ) (1 + √3 * Complex.I) = 2 ∧ dist (1 + √3 * Complex.I : ℂ) 0 = 2 := by
  have h3 := koren3.2.2
  refine ⟨by simp, ?_, ?_⟩
  · rw [razd _ _ 1 (-√3) (by push_cast; ring), neg_sq, h3, show (1:ℝ) ^ 2 + 3 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [razd _ _ 1 √3 (by push_cast; ring), h3, show (1:ℝ) ^ 2 + 3 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Korak za korakom (30° in 60°): v polovici enakostraničnega trikotnika s stranico 2 je hipotenuza 2, krajša kateta 1 (polovica osnovnice), višina
√(4 − 1) = √3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#visina-enakostranicnega
besedilo: »V vsakem je hipotenuza $2$, krajša kateta (polovica osnovnice) $1$, višina pa $\sqrt{4 - 1} = \sqrt{3}$.« -/
theorem visina_enak {X Y Z : P} (h1 : dist X Y = 2) (h2 : dist Y Z = 2) (h3 : dist Z X = 2) :
    dist X (midpoint ℝ X Y) = 1 ∧ dist X (midpoint ℝ X Y) < dist Z (midpoint ℝ X Y) ∧ dist Z (midpoint ℝ X Y) = √(4 - 1) ∧ √((4:ℝ) - 1) = √3 := by
  obtain ⟨p, d⟩ := polovica h1 h2 h3; have e := (tretja_stranica p).2.2.2; rw [h3, d] at e
  have e' : dist Z (midpoint ℝ X Y) = √(4 - 1) := by rw [e]; norm_num
  have k := korak_za_korakom.2.2.2.1
  exact ⟨d, by rw [d, e', k]; linarith [koren3.1], e', k⟩
example := visina_enak (h1 := prica_enak.1) (h2 := prica_enak.2.1) (h3 := prica_enak.2.2)
/-- Ustno vprašanje 2: višina enakostraničnega trikotnika XYZ s stranico 2 (vsi koti 60°) da pravokotni trikotnik s koti 30°, 60°, 90°, hipotenuzo 2
in katetama 1 in √(4 − 1) = √3; iz njega sin 30° = 1/2, cos 30° = √3/2, tan 30° = 1/√3 = √3/3, sin 60° = √3/2, cos 60° = 1/2, tan 60° = √3.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ustno2
besedilo: »Vzamemo enakostranični trikotnik s stranico $2$, ki ima vse kote po $60^\circ$, in narišemo višino na osnovnico. Višina ga razdeli na dva pravokotna trikotnika s koti $30^\circ$, $60^\circ$ in $90^\circ$, s hipotenuzo $2$ in krajšo kateto $1$. Po Pitagorovem izreku meri višina $\sqrt{4 - 1} = \sqrt{3}$. Krajša kateta leži nasproti kota $30^\circ$, zato je $\sin 30^\circ = \frac{1}{2}$, $\cos 30^\circ = \frac{\sqrt{3}}{2}$ in $\tan 30^\circ = \frac{1}{\sqrt{3}} = \frac{\sqrt{3}}{3}$. Za kot $60^\circ$ se kateti zamenjata, zato je $\sin 60^\circ = \frac{\sqrt{3}}{2}$, $\cos 60^\circ = \frac{1}{2}$ in $\tan 60^\circ = \sqrt{3}$.« -/
theorem ustno2 {X Y Z : P} (h1 : dist X Y = 2) (h2 : dist Y Z = 2) (h3 : dist Z X = 2) :
    (∠ Y X Z = π / 3 ∧ ∠ X Y Z = π / 3 ∧ ∠ Y Z X = π / 3) ∧
    (∠ (midpoint ℝ X Y) Z X = π / 6 ∧ ∠ (midpoint ℝ X Y) X Z = π / 3 ∧ ∠ X (midpoint ℝ X Y) Z = π / 2) ∧
    (dist X (midpoint ℝ X Y) = 1 ∧ dist Z (midpoint ℝ X Y) = √(4 - 1) ∧ √((4:ℝ) - 1) = √3) ∧
    (sin (π / 6) = 1 / 2 ∧ cos (π / 6) = √3 / 2 ∧ tan (π / 6) = 1 / √3 ∧ 1 / √3 = √3 / 3) ∧
    (sin (π / 3) = √3 / 2 ∧ cos (π / 3) = 1 / 2 ∧ tan (π / 3) = √3) := by
  obtain ⟨p, d⟩ := polovica h1 h2 h3; obtain ⟨-, -, v1, v2⟩ := visina_enak h1 h2 h3; have hp := pi_pos; have z := zv p
  have kZ : ∠ (midpoint ℝ X Y) Z X = π / 6 :=
    kot_iz_tan p (by linarith) (by linarith) (by rw [tan_pi_div_six, d, v1, v2])
  have kX : ∠ (midpoint ℝ X Y) X Z = π / 3 := by have := z.ab; rw [kZ] at this; linarith
  have vsi : ∀ {T U W : P}, dist T U = 2 → dist U W = 2 → dist W T = 2 → ∠ U T W = π / 3 := fun {T U W} e1 e2 e3 => by
    have l := law_cos U T W; rw [dist_comm U T, e1, e2, e3] at l
    refine injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨by linarith, by linarith⟩ ?_
    rw [cos_pi_div_three]; linarith
  have a6 := z.sA; have b6 := z.cA; have c6 := z.tA; have a3 := z.sB; have b3 := z.cB; have c3 := z.tB; rw [kZ, h3, d] at a6
  rw [kZ, h3, v1, v2] at b6; rw [kZ, d, v1, v2] at c6; rw [kX, h3, v1, v2] at a3; rw [kX, h3, d] at b3; rw [kX, d, v1, v2, div_one] at c3
  exact ⟨⟨vsi h1 h2 h3, by rw [angle_comm]; exact vsi h2 h3 h1, by rw [angle_comm]; exact vsi h3 h1 h2⟩, ⟨kZ, kX, p.kot⟩,
    ⟨d, v1, v2⟩, ⟨a6, b6, c6, korak_za_korakom.2.2.2.2.2.1⟩, a3, b3, c3⟩
example := ustno2 (h1 := prica_enak.1) (h2 := prica_enak.2.1) (h3 := prica_enak.2.2)
/-- Korak za korakom (60°): v istem trikotniku se kateti zamenjata: sin 60° = √3/2, cos 60° = 1/2, tan 60° = √3 ≈ 1,7321.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#vrednosti-60
besedilo: »Za kot $60^\circ$ se kateti zamenjata: $\sin 60^\circ = \dfrac{\sqrt{3}}{2}$, $\cos 60^\circ = \dfrac{1}{2}$, $\tan 60^\circ = \sqrt{3} \approx 1{,}7321$.« -/
theorem vrednosti_60 {A B C : P} (h : Prav A B C) (h1 : dist B C = 1) (h2 : dist A C = √3) :
    (sin (∠ C B A) = cos (∠ C A B) ∧ cos (∠ C B A) = sin (∠ C A B)) ∧ ∠ C B A = π / 3 ∧ sin (π / 3) = √3 / 2 ∧
    cos (π / 3) = 1 / 2 ∧ tan (π / 3) = √3 ∧ |√3 - 1.7321| < 0.00005 := by
  have z := zv h; have hp := pi_pos; have k : ∠ C A B = π / 6 := kot_iz_tan h (by linarith) (by linarith) (by rw [tan_pi_div_six, h1, h2])
  exact ⟨⟨by rw [z.sB, z.cA], by rw [z.cB, z.sA]⟩, by linarith [z.ab], sin_pi_div_three, cos_pi_div_three, tan_pi_div_three,
    korak_za_korakom.2.2.2.2.2.2.2⟩
example := have p := prica 1 √3 one_pos (by positivity)
  vrednosti_60 (h := p.1) (h1 := p.2.1) (h2 := p.2.2.1)
/-- Drugače: Bolj natančno: za ostri kot s sin α = 3/5 je cos α = √(1 − 9/25) = 4/5 in tan α = (3/5)/(4/5) = 3/4; 1 + tan²α = 1/cos²α (cos α ≠ 0).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#iz-ene-vrednosti
besedilo: »Iz $\sin \alpha = \dfrac{3}{5}$ sledi $\cos \alpha = \sqrt{1 - \dfrac{9}{25}} = \dfrac{4}{5}$ (pozitivni koren, ker je kot oster) in $\tan \alpha = \dfrac{3/5}{4/5} = \dfrac{3}{4}$. Iz zvez sledi še $1 + \tan^2 \alpha = \dfrac{1}{\cos^2 \alpha}$« -/
theorem iz_ene_vrednosti :
    (∀ α : ℝ, 0 < α → α < π / 2 → sin α = 3 / 5 → cos α = 4 / 5 ∧ tan α = 3 / 4) ∧
    √(1 - 9 / 25 : ℝ) = 4 / 5 ∧ (∀ α : ℝ, cos α ≠ 0 → 1 + tan α ^ 2 = 1 / cos α ^ 2) := by
  refine ⟨fun α h0 h1 hs => ?_, ?_, fun α hc => ?_⟩
  · have cp : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
    have e : cos α ^ 2 = (4 / 5) ^ 2 := by have := sin_sq_add_cos_sq α; rw [hs] at this; linarith
    have hc : cos α = 4 / 5 := (pow_left_inj₀ cp.le (by norm_num) two_ne_zero).mp e
    refine ⟨hc, ?_⟩
    rw [tan_eq_sin_div_cos, hs, hc]; norm_num
  · rw [show (1 - 9 / 25 : ℝ) = (4 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [tan_eq_sin_div_cos, div_pow, show (1:ℝ) / cos α ^ 2 = (sin α ^ 2 + cos α ^ 2) / cos α ^ 2 by
      rw [sin_sq_add_cos_sq], add_div, div_self (pow_ne_zero 2 hc)]
    ring
example := (iz_ene_vrednosti.1) (arcsin (3 / 5)) (arcsin_pos.mpr (by norm_num)) (arcsin_lt_pi_div_two.mpr (by norm_num))
  (sin_arcsin (by norm_num) (by norm_num))
example := (iz_ene_vrednosti.2.2) 0 (by rw [cos_zero]; norm_num)
/-- Razlaga 3 in Drugače: Bolj natančno (monotonost): na (0°, 90°) sinus in tangens strogo naraščata, kosinus strogo pada, zato vrednost kotne
funkcije določa ostri kot enolično.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#monotonost
besedilo: »Zato na intervalu $(0^\circ, 90^\circ)$ sinus in tangens naraščata, kosinus pa pada. Zaradi tega iz vrednosti kotne funkcije ostri kot določimo enolično.« -/
theorem monotonost :
    StrictMonoOn sin (Ioo 0 (π / 2)) ∧ StrictAntiOn cos (Ioo 0 (π / 2)) ∧ StrictMonoOn tan (Ioo 0 (π / 2)) ∧
    InjOn sin (Ioo 0 (π / 2)) ∧ InjOn cos (Ioo 0 (π / 2)) ∧ InjOn tan (Ioo 0 (π / 2)) := by
  have hp := pi_pos
  have a : StrictMonoOn sin (Ioo 0 (π / 2)) :=
    strictMonoOn_sin.mono fun x hx => ⟨by linarith [hx.1], hx.2.le⟩
  have b : StrictAntiOn cos (Ioo 0 (π / 2)) :=
    strictAntiOn_cos.mono fun x hx => ⟨hx.1.le, by linarith [hx.2]⟩
  have c : StrictMonoOn tan (Ioo 0 (π / 2)) :=
    strictMonoOn_tan.mono fun x hx => ⟨by linarith [hx.1], hx.2⟩
  exact ⟨a, b, c, a.injOn, b.injOn, c.injOn⟩

/-! ## Za maturo -/
/-- Naloga 1: za ostri kot s tan α = 2 je α = tan⁻¹ 2 (kateti 2 in 1, c = √(2² + 1²) = √5), sin α = 2/√5 = 2√5/5, cos α = 1/√5 = √5/5 (blok RACUN);
preizkus 4/5 + 1/5 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga1
besedilo: »$\sin \alpha = \dfrac{a}{c} = \dfrac{2}{\sqrt{5}} = \dfrac{2\sqrt{5}}{5}$ in $\cos \alpha = \dfrac{b}{c} = \dfrac{1}{\sqrt{5}} = \dfrac{\sqrt{5}}{5}$.« -/
theorem naloga1 :
    √((2:ℝ) ^ 2 + 1 ^ 2) = √5 ∧ (∀ α : ℝ, 0 < α → α < π / 2 → tan α = 2 → α = arctan 2 ∧ sin α = 2 * √5 / 5 ∧ cos α = √5 / 5) ∧
    2 / √5 = 2 * √5 / 5 ∧ 1 / √5 = √5 / 5 ∧ (4:ℝ) / 5 + 1 / 5 = 1 := by
  have h5 : √5 ^ 2 = (5:ℝ) := Real.sq_sqrt (by norm_num); have h5p : (0:ℝ) < √5 := Real.sqrt_pos.mpr (by norm_num)
  have r : √(1 + (2:ℝ) ^ 2) = √5 := by norm_num
  have e1 : 2 / √5 = 2 * √5 / 5 := by field_simp; nlinarith [h5]
  have e2 : 1 / √5 = √5 / 5 := by field_simp; nlinarith [h5]
  refine ⟨by norm_num, fun α h0 h1 ht => ?_, e1, e2, by norm_num⟩
  have ha : α = arctan 2 := by rw [← ht, arctan_tan (by linarith) h1]
  refine ⟨ha, ?_, ?_⟩
  · rw [ha, sin_arctan, r, e1]
  · rw [ha, cos_arctan, r, e2]
example := (naloga1.2.1) (arctan 2) (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _) (tan_arctan _)
/-- Naloga 1, korak 1: trikotnik s katetama a = 2, b = 1 ima tan α = a/b = 2; vsak pravokotni trikotnik s tan α' = 2 ima isti kot in iste vrednosti
sinusa in kosinusa (razmerja so odvisna le od kota).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga1-trikotnik
besedilo: »Narišemo pravokotni trikotnik s kotom $\alpha$, v katerem je $\tan \alpha = \dfrac{a}{b} = 2$: vzamemo kateti $a = 2$ in $b = 1$ (razmerja so odvisna le od kota, ne od velikosti trikotnika).« -/
theorem naloga1_trikotnik {A B C : P} (h : Prav A B C) (h1 : dist B C = 2) (h2 : dist A C = 1) :
    tan (∠ C A B) = dist B C / dist A C ∧ dist B C / dist A C = 2 ∧ ∀ A' B' C' : P, Prav A' B' C' → tan (∠ C' A' B') = 2 →
      ∠ C' A' B' = ∠ C A B ∧ sin (∠ C' A' B') = sin (∠ C A B) ∧ cos (∠ C' A' B') = cos (∠ C A B) := by
  have z := zv h
  have e : dist B C / dist A C = 2 := by rw [h1, h2]; norm_num
  refine ⟨z.tA, e, fun A' B' C' h' ht => ?_⟩
  have k : ∠ C' A' B' = ∠ C A B := kot_iz_tan h' z.a0 z.a1 (by rw [← (zv h').tA, ht, z.tA, e]); rw [k]; exact ⟨rfl, rfl, rfl⟩
example := ((naloga1_trikotnik (h := p21.1) (h1 := p21.2.1) (h2 := p21.2.2.1)).2.2) _ _ _ p21.1
    (by rw [(zv p21.1).tA, p21.2.1, p21.2.2.1]; norm_num)
/-- Naloga 1, korak 2: c = √(2² + 1²) = √5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga1-hipotenuza
besedilo: »Hipotenuza: $c = \sqrt{2^2 + 1^2} = \sqrt{5}$.« -/
theorem naloga1_hipotenuza {A B C : P} (h : Prav A B C) (h1 : dist B C = 2) (h2 : dist A C = 1) :
    dist A B = √(2 ^ 2 + 1 ^ 2) ∧ √((2:ℝ) ^ 2 + 1 ^ 2) = √5 := by
  have e := (tretja_stranica h).2.1; rw [h1, h2] at e; exact ⟨e, naloga1.1⟩
example := naloga1_hipotenuza (h := p21.1) (h1 := p21.2.1) (h2 := p21.2.2.1)
/-- Naloga 1, korak 4: sin²α + cos²α = (2/√5)² + (1/√5)² = 4/5 + 1/5 = 1.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga1-preverjanje
besedilo: »$\sin^2 \alpha + \cos^2 \alpha = \dfrac{4}{5} + \dfrac{1}{5} = 1$« -/
theorem naloga1_preverjanje {A B C : P} (h : Prav A B C) (h1 : dist B C = 2) (h2 : dist A C = 1) :
    sin (∠ C A B) ^ 2 = 4 / 5 ∧ cos (∠ C A B) ^ 2 = 1 / 5 ∧ sin (∠ C A B) ^ 2 + cos (∠ C A B) ^ 2 = 4 / 5 + 1 / 5 ∧ (4:ℝ) / 5 + 1 / 5 = 1 := by
  have z := zv h; have c := (naloga1_hipotenuza h h1 h2).1.trans (naloga1_hipotenuza h h1 h2).2
  have a : sin (∠ C A B) ^ 2 = 4 / 5 := by rw [z.sA, h1, c, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have b : cos (∠ C A B) ^ 2 = 1 / 5 := by rw [z.cA, h2, c, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  exact ⟨a, b, by rw [a, b], by norm_num⟩
example := naloga1_preverjanje (h := p21.1) (h1 := p21.2.1) (h2 := p21.2.2.1)
/-- Ustno vprašanje 3: sin α = a/c, cos α = b/c, tan α = a/b; a² + b² = c², deljeno s c², da (a/c)² + (b/c)² = 1, torej sin²α + cos²α = 1; količnik
(a/c)/(b/c) = a/b = tan α.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#ustno3
besedilo: »V pravokotnem trikotniku s katetama $a$ in $b$ ter hipotenuzo $c$ velja $\sin \alpha = \frac{a}{c}$, $\cos \alpha = \frac{b}{c}$ in $\tan \alpha = \frac{a}{b}$. Pitagorov izrek $a^2 + b^2 = c^2$ delimo s $c^2$ in dobimo $\left(\frac{a}{c}\right)^2 + \left(\frac{b}{c}\right)^2 = 1$, torej $\sin^2 \alpha + \cos^2 \alpha = 1$. Količnik $\frac{\sin \alpha}{\cos \alpha} = \frac{a/c}{b/c}$ se okrajša v $\frac{a}{b}$, kar je $\tan \alpha$.« -/
theorem ustno3 {A B C : P} (h : Prav A B C) :
    (sin (∠ C A B) = dist B C / dist A B ∧ cos (∠ C A B) = dist A C / dist A B ∧ tan (∠ C A B) = dist B C / dist A C) ∧
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2 ∧ (dist B C / dist A B) ^ 2 + (dist A C / dist A B) ^ 2 = 1 ∧
    sin (∠ C A B) ^ 2 + cos (∠ C A B) ^ 2 = 1 ∧ sin (∠ C A B) / cos (∠ C A B) = (dist B C / dist A B) / (dist A C / dist A B) ∧
    (dist B C / dist A B) / (dist A C / dist A B) = dist B C / dist A C ∧ dist B C / dist A C = tan (∠ C A B) := by
  have z := zv h; obtain ⟨i1, i2, i3, -⟩ := izpeljava_zvez h
  exact ⟨⟨z.sA, z.cA, z.tA⟩, z.pit, i1, i2.symm.trans i1, by rw [z.sA, z.cA], i3, z.tA.symm⟩
example := ustno3 (h := p34.1)
/-- Naloga 1 (blok RACUN): sin(tan⁻¹ 2) = 2√5/5 in cos(tan⁻¹ 2) = √5/5.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#racun-naloga1
besedilo: »Odgovor: $\sin \alpha = \dfrac{2\sqrt{5}}{5}$ in $\cos \alpha = \dfrac{\sqrt{5}}{5}$.« -/
theorem racun_naloga1 : sin (arctan 2) = 2 * √5 / 5 ∧ cos (arctan 2) = √5 / 5 := by
  obtain ⟨-, h, -⟩ := naloga1; have := h (arctan 2) (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _) (tan_arctan _); exact ⟨this.2.1, this.2.2⟩
/-- Naloga 2 a) (in blok RACUN): |AM| = 10/2 = 5, |BM| = 6/2 = 3, |AB| = √(5² + 3²) = √34 ≈ 5,8310 ≈ 5,83 cm.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-a
besedilo: »$|AB| = \sqrt{5^2 + 3^2}\,\text{cm} = \sqrt{34}\,\text{cm} \approx 5{,}8310\,\text{cm} \approx 5{,}83\,\text{cm}$« -/
theorem naloga2_a :
    (10:ℝ) / 2 = 5 ∧ (6:ℝ) / 2 = 3 ∧ √((5:ℝ) ^ 2 + 3 ^ 2) = √34 ∧ |√(34:ℝ) - 5.8310| < 0.00005 ∧ |√(34:ℝ) - 5.83| < 0.005 := by
  have l : (5.830951 : ℝ) < √34 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(34:ℝ) < 5.830952 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 2 b) (in blok RACUN): ∠MAB = tan⁻¹(3/5) (dokazano v `naloga2_romb`) ≈ 30,9638°, ∠DAB = 2∠MAB ≈ 61,9275° ≈ 61,93°, ∠ABC = 180° − ∠DAB ≈
118,0725° ≈ 118,07°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-b
besedilo: »b) kot pri $A$ meri približno $61{,}93^\circ$, kot pri $B$ približno $118{,}07^\circ$« -/
theorem naloga2_b :
    |arctan (3 / 5) * 180 / π - 30.9638| < 0.00005 ∧
    |2 * arctan (3 / 5) * 180 / π - 61.9275| < 0.00005 ∧ |2 * arctan (3 / 5) * 180 / π - 61.93| < 0.005 ∧
    |180 - 2 * arctan (3 / 5) * 180 / π - 118.0725| < 0.00005 ∧ |180 - 2 * arctan (3 / 5) * 180 / π - 118.07| < 0.005 := by
  obtain ⟨s1, s2⟩ := sin_meja 30.963751 0.514495672003 0.514495673326 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c1, c2⟩ := cos_meja 30.963751 0.857492975310 0.857492976634 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨s3, s4⟩ := sin_meja 30.963762 0.514495836629 0.514495837953 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨c3, c4⟩ := cos_meja 30.963762 0.857492876534 0.857492877858 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨l, u⟩ := arctan_stopinj (3 / 5) 30.963751 30.963762 (by norm_num) (by norm_num) (by norm_num) (by linarith) (by linarith)
  have e : 2 * arctan (3 / 5) * 180 / π = 2 * (arctan (3 / 5) * 180 / π) := by ring
  rw [e]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Naloga 2 c) (in blok RACUN): sin(2·tan⁻¹(3/5)) = 15/17, zato v = √34·sin ∠DAB = √34·15/17 = 30/√34 ≈ 5,14496 ≈ 5,14 cm; preizkus s ploščino 10·6/2
= 30 = |AB|·v; z zaokroženim kotom 61,93° je √34·sin 61,93° ≈ 5,15.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-c
besedilo: »c) Preverimo s ploščino: ploščina romba je $\dfrac{e \cdot f}{2} = \dfrac{10 \cdot 6}{2} = 30\,\text{cm}^2$, hkrati pa $|AB| \cdot v$, zato $v = \dfrac{30}{\sqrt{34}}\,\text{cm} \approx 5{,}14\,\text{cm}$. ✓« -/
theorem naloga2_c :
    sin (2 * arctan (3 / 5)) = 15 / 17 ∧ √34 * sin (2 * arctan (3 / 5)) = 30 / √34 ∧
    |30 / √(34:ℝ) - 5.14496| < 0.000005 ∧ |30 / √(34:ℝ) - 5.14| < 0.005 ∧ (10:ℝ) * 6 / 2 = 30 ∧
    √34 * (30 / √34) = (30:ℝ) ∧ |√34 * sin (61.93 * π / 180) - 5.15| < 0.005 := by
  have l : (5.830951 : ℝ) < √34 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(34:ℝ) < 5.830952 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have h34 : √(34:ℝ) * √34 = 34 := Real.mul_self_sqrt (by norm_num)
  have hp : (0:ℝ) < √34 := by linarith
  have hne : √(34:ℝ) ≠ 0 := hp.ne'; have hs : √(1 + (3 / 5 : ℝ) ^ 2) * √(1 + (3 / 5 : ℝ) ^ 2) = 1 + (3 / 5) ^ 2 := Real.mul_self_sqrt (by positivity)
  have hsp : 0 < √(1 + (3 / 5 : ℝ) ^ 2) := Real.sqrt_pos.mpr (by positivity)
  have s2 : sin (2 * arctan (3 / 5)) = 15 / 17 := by
    rw [sin_two_mul, sin_arctan, cos_arctan]
    calc 2 * ((3 / 5) / √(1 + (3 / 5 : ℝ) ^ 2)) * (1 / √(1 + (3 / 5 : ℝ) ^ 2))
        = 2 * (3 / 5) / (√(1 + (3 / 5 : ℝ) ^ 2) * √(1 + (3 / 5 : ℝ) ^ 2)) := by ring
      _ = 2 * (3 / 5) / (1 + (3 / 5) ^ 2) := by rw [hs]
      _ = 15 / 17 := by norm_num
  have v : √34 * sin (2 * arctan (3 / 5)) = 30 / √34 := by
    rw [s2, eq_div_iff hp.ne']
    calc √34 * (15 / 17) * √34 = (√34 * √34) * (15 / 17) := by ring
      _ = 34 * (15 / 17) := by rw [h34]
      _ = 30 := by norm_num
  obtain ⟨d1, d2⟩ := div_med 30 (√34) 5.144955 5.144965 hp (by nlinarith) (by nlinarith)
  obtain ⟨c1, c2⟩ := cos_meja 28.07 0.882373366291 0.882373366807 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k : sin (61.93 * π / 180) = cos (28.07 * π / 180) := by rw [show (61.93:ℝ) * π / 180 = π / 2 - 28.07 * π / 180 by ring, sin_pi_div_two_sub]
  have cp : 0 < cos (28.07 * π / 180) := by linarith
  refine ⟨s2, v, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by norm_num, by field_simp, ?_⟩
  rw [k, abs_lt]; constructor <;> nlinarith [mul_le_mul l.le c1 (by norm_num) hp.le, mul_le_mul u.le c2 cp.le (by norm_num)]
/-- Naloga 2 (geometrija romba na konkretnem rombu z diagonalama e = 10 in f = 6 v ℂ: A = −5, B = −3i, C = 5, D = 3i, M = 0): vse stranice merijo √34,
|AC| = 10, |BD| = 6, M je razpolovišče obeh diagonal; diagonali sta pravokotni (∠AMB = 90°, iz |AB| = |AD| z `romb_pravi_kot`); |AM| = 5, |BM| = 3 in
po `definicije` tan ∠MAB = |BM|/|AM|, zato ∠MAB = tan⁻¹(3/5); diagonala razpolavlja kot (tudi ∠MAD = tan⁻¹(3/5)), ∠DAB = 2·tan⁻¹(3/5); sosednja kota
sta suplementarna (∠ABC = 180° − ∠DAB); nožišče višine iz D je H = −45/17 − 24/17·i = A + 8/17·(B − A) na stranici AB z ∠DHA = 90° in višina v = |DH|
= |AD|·sin ∠DAB.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-romb
besedilo: »b) Diagonala $AC$ razpolavlja kot pri oglišču $A$. V trikotniku $AMB$ je $|BM|$ nasprotna, $|AM|$ pa priležna kateta kota $\angle MAB$, zato je $\tan \angle MAB = \dfrac{3}{5}$ in $\angle MAB \approx 30{,}9638^\circ$.« -/
theorem naloga2_romb :
    dist (-5:ℂ) (-3 * Complex.I) = √34 ∧ dist (-3 * Complex.I) (5:ℂ) = √34 ∧ dist (5:ℂ) (3 * Complex.I) = √34 ∧ dist (3 * Complex.I) (-5:ℂ) = √34 ∧
    dist (-5:ℂ) 5 = 10 ∧ dist (-3 * Complex.I) (3 * Complex.I) = 6 ∧ ((-5:ℂ) + 5) / 2 = 0 ∧ (-3 * Complex.I + 3 * Complex.I) / 2 = 0 ∧
    ∠ (-5:ℂ) 0 (-3 * Complex.I) = π / 2 ∧ dist (-5:ℂ) 0 = 5 ∧ dist (-3 * Complex.I) 0 = 3 ∧
    tan (∠ (0:ℂ) (-5) (-3 * Complex.I)) = dist (-3 * Complex.I) 0 / dist (-5:ℂ) 0 ∧
    ∠ (0:ℂ) (-5) (-3 * Complex.I) = arctan (3 / 5) ∧ ∠ (0:ℂ) (-5) (3 * Complex.I) = arctan (3 / 5) ∧
    ∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I) = 2 * arctan (3 / 5) ∧ ∠ (-5:ℂ) (-3 * Complex.I) 5 = π - ∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I) ∧
    (-45 / 17 - 24 / 17 * Complex.I : ℂ) = -5 + (8 / 17 : ℂ) * (-3 * Complex.I - -5) ∧
    ∠ (3 * Complex.I) (-45 / 17 - 24 / 17 * Complex.I : ℂ) (-5) = π / 2 ∧ dist (3 * Complex.I) (-45 / 17 - 24 / 17 * Complex.I : ℂ) =
      dist (-5:ℂ) (3 * Complex.I) * sin (∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I)) := by
  have dAB : dist (-5:ℂ) (-3 * Complex.I) = √34 := by rw [razd _ _ (-5) 3 (by push_cast; ring)]; norm_num
  have dAD : dist (-5:ℂ) (3 * Complex.I) = √34 := by rw [razd _ _ (-5) (-3) (by push_cast; ring)]; norm_num
  have dAM : dist (-5:ℂ) 0 = 5 := by rw [razd _ _ (-5) 0 (by push_cast; ring)]; norm_num
  have dBM : dist (-3 * Complex.I) 0 = 3 := by rw [razd _ _ 0 (-3) (by push_cast; ring)]; norm_num
  have dDM : dist (3 * Complex.I) 0 = 3 := by rw [razd _ _ 0 3 (by push_cast; ring)]; norm_num
  have pAMB : ∠ (-5:ℂ) 0 (-3 * Complex.I) = π / 2 :=
    romb_pravi_kot (D := 3 * Complex.I) (by simp) (by rw [dAB, dAD])
  have pAMD : ∠ (-5:ℂ) 0 (3 * Complex.I) = π / 2 :=
    romb_pravi_kot (D := -3 * Complex.I) (by simp) (by rw [dAB, dAD])
  have kotA : ∀ X : ℂ, ∠ (-5:ℂ) 0 X = π / 2 → dist X 0 = 3 → X ≠ 0 →
      tan (∠ (0:ℂ) (-5) X) = dist X 0 / dist (-5:ℂ) 0 ∧ ∠ (0:ℂ) (-5) X = arctan (3 / 5) := by
    intro X hX dX hX0
    obtain ⟨-, -, t, -, -, -, -, s⟩ := definicije (A := (-5:ℂ)) (B := X) (C := 0) (by rw [angle_comm]; exact hX) (by norm_num) hX0
    have t' : tan (∠ (0:ℂ) (-5) X) = 3 / 5 := by rw [t, dX, dAM]
    refine ⟨t, ?_⟩
    have n1 := angle_nonneg (0:ℂ) (-5) X; have n2 := angle_nonneg (0:ℂ) X (-5)
    have lt : ∠ (0:ℂ) (-5) X < π / 2 := by
      rcases lt_or_eq_of_le (show ∠ (0:ℂ) (-5) X ≤ π / 2 by linarith) with h | h
      · exact h
      · rw [h, tan_pi_div_two] at t'; norm_num at t'
    rw [← t', arctan_tan (by linarith) lt]
  obtain ⟨tB, aB⟩ := kotA _ pAMB dBM (by simp); obtain ⟨-, aD⟩ := kotA _ pAMD dDM (by simp)
  have h34 : √(34:ℝ) * √34 = 34 := Real.mul_self_sqrt (by norm_num)
  have hp : (0:ℝ) < √34 := by positivity
  have a0 := arctan_pos.mpr (show (0:ℝ) < 3 / 5 by norm_num)
  have a1 := arctan_lt_pi_div_two (3 / 5 : ℝ)
  have c2 : cos (2 * arctan (3 / 5)) = 8 / 17 := by rw [cos_two_mul, cos_sq_arctan]; norm_num
  have cDAB : cos (∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I)) = 8 / 17 := by
    rw [kos _ _ _ 5 3 5 (-3) (by push_cast; ring) (by push_cast; ring)]; norm_num
  have cABC : cos (∠ (-5:ℂ) (-3 * Complex.I) 5) = -(8 / 17) := by rw [kos _ _ _ (-5) 3 5 3 (by push_cast; ring) (by push_cast; ring)]; norm_num
  have eDAB : ∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I) = 2 * arctan (3 / 5) :=
    injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨by linarith, by linarith⟩ (by rw [cDAB, c2])
  have eABC : ∠ (-5:ℂ) (-3 * Complex.I) 5 = π - ∠ (3 * Complex.I) (-5:ℂ) (-3 * Complex.I) := by
    rw [eDAB]
    exact injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨by linarith, by linarith⟩
      (by rw [cABC, cos_pi_sub, c2])
  have sDAB : sin (2 * arctan (3 / 5)) = 15 / 17 := by
    rw [sin_two_mul, sin_arctan, cos_arctan]
    have hs : √(1 + (3 / 5 : ℝ) ^ 2) * √(1 + (3 / 5 : ℝ) ^ 2) = 1 + (3 / 5) ^ 2 := Real.mul_self_sqrt (by positivity)
    calc 2 * ((3 / 5) / √(1 + (3 / 5 : ℝ) ^ 2)) * (1 / √(1 + (3 / 5 : ℝ) ^ 2))
        = 2 * (3 / 5) / (√(1 + (3 / 5 : ℝ) ^ 2) * √(1 + (3 / 5 : ℝ) ^ 2)) := by ring
      _ = 2 * (3 / 5) / (1 + (3 / 5) ^ 2) := by rw [hs]
      _ = 15 / 17 := by norm_num
  have dDH : dist (3 * Complex.I) (-45 / 17 - 24 / 17 * Complex.I : ℂ) = 30 / √34 := by
    rw [razd _ _ (45 / 17) (75 / 17) (by push_cast; ring), eq_div_iff hp.ne', ← Real.sqrt_mul (by positivity),
      show ((45 / 17 : ℝ) ^ 2 + (75 / 17) ^ 2) * 34 = 30 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨dAB, by rw [razd _ _ (-5) (-3) (by push_cast; ring)]; norm_num,
    by rw [razd _ _ 5 (-3) (by push_cast; ring)]; norm_num, by rw [dist_comm, dAD],
    by rw [razd _ _ (-10) 0 (by push_cast; ring)]; norm_num [show (100:ℝ) = 10 ^ 2 by norm_num],
    by rw [razd _ _ 0 (-6) (by push_cast; ring)]; norm_num [show (36:ℝ) = 6 ^ 2 by norm_num],
    by ring, by ring, pAMB, dAM, dBM, tB, aB, aD, eDAB, eABC, by ring, ?_, ?_⟩
  · exact pravi _ _ _ (45 / 17) (75 / 17) (-40 / 17) (24 / 17) (by push_cast; ring) (by push_cast; ring) (by norm_num)
  · rw [dDH, dAD, eDAB, sDAB, div_eq_iff hp.ne']
    linear_combination (-15 / 17 : ℝ) * h34
/-- Romb ABCD z diagonalama |AC| = 10, |BD| = 6 in presečiščem M (diagonali se razpolavljata, stranici AB in AD sta enaki). -/
structure Romb (A B C D M : P) : Prop where
  ac : C -ᵥ M = -(A -ᵥ M)
  bd : D -ᵥ M = -(B -ᵥ M)
  ab : dist A B = dist A D
  e : dist A C = 10
  f : dist B D = 6
/-- Pomožna trditev: romb s takima diagonalama obstaja (v ℂ: A = −5, B = −3i, C = 5, D = 3i, M = 0).
pomozno -/
theorem romb_obstaja : Romb (-5 : ℂ) (-3 * Complex.I) 5 (3 * Complex.I) 0 := by
  obtain ⟨a, -, -, d, e, f, -⟩ := naloga2_romb
  exact ⟨by simp, by simp, by rw [a, dist_comm, d], e, f⟩
/-- Pomožna trditev (splošni romb z diagonalama 10 in 6): trikotnik AMB je pravokoten s katetama 5 in 3, vse stranice so √34, tan ∠MAB = 3/5.
pomozno -/
theorem romb_osnova {A B C D M : P} (h : Romb A B C D M) :
    Prav A B M ∧ dist A B = √34 ∧ dist A D = √34 ∧ dist B C = √34 ∧ ∠ M A B = arctan (3 / 5) := by
  have hk := romb_pravi_kot h.bd h.ab
  have a : dist A M = 5 := by
    have := h.e
    rw [dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right A C M, h.ac, sub_neg_eq_add, ← two_smul ℝ, norm_smul, ← dist_eq_norm_vsub V] at this
    norm_num at this; linarith
  have b : dist B M = 3 := by
    have := h.f
    rw [dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right B D M, h.bd, sub_neg_eq_add, ← two_smul ℝ, norm_smul, ← dist_eq_norm_vsub V] at this
    norm_num at this; linarith
  have p : Prav A B M := ⟨by rw [angle_comm]; exact hk, dist_pos.mp (by rw [a]; norm_num), dist_pos.mp (by rw [b]; norm_num)⟩
  have c : dist A B = √34 := by rw [(tretja_stranica p).2.1, a, b]; norm_num
  have d : dist B C = dist A D := by
    rw [dist_eq_norm_vsub V, dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right B C M, ← vsub_sub_vsub_cancel_right A D M,
      h.ac, h.bd, sub_neg_eq_add, sub_neg_eq_add, add_comm]
  exact ⟨p, c, h.ab ▸ c, d.trans (h.ab ▸ c), kot_iz_tan p (arctan_pos.mpr (by norm_num)) (arctan_lt_pi_div_two _) (by rw [tan_arctan, a, b])⟩
/-- Naloga 2 b): ∠DAB = 2·∠MAB ≈ 61,9275° ≈ 61,93° (v vsakem rombu s tema diagonalama).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-kot-a
besedilo: »$\angle DAB = 2 \cdot \angle MAB \approx 61{,}9275^\circ \approx 61{,}93^\circ$.« -/
theorem naloga2_kot_a {A B C D M : P} (h : Romb A B C D M) :
    ∠ D A B = 2 * ∠ M A B ∧ |∠ D A B * 180 / π - 61.9275| < 0.00005 ∧ |∠ D A B * 180 / π - 61.93| < 0.005 := by
  obtain ⟨-, a, d, -, k⟩ := romb_osnova h; have l := law_cos D A B; have h34 : √(34:ℝ) * √34 = 34 := Real.mul_self_sqrt (by norm_num)
  rw [dist_comm D B, dist_comm D A, dist_comm B A, h.f, a, d, mul_assoc 2, h34] at l
  have a0 := arctan_pos.mpr (show (0:ℝ) < 3 / 5 by norm_num)
  have a1 := arctan_lt_pi_div_two (3 / 5 : ℝ)
  have e : ∠ D A B = 2 * arctan (3 / 5) :=
    injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨by linarith, by linarith⟩ (by
      rw [cos_two_mul, cos_sq_arctan]; norm_num; linarith)
  exact ⟨by rw [e, k], by rw [e]; exact naloga2_b.2.1, by rw [e]; exact naloga2_b.2.2.1⟩
example := naloga2_kot_a (h := romb_obstaja)
example := romb_pravi_kot (hM := romb_obstaja.bd) (h := romb_obstaja.ab)
/-- Naloga 2 b): sosednja kota sta suplementarna, ∠ABC = 180° − ∠DAB ≈ 118,0725° ≈ 118,07°.
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-kot-b
besedilo: »Sosednja kota romba sta suplementarna: $\angle ABC = 180^\circ - \angle DAB \approx 118{,}0725^\circ \approx 118{,}07^\circ$.« -/
theorem naloga2_kot_b {A B C D M : P} (h : Romb A B C D M) :
    ∠ A B C = π - ∠ D A B ∧ |∠ A B C * 180 / π - 118.0725| < 0.00005 ∧ |∠ A B C * 180 / π - 118.07| < 0.005 := by
  obtain ⟨-, a, -, c, k⟩ := romb_osnova h; have l := law_cos A B C; have h34 : √(34:ℝ) * √34 = 34 := Real.mul_self_sqrt (by norm_num)
  rw [dist_comm C B, h.e, a, c, mul_assoc 2, h34] at l
  have a0 := arctan_pos.mpr (show (0:ℝ) < 3 / 5 by norm_num)
  have a1 := arctan_lt_pi_div_two (3 / 5 : ℝ)
  have d : ∠ D A B = 2 * arctan (3 / 5) := by rw [(naloga2_kot_a h).1, k]
  have e : ∠ A B C = π - 2 * arctan (3 / 5) :=
    injOn_cos ⟨angle_nonneg _ _ _, angle_le_pi _ _ _⟩ ⟨by linarith, by linarith⟩ (by
      rw [cos_pi_sub, cos_two_mul, cos_sq_arctan]; norm_num; linarith)
  have s : ∠ A B C * 180 / π = 180 - 2 * arctan (3 / 5) * 180 / π := by rw [e]; field_simp
  exact ⟨by rw [e, d], by rw [s]; exact naloga2_b.2.2.2.1, by rw [s]; exact naloga2_b.2.2.2.2⟩
example := naloga2_kot_b (h := romb_obstaja)
/-- Naloga 2 c): H je nožišče višine iz D na stranico AB; AHD je pravokotni trikotnik s hipotenuzo |AD| = √34, zato je v = |DH| = |AD|·sin ∠DAB ≈
5,14496 ≈ 5,14 (∠DAB ≈ 61,9275°).
trditev: MAT-SS-2/kotne-funkcije-v-pravokotnem-trikotniku#naloga2-visina
besedilo: »Višina iz oglišča $D$ na stranico $AB$, stranica $AD$ in del stranice $AB$ tvorijo pravokotni trikotnik s hipotenuzo $|AD| = \sqrt{34}\,\text{cm}$. Višina $v$ leži nasproti kota $\angle DAB$, zato $v = |AD| \cdot \sin \angle DAB = \sqrt{34}\,\text{cm} \cdot \sin 61{,}9275^\circ \approx 5{,}14496\,\text{cm} \approx 5{,}14\,\text{cm}$.« -/
theorem naloga2_visina {A B C D M H : P} (h : Romb A B C D M) (h1 : Sbtw ℝ A H B) (h2 : ∠ D H A = π / 2) :
    Prav A D H ∧ dist A D = √34 ∧ dist D H = dist A D * sin (∠ D A B) ∧ dist D H = √34 * sin (∠ D A B) ∧
    |∠ D A B * 180 / π - 61.9275| < 0.00005 ∧ |dist D H - 5.14496| < 0.000005 ∧ |dist D H - 5.14| < 0.005 := by
  obtain ⟨-, a, d, -, k⟩ := romb_osnova h; have q := (naloga2_kot_a h).1; rw [k] at q; have hs := naloga2_c.1
  have p : Prav A D H := ⟨h2, h1.left_ne, fun e => by
    rw [← e] at h1; have := h1.angle₂₁₃_eq_zero
    rw [q] at this; rw [this, sin_zero] at hs; norm_num at hs⟩
  have r : ∠ H A D = ∠ D A B := by
    obtain ⟨⟨t, ⟨t0, -⟩, rfl⟩, hne, -⟩ := h1; have t1 : 0 < t := lt_of_le_of_ne t0 fun h0 => hne (by rw [← h0]; simp)
    rw [angle_comm D A B, EuclideanGeometry.angle, AffineMap.lineMap_vsub_left, InnerProductGeometry.angle_smul_left_of_pos _ _ t1]
    rfl
  have e := (primer2_obrazec p).1; rw [r] at e
  have e' : dist D H = 30 / √34 := by rw [e, d, q, naloga2_c.2.1]
  exact ⟨p, d, e, by rw [e, d], (naloga2_kot_a h).2.1, by rw [e']; exact naloga2_c.2.2.1, by rw [e']; exact naloga2_c.2.2.2.1⟩
example := naloga2_visina (h := romb_obstaja) (H := -45 / 17 - 24 / 17 * Complex.I) (h1 := by
    obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, l, -⟩ := naloga2_romb
    have e : (-45 / 17 - 24 / 17 * Complex.I : ℂ) = AffineMap.lineMap (-5:ℂ) (-3 * Complex.I) (8 / 17 : ℝ) := by
      rw [AffineMap.lineMap_apply, l]; simp; ring
    rw [e, sbtw_lineMap_iff]
    exact ⟨by simp [Complex.ext_iff], by norm_num, by norm_num⟩) (h2 := by
    obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, -, l, -⟩ := naloga2_romb
    exact l)

end Evklid.Lekcije.MAT_SS_2.KotneFunkcijeVPravokotnemTrikotniku
