/-
vir: content/lessons/FIZ-SS-3/valovna-optika.md
sha256: 2a9b90da534494f9427e476e9551729cd9d474e3eecd2fff970e2f6ff3ed2453
Model: količine so realna števila v osnovnih enotah SI; nm, µm in mm so faktorji `nm`, `um`, `mm`, kot x stopinj je
`st x` = x·π/180. Svetloba je sinusno valovanje `val A lam s τ` = A·sin(2π(τ − s/λ)) (s dolžina poti, τ = νt čas v nihajnih
časih). Ojačitev pomeni, da vala v točki ves čas nihata enako, tema, da je vsota ves čas 0. Reža (Huygensovo načelo kot
predpostavka): vsota valov iz vseh točk reže širine b je integral, razlika poti točke na višini y je y·sin φ; iz tega je
izpeljan prvi temni pas. Zaslon je daleč (vzporedni poti); razmik pasov velja v približku majhnih kotov x = L·sin φ, kot v lekciji.
Polarizator prepusti komponento polja E·cos θ, jakost je sorazmerna s kvadratom polja; nepolarizirana svetloba je povprečje po
vseh smereh. Rešitve za kote so v območju od 0° do 90°. Pri zaokroženih vrednostih so dokazane meje na zapisana mesta.
Ni v Leanu: da je svetloba transverzalno valovanje in da polarizacija to dokazuje, uklon zvoka pri vratih, primerjava napovedi
žarkov s poskusom (prvi stolpci tabele), ostrina pasov mrežice, meja valovnih dolžin vidne svetlobe, smer polarizacije zaslona
(privzeta), barve zgoščenke, mehurčkov in lom, ločljivost kamere, risba, simulacija, Youngova zgodba.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.ValovnaOptika

open Real

/-! ## Enote in ocene kotnih funkcij -/

/-- Nanometer v metrih. -/
noncomputable def nm : ℝ := 0.000000001
/-- Mikrometer v metrih. -/
noncomputable def um : ℝ := 0.000001
/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 0.001
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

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
`q = θ·3,1415926536/180`.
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

/-- Med 0° in 90° večji sinus pomeni večji kot.
pomozno -/
theorem kot_med (x lo hi : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (hl : 0 ≤ lo) (hl' : lo ≤ 90) (hh : 0 ≤ hi) (hh' : hi ≤ 90)
    (h2 : sin (st lo) < sin (st x)) (h3 : sin (st x) < sin (st hi)) : lo < x ∧ x < hi := by
  have hp := pi_pos
  have m : ∀ y, 0 ≤ y → y ≤ 90 → st y ∈ Set.Icc (-(π / 2)) (π / 2) := fun y a b => by
    unfold st; constructor <;> nlinarith
  have a := (strictMonoOn_sin.lt_iff_lt (m _ hl hl') (m _ h0 h1)).1 h2
  have b := (strictMonoOn_sin.lt_iff_lt (m _ h0 h1) (m _ hh hh')).1 h3
  unfold st at a b
  constructor <;> nlinarith

/-- pomozno -/
theorem cos60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/
theorem cos90 : cos (st 90) = 0 := by rw [show st 90 = π / 2 by unfold st; ring, cos_pi_div_two]
/-- pomozno -/
theorem cos0 : cos (st 0) = 1 := by rw [show st 0 = 0 by unfold st; ring, cos_zero]

/-! ## Uklon na reži -/

/-- V smeri φ za režo širine b je tema: vsota valov iz vseh točk reže je ves čas nič. -/
def tema (lam b φ : ℝ) : Prop := ∀ τ : ℝ, ∫ y in (0 : ℝ)..b, sin (2 * π * (τ - y * sin φ / lam)) = 0

/-- pomozno -/
theorem tema_iff (lam b φ : ℝ) (hl : 0 < lam) (hb : 0 < b) (hs : 0 < sin φ) :
    tema lam b φ ↔ ∃ n : ℕ, 1 ≤ n ∧ sin φ = n * (lam / b) := by
  have hp := pi_pos
  set s := sin φ with hsd
  have hk : 2 * π * s / lam ≠ 0 := by positivity
  have I : ∀ τ : ℝ, ∫ y in (0 : ℝ)..b, sin (2 * π * (τ - y * s / lam)) =
      (cos (2 * π * τ - b * s / lam * (2 * π)) - cos (2 * π * τ)) / (2 * π * s / lam) := by
    intro τ
    have d : ∀ y ∈ Set.uIcc (0 : ℝ) b, HasDerivAt (fun y => cos (2 * π * (τ - y * s / lam)) / (2 * π * s / lam))
        (sin (2 * π * (τ - y * s / lam))) y := by
      intro y _
      have := ((((((hasDerivAt_id' y).mul_const s).div_const lam).const_sub τ).const_mul (2 * π)).cos).div_const
        (2 * π * s / lam)
      refine this.congr_deriv ?_
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (by
      apply Continuous.intervalIntegrable; fun_prop), ← sub_div]
    congr 3 <;> ring
  unfold tema
  rw [← hsd]
  simp only [I]
  constructor
  · intro h
    have h1 := (div_eq_zero_iff.1 (h 0)).resolve_right hk
    rw [mul_zero, cos_zero, zero_sub, cos_neg, sub_eq_zero] at h1
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h1
    have e : (n : ℝ) = b * s / lam := mul_right_cancel₀ (by positivity) hn
    have h0 : (0 : ℝ) < n := by rw [e]; positivity
    obtain ⟨N, rfl⟩ := Int.eq_ofNat_of_zero_le (Int.cast_pos.1 h0).le
    refine ⟨N, by have := Int.cast_pos.1 h0; omega, ?_⟩
    have e' : (N : ℝ) = b * s / lam := by simpa using e
    rw [e']; field_simp
  · rintro ⟨n, -, hn⟩ τ
    rw [show b * s / lam = n by rw [hn]; field_simp, cos_sub_nat_mul_two_pi, sub_self, zero_div]

/-- Prvi temni pas (λ ≤ b) je pri arcsin(λ/b).
pomozno -/
theorem prva_tema (lam b : ℝ) (hl : 0 < lam) (hlb : lam ≤ b) :
    IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} (arcsin (lam / b)) := by
  have hb : 0 < b := hl.trans_le hlb
  have h0 : 0 < lam / b := by positivity
  have h1 : lam / b ≤ 1 := (div_le_one hb).2 hlb
  have hs : sin (arcsin (lam / b)) = lam / b := sin_arcsin (by linarith) h1
  refine ⟨⟨arcsin_pos.2 h0, arcsin_le_pi_div_two _, ?_⟩, ?_⟩
  · rw [tema_iff _ _ _ hl hb (by rw [hs]; exact h0)]
    exact ⟨1, le_rfl, by rw [hs]; push_cast; ring⟩
  · rintro φ ⟨p0, p1, p2⟩
    have hsp : 0 < sin φ := sin_pos_of_pos_of_lt_pi p0 (by linarith [pi_pos])
    obtain ⟨n, n1, hn⟩ := (tema_iff _ _ _ hl hb hsp).1 p2
    have : (1 : ℝ) ≤ n := by exact_mod_cast n1
    rw [← arcsin_sin (by linarith) p1, hn]
    exact monotone_arcsin (by nlinarith)

/-- Razlaga 2: najmanjši kot φ₁, pri katerem se valovi iz cele reže izničijo, ima sinus λ/b (reža ni ožja od λ).
trditev: FIZ-SS-3/valovna-optika#uklon
besedilo: »$$\sin\varphi_1 = \frac{\lambda}{b}$$« -/
theorem uklon (lam b φ₁ : ℝ) (hl : 0 < lam) (hlb : lam ≤ b)
    (h : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} φ₁) : sin φ₁ = lam / b := by
  have hb : 0 < b := hl.trans_le hlb
  rw [h.unique (prva_tema lam b hl hlb)]
  exact sin_arcsin (by have : 0 < lam / b := by positivity
                       linarith) ((div_le_one hb).2 hlb)

example := uklon 1 2 _ one_pos (by norm_num) (prva_tema 1 2 one_pos (by norm_num))

/-- Razlaga 2: pogoj za obrazec: prvi temni pas med 0° in 90° obstaja natanko pri λ ≤ b.
trditev: FIZ-SS-3/valovna-optika#uklon-pogoj
besedilo: »Za $\lambda \le b$ velja enačba:« -/
theorem uklon_pogoj (lam b : ℝ) (hl : 0 < lam) (hb : 0 < b) :
    (∃ φ, IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} φ) ↔ lam ≤ b := by
  refine ⟨?_, fun h => ⟨_, prva_tema lam b hl h⟩⟩
  rintro ⟨φ, ⟨p0, p1, p2⟩, -⟩
  obtain ⟨n, n1, hn⟩ := (tema_iff _ _ _ hl hb (sin_pos_of_pos_of_lt_pi p0 (by linarith [pi_pos]))).1 p2
  have h1 : (1 : ℝ) ≤ n := by exact_mod_cast n1
  have h0 : 0 < lam / b := by positivity
  have h2 := sin_le_one φ
  exact (div_le_one hb).1 (by nlinarith)

example := uklon_pogoj 1 2 one_pos two_pos

/-- Razlaga 2: rdeč laser 650 nm in reža 0,1 mm.
trditev: FIZ-SS-3/valovna-optika#rdeci-laser-reza
besedilo: »$$\sin\varphi_1 = \frac{650\cdot10^{-9}\,\mathrm{m}}{0{,}1\cdot10^{-3}\,\mathrm{m}} = 0{,}0065$$« -/
theorem rdeci_laser_reza : 650 * nm / (0.1 * mm) = 0.0065 ∧ 650 * nm = 650 * 10 ^ (-9 : ℤ) ∧ 0.1 * mm = 0.1 * 10 ^ (-3 : ℤ) := by
  norm_num [nm, mm]

/-- Razlaga 2: na steni 2 m daleč je L sin φ₁ = 13 mm, prava lega L tan φ₁ se od tega razlikuje za manj kot 0,001 mm;
osrednji pas je širok 26 mm, 260-krat več od reže.
trditev: FIZ-SS-3/valovna-optika#sirina-pasu
besedilo: »prvi temni pas od sredine oddaljen za $x_1 \approx L \sin\varphi_1 = 13\,\mathrm{mm}$. Osrednji svetli pas je torej širok okoli $26\,\mathrm{mm}$, kar je $260$-krat več od reže.« -/
theorem sirina_pasu (φ : ℝ) (h0 : 0 < φ) (h1 : φ < π / 2) (h : sin φ = 650 * nm / (0.1 * mm)) :
    2 * sin φ = 13 * mm ∧ |2 * tan φ - 13 * mm| < 0.001 * mm ∧ 2 * (13 * mm) = 26 * mm ∧ 26 * mm / (0.1 * mm) = 260 := by
  have hs : sin φ = 0.0065 := by rw [h]; norm_num [nm, mm]
  have hc : 0 < cos φ := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have hq := sin_sq_add_cos_sq φ
  have hc1 : 0.9999 < cos φ := by rw [hs] at hq; nlinarith
  have hc2 : cos φ ≤ 1 := cos_le_one φ
  refine ⟨by rw [hs]; norm_num [mm], ?_, by ring, by norm_num [mm]⟩
  have e1 : 0.0065 ≤ tan φ := by rw [tan_eq_sin_div_cos, hs, le_div_iff₀ hc]; nlinarith
  have e2 : tan φ < 0.0065002 := by
    rw [hs] at hq
    have : 0.99997 < cos φ := by nlinarith
    rw [tan_eq_sin_div_cos, hs, div_lt_iff₀ hc]; nlinarith
  rw [abs_lt, mm]; constructor <;> linarith

example := sirina_pasu (arcsin 0.0065) (arcsin_pos.2 (by norm_num)) (arcsin_lt_pi_div_two.2 (by norm_num))
  (by rw [sin_arcsin] <;> norm_num [nm, mm])

/-- Razlaga (premisli): sin φ₁ = λ/b je obratno sorazmeren s širino reže: pol ožja reža da dvakratni sinus in pas 52 mm.
trditev: FIZ-SS-3/valovna-optika#pol-ozja-reza
besedilo: »Pas se razširi na dvakratno širino, okoli $52\,\mathrm{mm}$, ker je $\sin\varphi_1$ obratno sorazmeren z $b$.« -/
theorem pol_ozja_reza (lam b k : ℝ) : lam / (b / 2) = 2 * (lam / b) ∧ lam / (k * b) = 1 / k * (lam / b) ∧
    2 * (2 * (650 * nm / (0.05 * mm))) = 52 * mm ∧ 52 * mm = 2 * (26 * mm) := by
  refine ⟨by ring, by rw [div_mul_div_comm, one_mul], by norm_num [nm, mm], by ring⟩

/-- Razlaga (premisli): ožja reža (še vedno ne ožja od λ) da večji kot prvega temnega pasu, torej širši osrednji pas.
trditev: FIZ-SS-3/valovna-optika#ozja-reza-sirsi-pas
besedilo: »ožja reža da širši pas.« -/
theorem ozja_reza_sirsi_pas (lam b b' : ℝ) (hl : 0 < lam) (h1 : lam ≤ b') (h2 : b' < b) :
    arcsin (lam / b) < arcsin (lam / b') ∧ IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} (arcsin (lam / b)) ∧
      IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b' φ} (arcsin (lam / b')) := by
  have hb' : 0 < b' := hl.trans_le h1
  have hb : 0 < b := hb'.trans h2
  refine ⟨arcsin_lt_arcsin ?_ (by gcongr) ((div_le_one hb').2 h1), prva_tema _ _ hl (h1.trans h2.le), prva_tema _ _ hl h1⟩
  have : 0 < lam / b := by positivity
  linarith

example := ozja_reza_sirsi_pas 1 3 2 one_pos (by norm_num) (by norm_num)

/-! ## Interferenca -/

/-- Val z amplitudo A in valovno dolžino lam po poti s; τ je čas v nihajnih časih. -/
noncomputable def val (A lam s τ : ℝ) : ℝ := A * sin (2 * π * (τ - s / lam))

/-- pomozno -/
theorem val_zamik (A lam s D τ : ℝ) :
    val A lam (s + D) τ = A * sin (2 * π * (τ - s / lam) - D / lam * (2 * π)) := by
  rw [val]; congr 2; ring

/-- pomozno -/
theorem ojacitev_iff (A lam s D : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hD : 0 ≤ D) :
    (∀ τ, val A lam (s + D) τ = val A lam s τ) ↔ ∃ N : ℕ, D = N * lam := by
  constructor
  · intro h
    have h1 := h (s / lam + 1 / 4)
    rw [val_zamik, val, show 2 * π * (s / lam + 1 / 4 - s / lam) = π / 2 by ring, sin_pi_div_two_sub, sin_pi_div_two] at h1
    obtain ⟨n, hk⟩ := (cos_eq_one_iff _).1 (mul_left_cancel₀ hA h1)
    have e : (n : ℝ) = D / lam := mul_right_cancel₀ (by positivity) hk
    have h0 : (0 : ℝ) ≤ n := by rw [e]; positivity
    obtain ⟨N, rfl⟩ := Int.eq_ofNat_of_zero_le (by exact_mod_cast h0 : 0 ≤ n)
    exact ⟨N, by rw [← div_eq_iff hl.ne', ← e]; simp⟩
  · rintro ⟨N, hN⟩ τ
    rw [val_zamik, val, hN, mul_div_cancel_right₀ _ hl.ne', sin_sub_nat_mul_two_pi]

/-- pomozno -/
theorem oslabitev (A lam s τ : ℝ) (hl : 0 < lam) (N : ℕ) :
    val A lam s τ + val A lam (s + (N + 1 / 2) * lam) τ = 0 := by
  rw [val_zamik, val, mul_div_cancel_right₀ _ hl.ne',
    show ∀ x : ℝ, x - ((N : ℝ) + 1 / 2) * (2 * π) = x - N * (2 * π) - π by intro x; ring, sin_sub_pi, sin_sub_nat_mul_two_pi]
  ring

/-- Razlaga 3: reži na višinah h₁ in h₂ = h₁ − d; dolžina poti v smeri (cos φ, sin φ) do oddaljene točke (X, Y) je projekcija.
trditev: FIZ-SS-3/valovna-optika#razlika-poti
besedilo: »Razlika poti je $d\sin\varphi$.« -/
theorem razlika_poti (X Y h₁ d φ : ℝ) :
    (X * cos φ + (Y - (h₁ - d)) * sin φ) - (X * cos φ + (Y - h₁) * sin φ) = d * sin φ := by ring

/-- Razlaga 3: vala iz dveh rež se v smeri φ (0° do 90°) ojačita natanko pri d sin φ = Nλ, N = 0, 1, 2, …
trditev: FIZ-SS-3/valovna-optika#ojacitev
besedilo: »$$d \sin\varphi = N\lambda$$« -/
theorem ojacitev (A lam s d φ : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hd : 0 < d) (h0 : 0 ≤ φ) (h1 : φ ≤ π / 2) :
    (∀ τ, val A lam (s + d * sin φ) τ = val A lam s τ) ↔ ∃ N : ℕ, d * sin φ = N * lam :=
  ojacitev_iff A lam s _ hA hl (mul_nonneg hd.le (sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [pi_pos])))

example := ojacitev 1 1 0 2 (π / 6) one_ne_zero one_pos two_pos (by positivity) (by linarith [pi_pos])

/-- Razlaga 3: če je razlika poti za pol valovne dolžine večja od Nλ, je vsota ves čas nič.
trditev: FIZ-SS-3/valovna-optika#izniceni-pasovi
besedilo: »kjer se razlikujeta poti za pol valovne dolžine več, se vala izničita in je temno.« -/
theorem izniceni_pasovi (A lam s d φ τ : ℝ) (hl : 0 < lam) (N : ℕ) (h : d * sin φ = N * lam + lam / 2) :
    val A lam s τ + val A lam (s + d * sin φ) τ = 0 := by
  rw [h, show (N : ℝ) * lam + lam / 2 = (N + 1 / 2) * lam by ring]; exact oslabitev A lam s τ hl N

example := izniceni_pasovi 1 1 0 1 (π / 6) 0 one_pos 0 (by rw [sin_pi_div_six]; norm_num)

/-- Razlaga 3: v približku majhnih kotov je pas reda N pri x = L sin φ; sosednja pasova sta narazen λL/d pri vsakem redu.
trditev: FIZ-SS-3/valovna-optika#razmik-pasov
besedilo: »$$\Delta x = \frac{\lambda L}{d}$$« -/
theorem razmik_pasov (lam L d φ φ' : ℝ) (N : ℕ) (hd : 0 < d) (h : d * sin φ = N * lam)
    (h' : d * sin φ' = (N + 1 : ℕ) * lam) : L * sin φ' - L * sin φ = lam * L / d := by
  rw [eq_div_iff hd.ne']; push_cast at h'; linear_combination L * h' - L * h

example := razmik_pasov 1 5 2 0 (π / 6) 0 two_pos (by simp) (by rw [sin_pi_div_six]; norm_num)

/-- Smer ojačitve reda N obstaja natanko tedaj, ko je Nλ/d ≤ 1.
pomozno -/
theorem red_iff (lam d : ℝ) (hl : 0 < lam) (hd : 0 < d) (N : ℕ) :
    (∃ φ, 0 ≤ φ ∧ φ ≤ π / 2 ∧ d * sin φ = N * lam) ↔ N * lam / d ≤ 1 := by
  constructor
  · rintro ⟨φ, -, -, h⟩
    rw [← h, mul_div_cancel_left₀ _ hd.ne']; exact sin_le_one φ
  · intro h
    have h0 : 0 ≤ N * lam / d := by positivity
    refine ⟨arcsin (N * lam / d), arcsin_nonneg.2 h0, arcsin_le_pi_div_two _, ?_⟩
    rw [sin_arcsin (by linarith) h]; field_simp

/-- Množica redov, ki jih mrežica res pokaže. -/
def redi (lam d : ℝ) : Set ℕ := {N | ∃ φ, 0 ≤ φ ∧ φ ≤ π / 2 ∧ d * sin φ = N * lam}

/-- pomozno -/
theorem redi_do (lam d : ℝ) (hl : 0 < lam) (hd : 0 < d) (K : ℕ) (h1 : K * lam / d ≤ 1) (h2 : 1 < (K + 1) * lam / d) :
    redi lam d = Set.Iic K := by
  ext N
  change (∃ φ, _) ↔ N ≤ K
  rw [red_iff lam d hl hd]
  constructor
  · intro h
    by_contra hh
    have : (K : ℝ) + 1 ≤ N := by exact_mod_cast (by omega : K + 1 ≤ N)
    have : (K + 1) * lam / d ≤ N * lam / d := by gcongr
    linarith
  · intro h
    refine le_trans ?_ h1
    have : (N : ℝ) ≤ K := by exact_mod_cast h
    gcongr

/-- Razlaga 4: sinus je največ 1, zato je redov le končno mnogo: N ≤ d/λ.
trditev: FIZ-SS-3/valovna-optika#koncno-redov
besedilo: »Sinus ne more biti večji od $1$, zato je število redov omejeno.« -/
theorem koncno_redov (lam d : ℝ) (hl : 0 < lam) (hd : 0 < d) :
    (∀ φ, sin φ ≤ 1) ∧ (redi lam d).Finite ∧ ∀ N ∈ redi lam d, (N : ℝ) ≤ d / lam := by
  have h : ∀ N ∈ redi lam d, (N : ℝ) ≤ d / lam := by
    intro N hN
    have := (red_iff lam d hl hd N).1 hN
    rw [le_div_iff₀ hl]; exact (div_le_one hd).1 this
  refine ⟨sin_le_one, (Set.finite_Iic ⌊d / lam⌋₊).subset fun N hN => Nat.le_floor (h N hN), h⟩

example := (koncno_redov 1 2 one_pos two_pos).2.2 0 ⟨0, le_rfl, by positivity, by simp⟩

/-! ## Polarizacija -/

/-- Jakost je sorazmerna s kvadratom amplitude polja (k > 0). -/
noncomputable def jakost (k E : ℝ) : ℝ := k * E ^ 2

/-- Razlaga 5: iz nepolarizirane svetlobe (povprečje po vseh smereh α) polarizator v poljubnem položaju θ prepusti polovico.
trditev: FIZ-SS-3/valovna-optika#polovica-jakosti
besedilo: »Iz nepolarizirane svetlobe prepusti polovico jakosti, ne glede na to, kako ga zasučemo.« -/
theorem polovica_jakosti (k E θ : ℝ) :
    (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ))) / (2 * π) = jakost k E / 2 := by
  have hp := pi_pos
  have : ∫ α in (0 : ℝ)..(2 * π), cos (α - θ) ^ 2 = π := by
    rw [intervalIntegral.integral_comp_sub_right (fun x => cos x ^ 2), integral_cos_sq, sin_sub, cos_sub, zero_sub]
    simp
  simp only [jakost, mul_pow, ← mul_assoc]
  rw [intervalIntegral.integral_const_mul, this]; field_simp

/-- Razlaga 5 (Malusov zakon): polarizator prepusti komponento polja E cos θ, zato je jakost j₀ cos²θ.
trditev: FIZ-SS-3/valovna-optika#malus
besedilo: »$$j = j_0 \cos^2\theta$$« -/
theorem malus (k E θ j₀ j : ℝ) (h0 : j₀ = jakost k E) (h : j = jakost k (E * cos θ)) : j = j₀ * cos θ ^ 2 := by
  rw [h, h0, jakost, jakost]; ring

example := malus 1 2 0 _ _ rfl rfl

/-- Razlaga 5: pri 90° je kosinus 0 in prepuščena jakost 0.
trditev: FIZ-SS-3/valovna-optika#pravokotna-polarizatorja
besedilo: »Pri $\theta = 90^\circ$ je $\cos\theta = 0$ in svetloba ne pride skozi.« -/
theorem pravokotna_polarizatorja (k E : ℝ) : cos (st 90) = 0 ∧ jakost k (E * cos (st 90)) = 0 := by
  rw [cos90, jakost]; norm_num

/-- Razlaga (premisli): vzporedna lega prepusti vse, pravokotna nič.
trditev: FIZ-SS-3/valovna-optika#zaslon-in-ocala
besedilo: »Pri enem položaju je vzporedna s prepustno smerjo očal ($\cos^2 0^\circ = 1$), po zasuku za $90^\circ$ pa pravokotna ($\cos^2 90^\circ = 0$).« -/
theorem zaslon_in_ocala (j₀ : ℝ) : cos (st 0) ^ 2 = 1 ∧ cos (st 90) ^ 2 = 0 ∧ j₀ * cos (st 0) ^ 2 = j₀ ∧
    j₀ * cos (st 90) ^ 2 = 0 := by
  rw [cos0, cos90]; norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: razmik med lego pasu N + 1 in lego pasu N na zaslonu (x = L sin φ).
trditev: FIZ-SS-3/valovna-optika#primer1-obrazec
besedilo: »$\Delta x = \dfrac{\lambda L}{d}$« -/
theorem primer1_obrazec (lam L d : ℝ) (N : ℕ) : L * ((N + 1 : ℕ) * lam / d) - L * (N * lam / d) = lam * L / d := by
  push_cast; ring

/-- Primer 1, korak 2: razmik pasov 0,0052 m.
trditev: FIZ-SS-3/valovna-optika#primer1-razmik
besedilo: »$\Delta x = \dfrac{650\cdot10^{-9}\,\mathrm{m} \cdot 2{,}0\,\mathrm{m}}{0{,}25\cdot10^{-3}\,\mathrm{m}} = 0{,}0052\,\mathrm{m}$.« -/
theorem primer1_razmik (φ φ' : ℝ) (N : ℕ) (h : 0.25 * mm * sin φ = N * (650 * nm))
    (h' : 0.25 * mm * sin φ' = (N + 1 : ℕ) * (650 * nm)) :
    2.0 * sin φ' - 2.0 * sin φ = 650 * nm * 2.0 / (0.25 * mm) ∧ 650 * nm * 2.0 / (0.25 * mm) = 0.0052 :=
  ⟨razmik_pasov _ _ _ _ _ N (by norm_num [mm]) h h', by norm_num [mm, nm]⟩

example := primer1_razmik 0 (arcsin 0.0026) 0 (by simp) (by rw [sin_arcsin] <;> norm_num [nm, mm])

/-- Primer 1, odgovor: 0,0052 m je 5,2 mm.
trditev: FIZ-SS-3/valovna-optika#primer1-odgovor
besedilo: »svetli pasovi so razmaknjeni za $5{,}2\,\mathrm{mm}$« -/
theorem primer1_odgovor : 650 * nm * 2.0 / (0.25 * mm) = 5.2 * mm := by norm_num [mm, nm]

/-- Primer 2: enačba mrežice, izražena s sinusom (d > 0).
trditev: FIZ-SS-3/valovna-optika#mrezica-sinus
besedilo: »$d \sin\varphi = N\lambda$, torej $\sin\varphi_N = \dfrac{N\lambda}{d}$« -/
theorem mrezica_sinus (lam d φ : ℝ) (N : ℕ) (hd : 0 < d) : d * sin φ = N * lam ↔ sin φ = N * lam / d := by
  rw [eq_div_iff hd.ne', mul_comm]

example := mrezica_sinus 1 2 0 0 two_pos

/-- Primer 2, korak 1: prvi red pri zgoščenki: sinus 0,406 (na tisočinko), kot 24,0° (na desetinko).
trditev: FIZ-SS-3/valovna-optika#zgoscenka-prvi-red
besedilo: »Za $N = 1$: $\sin\varphi_1 = \dfrac{0{,}65\,\mathrm{\mu m}}{1{,}6\,\mathrm{\mu m}} \approx 0{,}406$, torej $\varphi_1 \approx 24{,}0^\circ$.« -/
theorem zgoscenka_prvi_red (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (h : 1.6 * um * sin (st x) = (1 : ℕ) * (650 * nm)) :
    sin (st x) = 0.65 * um / (1.6 * um) ∧ |sin (st x) - 0.406| < 0.0005 ∧ |x - 24.0| < 0.05 := by
  have e : sin (st x) = 0.40625 := by
    rw [mrezica_sinus _ _ _ _ (by norm_num [um])] at h; rw [h]; norm_num [um, nm]
  have a := sin_meja 23.95 0 0.4062 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := sin_meja 24.05 0.4063 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := kot_med x 23.95 24.05 h0 h1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [e]; unfold st; linarith [a.2]) (by rw [e]; unfold st; linarith [b.1])
  refine ⟨by rw [e]; norm_num [um], by rw [e, abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

/-- Kot v stopinjah z danim sinusom.
pomozno -/
theorem kot_obstaja (s : ℝ) (h0 : 0 ≤ s) (h1 : s ≤ 1) : ∃ x, 0 ≤ x ∧ x ≤ 90 ∧ sin (st x) = s := by
  have hp := pi_pos
  have a := arcsin_nonneg.2 h0
  have b := arcsin_le_pi_div_two s
  refine ⟨arcsin s * 180 / π, by positivity, by rw [div_le_iff₀ hp]; linarith, ?_⟩
  rw [show st (arcsin s * 180 / π) = arcsin s by unfold st; field_simp, sin_arcsin (by linarith) h1]

example : ∃ x : ℝ, |x - 24.0| < 0.05 := by
  obtain ⟨x, h0, h1, h⟩ := kot_obstaja 0.40625 (by norm_num) (by norm_num)
  exact ⟨x, (zgoscenka_prvi_red x h0 h1 (by rw [h]; norm_num [um, nm])).2.2⟩

/-- Primer 2, korak 2: drugi red: sinus natanko 0,8125, kot 54,3° (na desetinko).
trditev: FIZ-SS-3/valovna-optika#zgoscenka-drugi-red
besedilo: »Za $N = 2$: $\sin\varphi_2 = \dfrac{1{,}30\,\mathrm{\mu m}}{1{,}6\,\mathrm{\mu m}} = 0{,}8125$, torej $\varphi_2 \approx 54{,}3^\circ$.« -/
theorem zgoscenka_drugi_red (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (h : 1.6 * um * sin (st x) = (2 : ℕ) * (650 * nm)) :
    sin (st x) = 1.30 * um / (1.6 * um) ∧ sin (st x) = 0.8125 ∧ |x - 54.3| < 0.05 := by
  have e : sin (st x) = 0.8125 := by
    rw [mrezica_sinus _ _ _ _ (by norm_num [um])] at h; rw [h]; norm_num [um, nm]
  have a := sin_meja 54.25 0 0.8124 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := sin_meja 54.35 0.81255 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := kot_med x 54.25 54.35 h0 h1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [e]; unfold st; linarith [a.2]) (by rw [e]; unfold st; linarith [b.1])
  refine ⟨by rw [e]; norm_num [um], e, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example : ∃ x : ℝ, |x - 54.3| < 0.05 := by
  obtain ⟨x, h0, h1, h⟩ := kot_obstaja 0.8125 (by norm_num) (by norm_num)
  exact ⟨x, (zgoscenka_drugi_red x h0 h1 (by rw [h]; norm_num [um, nm])).2.2⟩

/-- Primer 2, korak 3: tretji red bi zahteval sinus 1,22 (na stotinko), zato ga ni.
trditev: FIZ-SS-3/valovna-optika#zgoscenka-tretji-red
besedilo: »Za $N = 3$ bi bil $\sin\varphi_3 \approx 1{,}22$. Sinus ne more biti večji od $1$, zato tretjega reda ni.« -/
theorem zgoscenka_tretji_red : |(3 : ℕ) * (650 * nm) / (1.6 * um) - 1.22| < 0.005 ∧ (∀ φ, sin φ ≤ 1) ∧
    ¬∃ φ, 1.6 * um * sin φ = (3 : ℕ) * (650 * nm) := by
  refine ⟨by rw [abs_lt]; norm_num [nm, um], sin_le_one, ?_⟩
  rintro ⟨φ, h⟩
  rw [mrezica_sinus _ _ _ _ (by norm_num [um])] at h
  have := sin_le_one φ
  rw [h] at this; norm_num [nm, um] at this

/-- Primer 2, odgovor: na vsako stran od osrednje sta natanko dva reda, 1 in 2.
trditev: FIZ-SS-3/valovna-optika#zgoscenka-odgovor
besedilo: »na vsako stran od osrednje vidimo po dve.« -/
theorem zgoscenka_odgovor : {N ∈ redi (650 * nm) (1.6 * um) | 1 ≤ N} = {1, 2} := by
  rw [redi_do _ _ (by norm_num [nm]) (by norm_num [um]) 2 (by norm_num [nm, um]) (by norm_num [nm, um])]
  ext N; change N ≤ 2 ∧ 1 ≤ N ↔ N = 1 ∨ N = 2; omega

/-- Primer 3: Malusov zakon, izražen s cos²θ (j₀ > 0).
trditev: FIZ-SS-3/valovna-optika#telefon-obrazec
besedilo: »$j = j_0 \cos^2\theta$, torej $\cos^2\theta = \dfrac{j}{j_0}$« -/
theorem telefon_obrazec (j j₀ θ : ℝ) (h : 0 < j₀) : j = j₀ * cos θ ^ 2 ↔ cos θ ^ 2 = j / j₀ := by
  rw [eq_div_iff h.ne', mul_comm, eq_comm]

example := telefon_obrazec 1 1 0 one_pos

/-- Primer 3, korak 2: četrtina jakosti da cos²θ = 0,25.
trditev: FIZ-SS-3/valovna-optika#telefon-cetrtina
besedilo: »Delimo z $j_0$: $\cos^2\theta = 0{,}25$.« -/
theorem telefon_cetrtina (j₀ θ : ℝ) (h : 0 < j₀) : 0.25 * j₀ = j₀ * cos θ ^ 2 ↔ cos θ ^ 2 = 0.25 := by
  rw [telefon_obrazec _ _ _ h, mul_div_cancel_right₀ _ h.ne']

example := telefon_cetrtina 1 0 one_pos

/-- Primer 3 (premisli): med 0° in 90° da cos²θ = 0,25 natanko kot 60°; pri 90° je prepuščena jakost nič.
trditev: FIZ-SS-3/valovna-optika#telefon-kot
besedilo: »$\cos\theta = \sqrt{0{,}25} = 0{,}5$, zato je $\theta = 60^\circ$. Pri zasuku za $60^\circ$ vidiš četrtino jakosti, pri $90^\circ$ skoraj nič.« -/
theorem telefon_kot (x j₀ : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) :
    (cos (st x) ^ 2 = 0.25 ↔ x = 60) ∧ √0.25 = 0.5 ∧ cos (st 60) = 0.5 ∧ j₀ * cos (st 60) ^ 2 = j₀ / 4 ∧
      j₀ * cos (st 90) ^ 2 = 0 := by
  have hp := pi_pos
  refine ⟨⟨fun h => ?_, fun h => by rw [h, cos60]; norm_num⟩, ?_, by rw [cos60]; norm_num, by rw [cos60]; ring,
    by rw [cos90]; ring⟩
  · have hc : 0 ≤ cos (st x) := cos_nonneg_of_mem_Icc ⟨by unfold st; nlinarith, by unfold st; nlinarith⟩
    have e : cos (st x) = cos (st 60) := by rw [cos60]; nlinarith
    have := injOn_cos ⟨by unfold st; positivity, by unfold st; nlinarith⟩ ⟨by unfold st; positivity, by unfold st; nlinarith⟩ e
    unfold st at this
    exact mul_right_cancel₀ hp.ne' (by linarith)
  · rw [show (0.25 : ℝ) = 0.5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := telefon_kot 60 1 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogosta napaka: manjši b pomeni večji λ/b in večji kot prvega temnega pasu.
trditev: FIZ-SS-3/valovna-optika#napaka-ozja-reza
besedilo: »$\sin\varphi_1 = \dfrac{\lambda}{b}$, zato manjši $b$ pomeni širši osrednji pas.« -/
theorem napaka_ozja_reza (lam b b' φ φ' : ℝ) (hl : 0 < lam) (h1 : lam ≤ b') (h2 : b' < b)
    (h : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} φ) (h' : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b' φ} φ') :
    sin φ = lam / b ∧ φ < φ' := by
  refine ⟨uklon _ _ _ hl (h1.trans h2.le) h, ?_⟩
  have := ozja_reza_sirsi_pas lam b b' hl h1 h2
  rw [h.unique this.2.1, h'.unique this.2.2]; exact this.1

example := napaka_ozja_reza 1 3 2 _ _ one_pos (by norm_num) (by norm_num) (prva_tema 1 3 one_pos (by norm_num))
  (prva_tema 1 2 one_pos (by norm_num))

/-- Pogosta napaka: vsota nihanj z jakostjo j in faznim zamikom δ ima jakost j((1 + cos δ)² + sin²δ); povprečje po vseh zamikih
je natanko 2j, torej toliko, kot dasta vala skupaj.
trditev: FIZ-SS-3/valovna-optika#energija-prerazporedi
besedilo: »Energija se ne izgubi, le prerazporedi: kolikor je manjka v temnih pasovih, je je več v svetlih.« -/
theorem energija_prerazporedi (j : ℝ) :
    (∫ δ in (0 : ℝ)..(2 * π), j * ((1 + cos δ) ^ 2 + sin δ ^ 2)) / (2 * π) = j + j := by
  have hp := pi_pos
  have : ∀ δ : ℝ, j * ((1 + cos δ) ^ 2 + sin δ ^ 2) = 2 * j * (1 + cos δ) := by
    intro δ; linear_combination j * sin_sq_add_cos_sq δ
  simp only [this]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_add (by simp) (by
    apply Continuous.intervalIntegrable; fun_prop), integral_cos]
  simp; field_simp; ring

/-- Pogosta napaka: bližji reži (manjši d) dasta večji razmik pasov.
trditev: FIZ-SS-3/valovna-optika#blizji-rezi
besedilo: »$\Delta x = \dfrac{\lambda L}{d}$, zato bližji reži dasta **bolj razmaknjene** pasove.« -/
theorem blizji_rezi (lam L d d' : ℝ) (hl : 0 < lam) (hL : 0 < L) (hd : 0 < d') (h : d' < d) :
    lam * L / d < lam * L / d' := by gcongr

example := blizji_rezi 1 1 2 1 one_pos one_pos one_pos (by norm_num)

/-- Pogosta napaka: red N obstaja natanko tedaj, ko je Nλ/d največ 1.
trditev: FIZ-SS-3/valovna-optika#preveri-red
besedilo: »Vsak red preveri: $\dfrac{N\lambda}{d}$ mora biti največ $1$.« -/
theorem preveri_red (lam d : ℝ) (hl : 0 < lam) (hd : 0 < d) (N : ℕ) : N ∈ redi lam d ↔ N * lam / d ≤ 1 :=
  red_iff lam d hl hd N

example := preveri_red 1 2 one_pos two_pos 1

/-- Pogosta napaka: prepuščena polovica nepolarizirane svetlobe je pri vseh položajih θ in θ' enaka.
trditev: FIZ-SS-3/valovna-optika#en-polarizator
besedilo: »Nepolarizirana svetloba nima izbrane smeri, zato en polarizator v vsakem položaju prepusti polovico.« -/
theorem en_polarizator (k E θ θ' : ℝ) :
    (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ))) / (2 * π) = jakost k E / 2 ∧
      (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ))) = ∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ')) := by
  have a := polovica_jakosti k E θ
  have b := polovica_jakosti k E θ'
  have hp := pi_pos
  exact ⟨a, (div_left_inj₀ (by positivity)).1 (a.trans b.symm)⟩

/-! ## Povzetek in drugače -/

/-- Povzetek: prvi temni pas reže in vpliv širine.
trditev: FIZ-SS-3/valovna-optika#povzetek-uklon
besedilo: »Prvi temni pas reže: $\sin\varphi_1 = \dfrac{\lambda}{b}$; ožja reža da širši pas.« -/
theorem povzetek_uklon (lam b b' φ φ' : ℝ) (hl : 0 < lam) (h1 : lam ≤ b') (h2 : b' < b)
    (h : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} φ) (h' : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b' φ} φ') :
    sin φ = lam / b ∧ sin φ' = lam / b' ∧ φ < φ' :=
  ⟨uklon _ _ _ hl (h1.trans h2.le) h, uklon _ _ _ hl h1 h', (napaka_ozja_reza _ _ _ _ _ hl h1 h2 h h').2⟩

example := povzetek_uklon 1 3 2 _ _ one_pos (by norm_num) (by norm_num) (prva_tema 1 3 one_pos (by norm_num))
  (prva_tema 1 2 one_pos (by norm_num))

/-- Povzetek: ojačitve pri d sin φ = Nλ, razmik λL/d, daljša valovna dolžina (rdeča) da večji razmik.
trditev: FIZ-SS-3/valovna-optika#povzetek-interferenca
besedilo: »ojačitve pri $d\sin\varphi = N\lambda$; razmik pasov $\Delta x = \dfrac{\lambda L}{d}$. Rdeča svetloba da bolj razmaknjene pasove kot modra.« -/
theorem povzetek_interferenca (A lam lam' s d L φ : ℝ) (N : ℕ) (hA : A ≠ 0) (hl : 0 < lam) (hd : 0 < d) (hL : 0 < L)
    (h0 : 0 ≤ φ) (h1 : φ ≤ π / 2) (hr : lam < lam') :
    ((∀ τ, val A lam (s + d * sin φ) τ = val A lam s τ) ↔ ∃ N : ℕ, d * sin φ = N * lam) ∧
      L * ((N + 1 : ℕ) * lam / d) - L * (N * lam / d) = lam * L / d ∧ lam * L / d < lam' * L / d := by
  refine ⟨ojacitev A lam s d φ hA hl hd h0 h1, by push_cast; ring, by gcongr⟩

example := povzetek_interferenca 1 1 2 0 2 1 (π / 6) 1 one_ne_zero one_pos two_pos one_pos (by positivity)
  (by linarith [pi_pos]) (by norm_num)

/-- Povzetek: pogoj za red N.
trditev: FIZ-SS-3/valovna-optika#povzetek-redi
besedilo: »Število redov omejuje pogoj $\dfrac{N\lambda}{d} \le 1$.« -/
theorem povzetek_redi (lam d : ℝ) (hl : 0 < lam) (hd : 0 < d) (N : ℕ) : N ∈ redi lam d ↔ N * lam / d ≤ 1 :=
  red_iff lam d hl hd N

example := povzetek_redi 1 2 one_pos two_pos 1

/-- Povzetek: polovica nepolarizirane in Malusov zakon za polarizirano svetlobo.
trditev: FIZ-SS-3/valovna-optika#povzetek-polarizacija
besedilo: »Polarizator prepusti polovico nepolarizirane svetlobe; za polarizirano velja $j = j_0 \cos^2\theta$.« -/
theorem povzetek_polarizacija (k E θ : ℝ) :
    (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ))) / (2 * π) = jakost k E / 2 ∧
      jakost k (E * cos θ) = jakost k E * cos θ ^ 2 := ⟨polovica_jakosti k E θ, malus k E θ _ _ rfl rfl⟩

/-- Na sliki: pri redu N = 0 (φ = 0) sta poti enaki, pri redu 2 se razlikujeta za 2λ; pri pol valovne dolžine razlike je tema.
trditev: FIZ-SS-3/valovna-optika#poti-na-sliki
besedilo: »Na sredini sta poti enaki ($N = 0$), pri pasu $N = 2$ pa se razlikujeta za dve valovni dolžini. Kjer bi se razlikovali za pol valovne dolžine, se vrh in dolina izničita in je temno.« -/
theorem poti_na_sliki (A lam s d φ τ : ℝ) (hl : 0 < lam) (h : d * sin φ = (2 : ℕ) * lam) :
    d * sin 0 = 0 ∧ (s + d * sin φ) - s = 2 * lam ∧ val A lam s τ + val A lam (s + lam / 2) τ = 0 := by
  refine ⟨by simp, by rw [h]; push_cast; ring, ?_⟩
  have := oslabitev A lam s τ hl 0
  rwa [show ((0 : ℕ) + 1 / 2 : ℝ) * lam = lam / 2 by push_cast; ring] at this

example := poti_na_sliki 1 1 0 4 (π / 6) 0 one_pos (by rw [sin_pi_div_six]; norm_num)

/-! ## Preveri se -/

/-- Kviz 1: ožja reža da širši pas.
trditev: FIZ-SS-3/valovna-optika#kviz-ozja-reza
besedilo: »Pri valovanju je $\sin\varphi_1 = \dfrac{\lambda}{b}$, zato ožja reža da širši pas.« -/
theorem kviz_ozja_reza (lam b b' φ φ' : ℝ) (hl : 0 < lam) (h1 : lam ≤ b') (h2 : b' < b)
    (h : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b φ} φ) (h' : IsLeast {φ | 0 < φ ∧ φ ≤ π / 2 ∧ tema lam b' φ} φ') :
    sin φ = lam / b ∧ φ < φ' := napaka_ozja_reza _ _ _ _ _ hl h1 h2 h h'

example := kviz_ozja_reza 1 3 2 _ _ one_pos (by norm_num) (by norm_num) (prva_tema 1 3 one_pos (by norm_num))
  (prva_tema 1 2 one_pos (by norm_num))

/-- Kviz 2: brez pretvorbe milimetrov dobiš število, ki je 3,9 mikrometra; pravi razmik je tisočkrat večji.
trditev: FIZ-SS-3/valovna-optika#zelena-brez-pretvorbe
besedilo: »Tak rezultat dobiš, če razmik rež vstaviš v milimetrih, valovno dolžino pa v metrih. Vse dolžine pretvori v metre.« -/
theorem zelena_brez_pretvorbe : 520 * nm * 1.5 / 0.20 = 3.9 * um ∧ 520 * nm * 1.5 / (0.20 * mm) = 1000 * (3.9 * um) := by
  norm_num [nm, mm, um]

/-- Kviz 2: 1,95 mm je razdalja do temnega pasu (d sin φ = λ/2), med svetlima pasovoma je dvakrat toliko.
trditev: FIZ-SS-3/valovna-optika#zelena-temni-pas
besedilo: »To je razdalja od svetlega do sosednjega temnega pasu. Med svetlima pasovoma je dvakrat toliko.« -/
theorem zelena_temni_pas (φ : ℝ) (h : 0.20 * mm * sin φ = 520 * nm / 2) :
    1.5 * sin φ = 1.95 * mm ∧ 520 * nm * 1.5 / (0.20 * mm) = 2 * (1.95 * mm) := by
  constructor
  · unfold mm nm at *; linarith
  · norm_num [nm, mm]

example := zelena_temni_pas (arcsin 0.0013) (by rw [sin_arcsin] <;> norm_num [nm, mm])

/-- Kviz 2: razmik pasov zelene svetlobe je natanko 3,9 mm.
trditev: FIZ-SS-3/valovna-optika#zelena
besedilo: »$\Delta x = \dfrac{\lambda L}{d} = \dfrac{520\cdot10^{-9}\,\mathrm{m} \cdot 1{,}5\,\mathrm{m}}{0{,}20\cdot10^{-3}\,\mathrm{m}} = 3{,}9\,\mathrm{mm}$.« -/
theorem zelena (φ φ' : ℝ) (N : ℕ) (h : 0.20 * mm * sin φ = N * (520 * nm))
    (h' : 0.20 * mm * sin φ' = (N + 1 : ℕ) * (520 * nm)) :
    1.5 * sin φ' - 1.5 * sin φ = 520 * nm * 1.5 / (0.20 * mm) ∧ 520 * nm * 1.5 / (0.20 * mm) = 3.9 * mm :=
  ⟨razmik_pasov _ _ _ _ _ N (by norm_num [mm]) h h', by norm_num [mm, nm]⟩

example := zelena 0 (arcsin 0.0026) 0 (by simp) (by rw [sin_arcsin] <;> norm_num [nm, mm])

/-- Kviz 3: 500 rež na milimeter: razmik 2,0 µm.
trditev: FIZ-SS-3/valovna-optika#mrezica-petsto
besedilo: »Pri $500$ režah na milimeter je razmik res $\dfrac{1}{500}\,\mathrm{mm} = 2{,}0\,\mathrm{\mu m}$.« -/
theorem mrezica_petsto (d : ℝ) (h : 500 * d = 1 * mm) : d = 1 / 500 * mm ∧ d = 2.0 * um := by
  unfold mm um at *; constructor <;> linarith

example := mrezica_petsto (2 * um) (by norm_num [um, mm])

/-- Kviz 3: sinus prvega reda.
trditev: FIZ-SS-3/valovna-optika#mrezica-prvi-red
besedilo: »$\dfrac{0{,}6\,\mathrm{\mu m}}{2{,}0\,\mathrm{\mu m}} = 0{,}30$ je pravilno.« -/
theorem mrezica_prvi_red : 0.6 * um / (2.0 * um) = 0.30 ∧ 600 * nm = 0.6 * um := by norm_num [um, nm]

/-- Kviz 3: noben kot nima sinusa 1,2; red s sinusom nad 1 ne obstaja.
trditev: FIZ-SS-3/valovna-optika#sinus-najvec-ena
besedilo: »Sinus kota ne more biti $1{,}2$; red, ki da $\sin\varphi > 1$, ne obstaja.« -/
theorem sinus_najvec_ena : (¬∃ φ : ℝ, sin φ = 1.2) ∧ ∀ lam d : ℝ, 0 < lam → 0 < d → ∀ N : ℕ, 1 < N * lam / d → N ∉ redi lam d := by
  refine ⟨?_, fun lam d hl hd N h hN => ?_⟩
  · rintro ⟨φ, h⟩; have := sin_le_one φ; rw [h] at this; norm_num at this
  · exact absurd ((red_iff lam d hl hd N).1 hN) (not_le.2 h)

example := sinus_najvec_ena.2 1 1 one_pos one_pos 2 (by norm_num)

/-- Kviz 3: četrtega reda ni (1,2 > 1), pri tretjem je sinus 0,90; na vsako stran so natanko redi 1, 2, 3.
trditev: FIZ-SS-3/valovna-optika#mrezica-trije-redi
besedilo: »Ker je $\sin\varphi_4 = 1{,}2 > 1$, četrtega reda ni. Pri $N = 3$ je $\sin\varphi_3 = 0{,}90$, zato vidimo po tri ojačitve na vsako stran.« -/
theorem mrezica_trije_redi : (4 : ℕ) * (600 * nm) / (2.0 * um) = 1.2 ∧ 4 ∉ redi (600 * nm) (2.0 * um) ∧
    (3 : ℕ) * (600 * nm) / (2.0 * um) = 0.90 ∧ {N ∈ redi (600 * nm) (2.0 * um) | 1 ≤ N} = {1, 2, 3} := by
  have e := redi_do (600 * nm) (2.0 * um) (by norm_num [nm]) (by norm_num [um]) 3 (by norm_num [nm, um]) (by norm_num [nm, um])
  refine ⟨by norm_num [nm, um], by rw [e]; simp, by norm_num [nm, um], ?_⟩
  rw [e]; ext N; change N ≤ 3 ∧ 1 ≤ N ↔ N = 1 ∨ N = 2 ∨ N = 3; omega

/-- Kviz 4: razmik je sorazmeren z valovno dolžino.
trditev: FIZ-SS-3/valovna-optika#razmik-sorazmeren
besedilo: »Razmik je sorazmeren z valovno dolžino« -/
theorem razmik_sorazmeren (lam L d k : ℝ) : k * lam * L / d = k * (lam * L / d) := by ring

/-- Kviz 4: pri istih režah je razmik odvisen od λ: različni valovni dolžini dasta različna razmika.
trditev: FIZ-SS-3/valovna-optika#razmik-odvisen
besedilo: »Reži sta enaki, valovna dolžina pa ne. V $\Delta x = \dfrac{\lambda L}{d}$ nastopa tudi $\lambda$.« -/
theorem razmik_odvisen (lam lam' L d : ℝ) (hL : 0 < L) (hd : 0 < d) (h : lam ≠ lam') : lam * L / d ≠ lam' * L / d := by
  intro e; field_simp at e; exact h e

example := razmik_odvisen 1 2 1 1 one_pos one_pos (by norm_num)

/-- Kviz 4: daljša valovna dolžina rdeče svetlobe da večji razmik.
trditev: FIZ-SS-3/valovna-optika#rdeca-vecji-razmik
besedilo: »Rdeča svetloba ima daljšo valovno dolžino, zato je $\Delta x = \dfrac{\lambda L}{d}$ večji.« -/
theorem rdeca_vecji_razmik (lam lam' L d : ℝ) (hL : 0 < L) (hd : 0 < d) (h : lam < lam') :
    lam * L / d < lam' * L / d := by gcongr

example := rdeca_vecji_razmik 1 2 1 1 one_pos one_pos (by norm_num)

/-- Kviz 5: polovica velja za nepolarizirano svetlobo, skozi drugi polarizator pride j₀ cos²θ.
trditev: FIZ-SS-3/valovna-optika#drugi-polarizator
besedilo: »Polovico prepusti le iz nepolarizirane svetlobe. Kaj pride skozi drugi polarizator, je odvisno od kota: $j = j_0 \cos^2\theta$.« -/
theorem drugi_polarizator (k E θ : ℝ) :
    (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ))) / (2 * π) = jakost k E / 2 ∧
      jakost k (E * cos θ) = jakost k E * cos θ ^ 2 := ⟨polovica_jakosti k E θ, malus k E θ _ _ rfl rfl⟩

/-- Kviz 5: pri 90° ne pride skozi nič.
trditev: FIZ-SS-3/valovna-optika#kviz-devetdeset
besedilo: »Pri $\theta = 90^\circ$ je $\cos^2\theta = 0$, zato skozi očala pride skoraj nič svetlobe.« -/
theorem kviz_devetdeset (j₀ : ℝ) : cos (st 90) ^ 2 = 0 ∧ j₀ * cos (st 90) ^ 2 = 0 := by rw [cos90]; norm_num

/-- Kviz 6: d/λ je 3,85 (na stotinko); največje celo N z Nλ/d ≤ 1 je 3.
trditev: FIZ-SS-3/valovna-optika#najvisji-red-celo
besedilo: »Red ojačitve je celo število. Vzemi največje celo $N$, pri katerem je $\dfrac{N\lambda}{d} \le 1$.« -/
theorem najvisji_red_celo : |2.5 * um / (650 * nm) - 3.85| < 0.005 ∧
    IsGreatest {N : ℕ | N * (650 * nm) / (2.5 * um) ≤ 1} 3 := by
  refine ⟨by rw [abs_lt]; norm_num [um, nm], by change ((3 : ℕ) : ℝ) * _ / _ ≤ 1; norm_num [um, nm], fun N hN => ?_⟩
  have h : (N : ℝ) * (650 * nm) / (2.5 * um) ≤ 1 := hN
  have : (N : ℝ) < 4 := by norm_num [um, nm] at h; linarith
  have : N < 4 := by exact_mod_cast this
  omega

/-- Kviz 6: pri N = 4 bi bil sinus natanko 1,04 > 1.
trditev: FIZ-SS-3/valovna-optika#ni-cetrtega-reda
besedilo: »Pri $N = 4$ bi bil $\sin\varphi = 1{,}04 > 1$, zato četrtega reda ni.« -/
theorem ni_cetrtega_reda : (4 : ℕ) * (650 * nm) / (2.5 * um) = 1.04 ∧ 4 ∉ redi (650 * nm) (2.5 * um) := by
  have e : (4 : ℕ) * (650 * nm) / (2.5 * um) = 1.04 := by norm_num [nm, um]
  exact ⟨e, sinus_najvec_ena.2 _ _ (by norm_num [nm]) (by norm_num [um]) 4 (by rw [e]; norm_num)⟩

/-- Kviz 6: 400 rež na milimeter: d = 2,5 µm, N ≤ 3,85 (na stotinko), najvišji red 3.
trditev: FIZ-SS-3/valovna-optika#najvisji-red
besedilo: »$d = \dfrac{1\,\mathrm{mm}}{400} = 2{,}5\,\mathrm{\mu m}$. Iz $\dfrac{N\lambda}{d} \le 1$ sledi $N \le \dfrac{2{,}5\cdot10^{-6}\,\mathrm{m}}{6{,}5\cdot10^{-7}\,\mathrm{m}} \approx 3{,}85$, torej je najvišji red $N = 3$.« -/
theorem najvisji_red (d : ℝ) (h : 400 * d = 1 * mm) :
    d = 1 * mm / 400 ∧ d = 2.5 * um ∧ (∀ N : ℕ, N * (650 * nm) / d ≤ 1 ↔ (N : ℝ) ≤ 2.5 * 10 ^ (-6 : ℤ) / (6.5 * 10 ^ (-7 : ℤ))) ∧
      |(2.5 * 10 ^ (-6 : ℤ) / (6.5 * 10 ^ (-7 : ℤ)) : ℝ) - 3.85| < 0.005 ∧ IsGreatest (redi (650 * nm) d) 3 := by
  have e : d = 2.5 * um := by unfold mm um at *; linarith
  refine ⟨by linarith, e, fun N => ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [e, div_le_one (by norm_num [um]), le_div_iff₀ (by norm_num),
      show (650 * nm : ℝ) = 6.5 * 10 ^ (-7 : ℤ) by norm_num [nm], show (2.5 * um : ℝ) = 2.5 * 10 ^ (-6 : ℤ) by norm_num [um]]
  · rw [e, redi_do (650 * nm) (2.5 * um) (by norm_num [nm]) (by norm_num [um]) 3 (by norm_num [nm, um]) (by norm_num [nm, um])]
    exact isGreatest_Iic

example := najvisji_red (2.5 * um) (by norm_num [um, mm])

/-- Kviz 7: s cos θ namesto cos²θ dobiš 20, prava jakost pa je 10.
trditev: FIZ-SS-3/valovna-optika#dva-polarizatorja-kosinus
besedilo: »Upoštevati moraš oboje: prvi polarizator prepusti polovico nepolarizirane svetlobe, drugi pa delež $\cos^2\theta$ (ne $\cos\theta$).« -/
theorem dva_polarizatorja_kosinus : 80 / 2 * cos (st 60) = 20 ∧ 80 / 2 * cos (st 60) ^ 2 = 10 := by
  rw [cos60]; norm_num

/-- Kviz 7: s sin²θ dobiš 30, z Malusovim zakonom 10.
trditev: FIZ-SS-3/valovna-optika#dva-polarizatorja-sinus
besedilo: »Uporabil si $\sin^2\theta$. Za polarizirano svetlobo velja $j = j_0 \cos^2\theta$.« -/
theorem dva_polarizatorja_sinus (k E θ : ℝ) : 80 / 2 * sin (st 60) ^ 2 = 30 ∧ 80 / 2 * cos (st 60) ^ 2 = 10 ∧
    jakost k (E * cos θ) = jakost k E * cos θ ^ 2 := by
  refine ⟨by rw [sin_sq, cos60]; norm_num, by rw [cos60]; norm_num, malus k E θ _ _ rfl rfl⟩

/-- Kviz 7: nepolarizirana svetloba z jakostjo 80 da po prvem polarizatorju (lega θ₁) 40, po drugem pod kotom 60° pa 10.
trditev: FIZ-SS-3/valovna-optika#dva-polarizatorja
besedilo: »Po prvem polarizatorju: $j_0 = \dfrac{80\,\mathrm{W/m^2}}{2} = 40\,\mathrm{W/m^2}$. Po drugem: $j = j_0 \cos^2 60^\circ = 40\,\mathrm{W/m^2} \cdot 0{,}25 = 10\,\mathrm{W/m^2}$.« -/
theorem dva_polarizatorja (k E θ₁ j₀ j : ℝ) (h : jakost k E = 80)
    (h1 : j₀ = (∫ α in (0 : ℝ)..(2 * π), jakost k (E * cos (α - θ₁))) / (2 * π)) (h2 : j = j₀ * cos (st 60) ^ 2) :
    j₀ = 80 / 2 ∧ j₀ = 40 ∧ cos (st 60) ^ 2 = 0.25 ∧ j = 40 * 0.25 ∧ j = 10 := by
  rw [polovica_jakosti, h] at h1
  rw [h1, cos60] at h2
  rw [cos60, h1, h2]; norm_num

example := dva_polarizatorja 80 1 0 _ _ (by norm_num [jakost]) rfl rfl

end Evklid.Lekcije.FIZ_SS_3.ValovnaOptika
