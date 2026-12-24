/-
vir: content/lessons/FIZ-SS-3/zvok.md
sha256: bc2fe2e40fd7cf33c73d36ce20ec22a5fa00e465bfebfb9e60294a435ae876c7
Model: količine so realna števila v osnovnih enotah SI (m, s, Hz, W, W/m²); kilometri so faktor `km`, km/h je 1/3,6 m/s (`kmh`),
decibeli so števila. Kot x stopinj je `st x` = x·π/180. Jakost točkastega izvira `jak P r` je moč P, razdeljena po krogli s površino
4πr². Raven jakosti je `raven j` = 10·log₁₀(j/j₀), j₀ = 10⁻¹². Doppler: izvir gre po premici s hitrostjo v (v > 0 proti opazovalcu, v < 0 stran), vrh,
oddan ob času s, je ob času t v točki `vrh c v s t` = v·s + c(t − s); opazovalec gre od X s hitrostjo u proti izviru; `prihod` je čas srečanja,
slišana frekvenca `slisana` je obratna vrednost razmika dveh zaporednih srečanj. Velja za c > v. Machov stožec: premica skozi izvir pod kotom α se dotika vseh prej oddanih krogov (oddaljenost središča je enaka polmeru).
Pri zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: zvok potrebuje snov, hitrost zvoka v zraku in na Marsu, slušno območje, prag bolečine in zaznavanje ušesa (izkustveno), površina krogle
(privzeta), da obrazec za raven velja tudi med desetiškimi stopnjami (definicija ravni), Dopplerjev pojav pri svetlobi zvezd in planeti (izkustveno), vmesni prehod tona ob mimovožnji, udarni val in pok, zgodba o Dopplerju,
risbe, simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.Zvok

open Real

/-! ## Osnove -/

/-- Kilometer v metrih. -/
noncomputable def km : ℝ := 1000
/-- Kilometer na uro v m/s. -/
noncomputable def kmh : ℝ := 1 / 3.6
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Površina krogle. -/
noncomputable def krogla (r : ℝ) : ℝ := 4 * π * r ^ 2
/-- Jakost zvoka: moč P, razdeljena po krogli s polmerom r. -/
noncomputable def jak (P r : ℝ) : ℝ := P / krogla r
/-- Prag slišnosti. -/
noncomputable def j0 : ℝ := 1 / 10 ^ 12
/-- Raven jakosti v decibelih. -/
noncomputable def raven (j : ℝ) : ℝ := 10 * Real.logb 10 (j / j0)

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
theorem jak_poz {P r : ℝ} (hP : 0 < P) (hr : 0 < r) : 0 < jak P r := by
  have := pi_pos; unfold jak krogla; positivity
/-- Jakost pada s kvadratom razdalje.
pomozno -/
theorem jak_krat (P r k : ℝ) : jak P (k * r) = jak P r / k ^ 2 := by
  unfold jak krogla; rw [mul_pow, div_div]; congr 1; ring
/-- pomozno -/
theorem j0_poz : 0 < j0 := by unfold j0; positivity

/-- Naravno število a je manjše od n·log₁₀ x, če je 10ᵃ < xⁿ.
pomozno -/
theorem log_sp (x : ℝ) (n a : ℕ) (_hx : 0 < x) (h : (10 : ℝ) ^ a < x ^ n) : (a : ℝ) < n * Real.logb 10 x := by
  have := Real.logb_lt_logb (b := 10) (by norm_num) (by positivity) h
  rwa [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this
/-- pomozno -/
theorem log_zg (x : ℝ) (n a : ℕ) (hx : 0 < x) (h : x ^ n < (10 : ℝ) ^ a) : n * Real.logb 10 x < (a : ℝ) := by
  have := Real.logb_lt_logb (b := 10) (by norm_num) (by positivity) h
  rwa [Real.logb_pow, Real.logb_pow, Real.logb_self_eq_one (by norm_num), mul_one] at this

/-- pomozno -/
theorem log_iff (x : ℝ) (n : ℕ) (hx : 0 < x) : Real.logb 10 x = n ↔ x = 10 ^ n := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hx, Real.rpow_natCast, eq_comm]

/-- Razlika ravni je 10·log₁₀ razmerja jakosti.
pomozno -/
theorem raven_razlika (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) : raven j₂ - raven j₁ = 10 * Real.logb 10 (j₂ / j₁) := by
  have := j0_poz
  unfold raven
  rw [← mul_sub, ← Real.logb_div (by positivity) (by positivity)]; congr 2; field_simp

/-- Raven je 10·n dB natanko pri 10ⁿ-kratnem pragu.
pomozno -/
theorem raven_iff (j : ℝ) (n : ℕ) (h : 0 < j) : raven j = 10 * n ↔ j / j0 = 10 ^ n := by
  have := j0_poz
  rw [← log_iff _ _ (by positivity), raven, mul_right_inj' (by norm_num)]

/-- Raven je za 10·n dB višja natanko pri 10ⁿ-krat večji jakosti.
pomozno -/
theorem razlika_iff (j₁ j₂ : ℝ) (n : ℕ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) : raven j₂ - raven j₁ = 10 * n ↔ j₂ / j₁ = 10 ^ n := by
  rw [← log_iff _ _ (by positivity), raven_razlika _ _ h₁ h₂, mul_right_inj' (by norm_num)]

/-- Vrh, ki ga izvir s hitrostjo v odda ob času s (v točki v·s), ob času t. -/
noncomputable def vrh (c v s t : ℝ) : ℝ := v * s + c * (t - s)
/-- Čas, ko ta vrh sreča opazovalca, ki je ob času t v točki X − u·t. -/
noncomputable def prihod (c v u X s : ℝ) : ℝ := (X + (c - v) * s) / (c + u)
/-- Slišana frekvenca: obratna vrednost časa med srečanjema dveh vrhov, oddanih v razmiku 1/ν. -/
noncomputable def slisana (c v u X nu s : ℝ) : ℝ := 1 / (prihod c v u X (s + 1 / nu) - prihod c v u X s)

/-- `prihod` je res edini čas srečanja vrha in opazovalca.
pomozno -/
theorem prihod_iff (c v u X s t : ℝ) (h : c + u ≠ 0) : vrh c v s t = X - u * t ↔ t = prihod c v u X s := by
  rw [prihod, eq_div_iff h, vrh]; constructor <;> intro e <;> linarith

/-- Splošni Dopplerjev obrazec: ν(c + u)/(c − v), neodvisno od razdalje X in časa oddaje s.
pomozno -/
theorem doppler (c v u X nu s : ℝ) (h1 : c + u ≠ 0) (h2 : c - v ≠ 0) (hn : nu ≠ 0) :
    slisana c v u X nu s = nu * ((c + u) / (c - v)) := by
  rw [slisana, prihod, prihod, ← sub_div,
    show X + (c - v) * (s + 1 / nu) - (X + (c - v) * s) = (c - v) / nu by ring]
  field_simp

/-- Izvir se približuje mirujočemu opazovalcu.
pomozno -/
theorem priblizevanje (c v X nu s : ℝ) (hv : 0 ≤ v) (h : v < c) (hn : nu ≠ 0) :
    slisana c v 0 X nu s = nu * (c / (c - v)) := by
  rw [doppler c v 0 X nu s (by linarith) (by linarith) hn, add_zero]
/-- Izvir se oddaljuje od mirujočega opazovalca.
pomozno -/
theorem oddaljevanje (c v X nu s : ℝ) (hv : 0 ≤ v) (h : 0 < c) (hn : nu ≠ 0) :
    slisana c (-v) 0 X nu s = nu * (c / (c + v)) := by
  rw [doppler c (-v) 0 X nu s (by linarith) (by linarith) hn, add_zero, sub_neg_eq_add]

/-! ## Razlaga -/

/-- Uvod: raven 90 dB namesto 30 dB pomeni natanko milijonkrat (ne trikrat) večjo jakost, torej moč na isto površino.
trditev: FIZ-SS-3/zvok#uvod-milijonkrat
besedilo: »Je glasba torej trikrat močnejša? Ne: zvok, ki pride do tvojega ušesa, prinese v vsaki sekundi **milijonkrat** več energije.« -/
theorem uvod_milijonkrat (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) (e₁ : raven j₁ = 30) (e₂ : raven j₂ = 90) :
    j₂ = 1000000 * j₁ ∧ j₂ ≠ 3 * j₁ := by
  have := (razlika_iff j₁ j₂ 6 h₁ h₂).1 (by rw [e₁, e₂]; norm_num)
  rw [div_eq_iff h₁.ne'] at this
  have e : j₂ = 1000000 * j₁ := by rw [this]; norm_num
  exact ⟨e, by rw [e]; intro hh; linarith⟩

/-- Raven n-te desetiške stopnje.
pomozno -/
theorem raven_pot (n : ℕ) : raven (10 ^ n * j0) = 10 * n := by
  have := j0_poz
  exact (raven_iff _ n (by positivity)).2 (by field_simp)

example := uvod_milijonkrat (10 ^ 3 * j0) (10 ^ 9 * j0) (by have := j0_poz; positivity) (by have := j0_poz; positivity)
  (by rw [raven_pot]; norm_num) (by rw [raven_pot]; norm_num)

/-- Razlaga (simulacija): pri isti hitrosti dvojna frekvenca (880 = 2·440) razpolovi λ = c/ν.
trditev: FIZ-SS-3/zvok#dvojna-frekvenca
besedilo: »se razmik med zgoščinami prepolovi« -/
theorem dvojna_frekvenca (c : ℝ) : (880 : ℝ) = 2 * 440 ∧ c / 880 = c / 440 / 2 := ⟨by norm_num, by ring⟩

/-- pomozno -/
theorem povrsina (r lo hi : ℝ) (h1 : lo ≤ 4 * 3.1415 * r ^ 2) (h2 : 4 * 3.1416 * r ^ 2 ≤ hi) :
    lo ≤ krogla r ∧ krogla r ≤ hi := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  have : 0 ≤ r ^ 2 := sq_nonneg r
  unfold krogla; constructor <;> nlinarith

/-- Meje za P/S iz mej za S.
pomozno -/
theorem jak_meje (P r a b lo hi : ℝ) (hP : 0 < P) (ha : 0 < a) (h1 : a ≤ 4 * 3.1415 * r ^ 2) (h2 : 4 * 3.1416 * r ^ 2 ≤ b)
    (h3 : lo < P / b) (h4 : P / a < hi) : lo < jak P r ∧ jak P r < hi := by
  have h := povrsina r a b h1 h2
  have hs : 0 < krogla r := ha.trans_le h.1
  exact ⟨h3.trans_le (div_le_div_of_nonneg_left hP.le hs h.2), (div_le_div_of_nonneg_left hP.le ha h.1).trans_lt h4⟩

/-- Tabela, 1 m (moč 1 W): površina 12,6, jakost 0,080.
trditev: FIZ-SS-3/zvok#tabela-1m
besedilo: »| 1 | 12,6 | 0,080 | 1 |« -/
theorem tabela_1m : |krogla 1 - 12.6| < 0.05 ∧ |jak 1 1 - 0.080| < 0.0005 ∧ jak 1 1 / jak 1 1 = 1 := by
  have s := povrsina 1 12.56 12.57 (by norm_num) (by norm_num)
  have j := jak_meje 1 1 12.56 12.57 0.0795 0.0799 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, div_self (jak_poz one_pos one_pos).ne'⟩ <;> rw [abs_lt] <;> constructor <;> linarith [s.1, s.2, j.1, j.2]

/-- Razmerje do jakosti na 1 m.
pomozno -/
theorem glede_na_1m (P r : ℝ) (hP : 0 < P) : jak P r / jak P 1 = 1 / r ^ 2 := by
  have h := jak_krat P 1 r
  rw [mul_one] at h
  have := (jak_poz hP one_pos).ne'
  rw [h]; field_simp

/-- Tabela, 2 m: površina 50,3, jakost 0,020, četrtina.
trditev: FIZ-SS-3/zvok#tabela-2m
besedilo: »| 2 | 50,3 | 0,020 | $\frac{1}{4}$ |« -/
theorem tabela_2m : |krogla 2 - 50.3| < 0.05 ∧ |jak 1 2 - 0.020| < 0.0005 ∧ jak 1 2 / jak 1 1 = 1 / 4 := by
  have s := povrsina 2 50.26 50.27 (by norm_num) (by norm_num)
  have j := jak_meje 1 2 50.26 50.27 0.0198 0.0199 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, by rw [glede_na_1m _ _ one_pos]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [s.1, s.2, j.1, j.2]

/-- Tabela, 3 m: površina 113, jakost 0,0088, devetina.
trditev: FIZ-SS-3/zvok#tabela-3m
besedilo: »| 3 | 113 | 0,0088 | $\frac{1}{9}$ |« -/
theorem tabela_3m : |krogla 3 - 113| < 0.5 ∧ |jak 1 3 - 0.0088| < 0.00005 ∧ jak 1 3 / jak 1 1 = 1 / 9 := by
  have s := povrsina 3 113.09 113.1 (by norm_num) (by norm_num)
  have j := jak_meje 1 3 113.09 113.1 0.00884 0.008845 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, by rw [glede_na_1m _ _ one_pos]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [s.1, s.2, j.1, j.2]

/-- Tabela, 4 m: površina 201, jakost 0,0050, šestnajstina.
trditev: FIZ-SS-3/zvok#tabela-4m
besedilo: »| 4 | 201 | 0,0050 | $\frac{1}{16}$ |« -/
theorem tabela_4m : |krogla 4 - 201| < 0.5 ∧ |jak 1 4 - 0.0050| < 0.00005 ∧ jak 1 4 / jak 1 1 = 1 / 16 := by
  have s := povrsina 4 201.05 201.07 (by norm_num) (by norm_num)
  have j := jak_meje 1 4 201.05 201.07 0.00497 0.00498 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, by rw [glede_na_1m _ _ one_pos]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith [s.1, s.2, j.1, j.2]

/-- Razlaga: jakost pada s kvadratom razdalje, pri vsaki moči in razdalji.
trditev: FIZ-SS-3/zvok#kvadrat-razdalje
besedilo: »Dvakrat dlje pomeni štirikrat manj, trikrat dlje devetkrat manj. Moč na kvadratni meter pada s kvadratom razdalje.« -/
theorem kvadrat_razdalje (P r k : ℝ) : jak P (2 * r) = jak P r / 4 ∧ jak P (3 * r) = jak P r / 9 ∧
    jak P (k * r) = jak P r / k ^ 2 := by
  refine ⟨?_, ?_, jak_krat P r k⟩ <;> rw [jak_krat] <;> norm_num

/-- Razlaga: jakost je moč na površino krogle 4πr²; vsa oddana moč gre skozi vsako kroglo (r ≠ 0).
trditev: FIZ-SS-3/zvok#jakost-zvoka
besedilo: »$$j = \frac{P}{4\pi r^2}$$« -/
theorem jakost_zvoka (P r j : ℝ) (hr : r ≠ 0) : j * (4 * π * r ^ 2) = P ↔ j = P / (4 * π * r ^ 2) := by
  have := pi_pos
  rw [eq_div_iff (by positivity)]

example := jakost_zvoka 1 1 1 one_ne_zero

/-- Razlaga (premisli): jakost je 100-krat večja kot na 10 m natanko na 1 m (desetkrat bliže, ne stokrat).
trditev: FIZ-SS-3/zvok#prijatelj
besedilo: »Na $1\,\mathrm{m}$ od zvočnika: desetkrat bliže pomeni $10^2 = 100$-krat večjo jakost. Ne stokrat bliže: razdalja nastopa v kvadratu, saj se energija razleze po površini krogle.« -/
theorem prijatelj (P r : ℝ) (hP : 0 < P) (hr : 0 < r) :
    (jak P r = 100 * jak P 10 ↔ r = 1) ∧ (10 : ℝ) ^ 2 = 100 ∧ jak P (10 / 100) ≠ 100 * jak P 10 := by
  have h1 := jak_poz hP one_pos
  have e : ∀ x : ℝ, jak P x = jak P 1 / x ^ 2 := fun x => by
    have := jak_krat P 1 x; rwa [mul_one] at this
  refine ⟨⟨fun h => ?_, fun h => by rw [h, e 10]; ring⟩, by norm_num, ?_⟩
  · rw [e r, e 10] at h
    have h2 : r ^ 2 = 1 := by field_simp at h; linarith
    nlinarith
  · rw [e (10 / 100), e 10]; intro h; ring_nf at h; linarith

example := prijatelj 1 1 one_pos one_pos

/-- Razlaga: prag 10⁻¹² proti 1 W/m² je razmerje bilijon.
trditev: FIZ-SS-3/zvok#razpon-bilijon
besedilo: »Razpon je kar bilijon proti ena« -/
theorem razpon_bilijon : 1 / j0 = 1000000000000 := by norm_num [j0]

/-- Tabela ravni: razmerje 1 da 0 dB.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-3/zvok#raven-0
besedilo: »| $1$ | $0$ |« -/
theorem raven_0 (j : ℝ) (h : j / j0 = 1) (hj : 0 < j) : raven j = 0 := by
  have := (raven_iff j 0 hj).2 (by simpa using h); simpa using this

example := raven_0 j0 (div_self j0_poz.ne') j0_poz

/-- Tabela ravni: razmerje 10 da 10 dB.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-3/zvok#raven-10
besedilo: »| $10$ | $10$ |« -/
theorem raven_10 (j : ℝ) (h : j / j0 = 10) (hj : 0 < j) : raven j = 10 := by
  have := (raven_iff j 1 hj).2 (by simpa using h); simpa using this

/-- pomozno -/
theorem krat_j0 (x : ℝ) : x * j0 / j0 = x := mul_div_cancel_right₀ _ j0_poz.ne'
/-- pomozno -/
theorem krat_poz (x : ℝ) (h : 0 < x) : 0 < x * j0 := mul_pos h j0_poz

example := raven_10 (10 * j0) (krat_j0 _) (krat_poz _ (by norm_num))

/-- Tabela ravni: razmerje 100 da 20 dB.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-3/zvok#raven-20
besedilo: »| $100$ | $20$ |« -/
theorem raven_20 (j : ℝ) (h : j / j0 = 100) (hj : 0 < j) : raven j = 20 := by
  rw [(raven_iff j 2 hj).2 (by rw [h]; norm_num)]; norm_num

example := raven_20 (100 * j0) (krat_j0 _) (krat_poz _ (by norm_num))

/-- Tabela ravni: razmerje 1000 da 30 dB.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-3/zvok#raven-30
besedilo: »| $1000$ | $30$ |« -/
theorem raven_30 (j : ℝ) (h : j / j0 = 1000) (hj : 0 < j) : raven j = 30 := by
  rw [(raven_iff j 3 hj).2 (by rw [h]; norm_num)]; norm_num

example := raven_30 (1000 * j0) (krat_j0 _) (krat_poz _ (by norm_num))

/-- Tabela ravni: razmerje 10⁶ da 60 dB.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-3/zvok#raven-60
besedilo: »| $10^{6}$ | $60$ |« -/
theorem raven_60 (j : ℝ) (h : j / j0 = 10 ^ 6) (hj : 0 < j) : raven j = 60 := by
  rw [(raven_iff j 6 hj).2 h]; norm_num

example := raven_60 (10 ^ 6 * j0) (krat_j0 _) (krat_poz _ (by norm_num))

/-- Razlaga: desetkratna jakost doda 10 dB, n množenj z 10 doda 10·n dB.
trditev: FIZ-SS-3/zvok#desetkrat-deset
besedilo: »Vzorec: vsakič, ko jakost pomnožimo z $10$, se raven poveča za $10\,\mathrm{dB}$. Decibeli torej štejejo, kolikokrat smo jakost pomnožili z deset. To zapiše desetiški logaritem:« -/
theorem desetkrat_deset (j : ℝ) (n : ℕ) (hj : 0 < j) : raven (10 * j) = raven j + 10 ∧ raven (10 ^ n * j) = raven j + 10 * n := by
  have h : ∀ n : ℕ, raven (10 ^ n * j) = raven j + 10 * n := fun n => by
    have := (razlika_iff j (10 ^ n * j) n hj (by positivity)).2 (mul_div_cancel_right₀ _ hj.ne')
    linarith
  exact ⟨by have := h 1; simpa using this, h n⟩

example := desetkrat_deset 1 2 one_pos

/-- Razlaga: ker se ob desetkratni jakosti raven poveča za 10 dB in je pragu pripisana raven 0, je pri razmerju 10ⁿ enaka 10·log₁₀(j/j₀).
trditev: FIZ-SS-3/zvok#raven-jakosti
besedilo: »$$L = 10\,\mathrm{dB} \cdot \log \frac{j}{j_0}$$« -/
theorem raven_jakosti (L : ℝ → ℝ) (h0 : L j0 = 0) (h : ∀ j, 0 < j → L (10 * j) = L j + 10) (n : ℕ) :
    L (10 ^ n * j0) = 10 * Real.logb 10 (10 ^ n * j0 / j0) := by
  have e : ∀ n : ℕ, L (10 ^ n * j0) = 10 * n := by
    intro n
    induction n with
    | zero => simp [h0]
    | succ n ih =>
      rw [pow_succ', mul_assoc, h _ (krat_poz _ (by positivity)), ih]; push_cast; ring
  rw [e, krat_j0, (log_iff _ n (by positivity)).2 rfl]

example := raven_jakosti raven (raven_0 j0 (div_self j0_poz.ne') j0_poz) (fun j hj => (desetkrat_deset j 1 hj).1) 3

/-- Razlaga: razlika 60 dB je šestkrat 10 dB, torej 10⁶-krat večja jakost.
trditev: FIZ-SS-3/zvok#telefon-razlika
besedilo: »$90\,\mathrm{dB} - 30\,\mathrm{dB} = 60\,\mathrm{dB}$, to je šestkrat po $10\,\mathrm{dB}$, torej $10^{6}$-krat večja jakost.« -/
theorem telefon_razlika (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) (e₁ : raven j₁ = 30) (e₂ : raven j₂ = 90) :
    raven j₂ - raven j₁ = 60 ∧ (60 : ℝ) = 6 * 10 ∧ j₂ / j₁ = 10 ^ 6 :=
  ⟨by rw [e₁, e₂]; norm_num, by norm_num, (razlika_iff j₁ j₂ 6 h₁ h₂).1 (by rw [e₁, e₂]; norm_num)⟩

example := telefon_razlika (10 ^ 3 * j0) (10 ^ 9 * j0) (krat_poz _ (by norm_num)) (krat_poz _ (by norm_num))
  (by rw [raven_pot]; norm_num) (by rw [raven_pot]; norm_num)

/-! ## Dopplerjev pojav -/

/-- Razlaga: razmik vrha, oddanega ob času s, in izvira (kjer nastane naslednji vrh) po času t₀.
pomozno -/
theorem razmik_vrhov (c v s t0 : ℝ) : vrh c v s (s + t0) - vrh c v (s + t0) (s + t0) = (c - v) * t0 := by
  unfold vrh; ring

/-- Razlaga: 500 Hz, 340 m/s: λ = 0,68 m, t₀ = 0,002 s; pri 34 m/s se sirena premakne 0,068 m, vrhova sta narazen 0,612 m.
trditev: FIZ-SS-3/zvok#sirena
besedilo: »sta sosednja vrhova narazen $\lambda = \dfrac{340\,\mathrm{m/s}}{500\,\mathrm{Hz}} = 0{,}68\,\mathrm{m}$. Zdaj naj vozilo pelje proti tebi s hitrostjo $34\,\mathrm{m/s}$. Sirena odda nov vrh vsakih $t_0 = 0{,}002\,\mathrm{s}$. Prvi vrh v tem času prepotuje $0{,}68\,\mathrm{m}$, sirena pa se za njim premakne za $0{,}068\,\mathrm{m}$. Naslednji vrh odda bližje, zato sta vrhova pred vozilom narazen le $0{,}612\,\mathrm{m}$« -/
theorem sirena (s : ℝ) : (340 / 500 : ℝ) = 0.68 ∧ (1 / 500 : ℝ) = 0.002 ∧ 340 * 0.002 = (0.68 : ℝ) ∧ 34 * 0.002 = (0.068 : ℝ) ∧
    vrh 340 34 s (s + 0.002) - vrh 340 34 (s + 0.002) (s + 0.002) = 0.612 := by
  rw [razmik_vrhov]; norm_num

/-- Tabela: mirujoči izvir.
trditev: FIZ-SS-3/zvok#doppler-0
besedilo: »| 0 | 0,68 | 500 |« -/
theorem doppler_0 (X s : ℝ) : (340 - 0) * (1 / 500) = (0.68 : ℝ) ∧ slisana 340 0 0 X 500 s = 500 := by
  rw [priblizevanje _ _ _ _ _ le_rfl (by norm_num) (by norm_num)]; norm_num

/-- Tabela: 34 m/s proti tebi: razmik 0,612 m, 556 Hz (na cel herc).
trditev: FIZ-SS-3/zvok#doppler-34
besedilo: »| 34 (proti tebi) | 0,612 | 556 |« -/
theorem doppler_34 (X s : ℝ) : (340 - 34) * (1 / 500) = (0.612 : ℝ) ∧ |slisana 340 34 0 X 500 s - 556| < 0.5 := by
  rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), abs_lt]; norm_num

/-- Tabela: 68 m/s proti tebi: 0,544 m, natanko 625 Hz.
trditev: FIZ-SS-3/zvok#doppler-68
besedilo: »| 68 (proti tebi) | 0,544 | 625 |« -/
theorem doppler_68 (X s : ℝ) : (340 - 68) * (1 / 500) = (0.544 : ℝ) ∧ slisana 340 68 0 X 500 s = 625 := by
  rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Tabela: 34 m/s stran od tebe: 0,748 m, 455 Hz (na cel herc).
trditev: FIZ-SS-3/zvok#doppler-stran
besedilo: »| 34 (stran od tebe) | 0,748 | 455 |« -/
theorem doppler_stran (X s : ℝ) : (340 + 34) * (1 / 500) = (0.748 : ℝ) ∧ |slisana 340 (-34) 0 X 500 s - 455| < 0.5 := by
  rw [oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), abs_lt]; norm_num

/-- Razlaga: razmik pred vozilom (c − v)t₀, za njim (c + v)t₀; slišana frekvenca je c, deljeno z razmikom.
trditev: FIZ-SS-3/zvok#razmik-in-frekvenca
besedilo: »razmik pred vozilom je $(c - v)\,t_0$, za vozilom $(c + v)\,t_0$. Slišana frekvenca je hitrost zvoka, deljena s tem razmikom.« -/
theorem razmik_in_frekvenca (c v X nu s : ℝ) (hv : 0 ≤ v) (h : v < c) (hn : 0 < nu) :
    vrh c v s (s + 1 / nu) - vrh c v (s + 1 / nu) (s + 1 / nu) = (c - v) * (1 / nu) ∧
      vrh c (-v) s (s + 1 / nu) - vrh c (-v) (s + 1 / nu) (s + 1 / nu) = (c + v) * (1 / nu) ∧
      slisana c v 0 X nu s = c / ((c - v) * (1 / nu)) ∧ slisana c (-v) 0 X nu s = c / ((c + v) * (1 / nu)) := by
  have h1 : c - v ≠ 0 := by linarith
  have h2 : c + v ≠ 0 := by linarith
  refine ⟨razmik_vrhov _ _ _ _, by rw [razmik_vrhov, sub_neg_eq_add], ?_, ?_⟩
  · rw [priblizevanje _ _ _ _ _ hv h hn.ne']; field_simp
  · rw [oddaljevanje _ _ _ _ _ hv (by linarith) hn.ne']; field_simp

example := razmik_in_frekvenca 340 34 0 500 0 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: izvir se približuje s hitrostjo v < c mirujočemu opazovalcu.
trditev: FIZ-SS-3/zvok#doppler-priblizevanje
besedilo: »$$\nu' = \nu\,\frac{c}{c - v}« -/
theorem doppler_priblizevanje (c v X nu s : ℝ) (hv : 0 ≤ v) (h : v < c) (hn : 0 < nu) :
    slisana c v 0 X nu s = nu * (c / (c - v)) := priblizevanje _ _ _ _ _ hv h hn.ne'

example := doppler_priblizevanje 340 34 0 500 0 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: izvir se oddaljuje s hitrostjo v (pri poljubnem v ≥ 0).
trditev: FIZ-SS-3/zvok#doppler-oddaljevanje
besedilo: »$$\nu' = \nu\,\frac{c}{c + v}« -/
theorem doppler_oddaljevanje (c v X nu s : ℝ) (hv : 0 ≤ v) (h : 0 < c) (hn : 0 < nu) :
    slisana c (-v) 0 X nu s = nu * (c / (c + v)) := oddaljevanje _ _ _ _ _ hv h hn.ne'

example := doppler_oddaljevanje 340 34 0 500 0 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: izvir miruje, opazovalec se giblje proti njemu (c + u) ali stran (c − u, u < c); razmik vrhov ostane c·t₀.
trditev: FIZ-SS-3/zvok#gibajoci-opazovalec
besedilo: »Tedaj vrhovi niso zgoščeni, a jih opazovalec, ki gre proti njim, srečuje pogosteje: $\nu' = \nu\,\dfrac{c + u}{c}$ (pri oddaljevanju $c - u$).« -/
theorem gibajoci_opazovalec (c u X nu s : ℝ) (hu : 0 ≤ u) (h : u < c) (hn : 0 < nu) :
    vrh c 0 s (s + 1 / nu) - vrh c 0 (s + 1 / nu) (s + 1 / nu) = c * (1 / nu) ∧
      slisana c 0 u X nu s = nu * ((c + u) / c) ∧ slisana c 0 (-u) X nu s = nu * ((c - u) / c) := by
  refine ⟨by rw [razmik_vrhov, sub_zero], ?_, ?_⟩
  · rw [doppler c 0 u X nu s (by linarith) (by linarith) hn.ne', sub_zero]
  · rw [doppler c 0 (-u) X nu s (by linarith) (by linarith) hn.ne', sub_zero, ← sub_eq_add_neg]

example := gibajoci_opazovalec 340 20 0 800 0 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem visji_nizji (c v nu : ℝ) (hv : 0 < v) (h : v < c) (hn : 0 < nu) :
    nu < nu * (c / (c - v)) ∧ nu * (c / (c + v)) < nu := by
  have h1 : 1 < c / (c - v) := by rw [one_lt_div (by linarith)]; linarith
  have h2 : c / (c + v) < 1 := by rw [div_lt_one (by linarith)]; linarith
  constructor <;> nlinarith

/-- Razlaga (premisli): ton je med približevanjem stalen (enak pri vsaki razdalji X in vsakem času) in višji, po mimovožnji stalen in nižji.
trditev: FIZ-SS-3/zvok#mimovoznja
besedilo: »Med približevanjem je ton stalen in višji, saj sta $v$ in $c$ stalna.« -/
theorem mimovoznja (c v nu : ℝ) (hv : 0 < v) (h : v < c) (hn : 0 < nu) :
    (∀ X X' s s', slisana c v 0 X nu s = slisana c v 0 X' nu s') ∧ (∀ X s, nu < slisana c v 0 X nu s) ∧
      (∀ X X' s s', slisana c (-v) 0 X nu s = slisana c (-v) 0 X' nu s') ∧ ∀ X s, slisana c (-v) 0 X nu s < nu := by
  have a : ∀ X s, slisana c v 0 X nu s = nu * (c / (c - v)) := fun X s => priblizevanje _ _ _ _ _ hv.le h hn.ne'
  have b : ∀ X s, slisana c (-v) 0 X nu s = nu * (c / (c + v)) := fun X s => oddaljevanje _ _ _ _ _ hv.le (hv.trans h) hn.ne'
  have k := visji_nizji c v nu hv h hn
  refine ⟨fun X X' s s' => by rw [a, a], fun X s => by rw [a]; exact k.1, fun X X' s s' => by rw [b, b],
    fun X s => by rw [b]; exact k.2⟩

example := mimovoznja 340 34 500 (by norm_num) (by norm_num) (by norm_num)

/-! ## Machov stožec -/

/-- Oddaljenost točke v·s na osi od premice, ki gre skozi izvir v·t nazaj pod kotom α (smer (−cos α, sin α)). -/
noncomputable def odPlasca (v s t α : ℝ) : ℝ := |(v * s - v * t) * sin α - 0 * -cos α|

/-- Premica pod kotom α se dotika vseh prej oddanih krogov natanko pri sin α = c/v.
pomozno -/
theorem mach_iff (c v t α : ℝ) (_hc : 0 < c) (hv : 0 < v) (h0 : 0 < α) (h1 : α < π / 2) :
    (∀ s < t, odPlasca v s t α = c * (t - s)) ↔ sin α = c / v := by
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have e : ∀ s < t, odPlasca v s t α = v * sin α * (t - s) := by
    intro s hst
    have : 0 < v * (t - s) * sin α := mul_pos (mul_pos hv (by linarith)) hs
    rw [odPlasca, show (v * s - v * t) * sin α - 0 * -cos α = -(v * (t - s) * sin α) by ring, abs_neg, abs_of_pos this]; ring
  rw [eq_div_iff hv.ne']
  constructor
  · intro h
    have := h (t - 1) (by linarith)
    rw [e _ (by linarith)] at this; linarith
  · intro h s hst
    rw [e s hst, mul_comm v, h]

/-- Razlaga (priloga): plašč se dotika vseh krogov natanko pri sin α = c/v.
trditev: FIZ-SS-3/zvok#machov-stozec
besedilo: »$$\sin\alpha = \frac{c}{v}$$« -/
theorem machov_stozec (c v t α : ℝ) (hc : 0 < c) (hv : 0 < v) (h0 : 0 < α) (h1 : α < π / 2) :
    (∀ s < t, odPlasca v s t α = c * (t - s)) ↔ sin α = c / v := mach_iff c v t α hc hv h0 h1

example := machov_stozec 1 2 0 (π / 6) one_pos two_pos (by positivity) (by linarith [pi_pos])

/-- Razlaga: hitrejši izvir (v < v') ima ožji stožec.
trditev: FIZ-SS-3/zvok#hitrejsi-ozji
besedilo: »Hitrejši izvir ima ožji stožec« -/
theorem hitrejsi_ozji (c v v' α α' : ℝ) (hc : 0 < c) (hv : 0 < v) (h : v < v') (h0 : 0 < α) (h1 : α < π / 2)
    (h0' : 0 < α') (h1' : α' < π / 2) (e : sin α = c / v) (e' : sin α' = c / v') : α' < α := by
  have : sin α' < sin α := by rw [e, e']; gcongr
  exact (strictMonoOn_sin.lt_iff_lt ⟨by linarith, h1'.le⟩ ⟨by linarith, h1.le⟩).1 this

/-- pomozno -/
theorem kot_arcsin (x : ℝ) (h0 : 0 < x) (h1 : x < 1) : 0 < arcsin x ∧ arcsin x < π / 2 ∧ sin (arcsin x) = x :=
  ⟨arcsin_pos.2 h0, arcsin_lt_pi_div_two.2 h1, sin_arcsin (by linarith) h1.le⟩

/-- pomozno -/
theorem zgled_kota : (0 < arcsin (1 / 2) ∧ arcsin (1 / 2) < π / 2 ∧ sin (arcsin (1 / 2)) = 1 / 2) ∧
    0 < arcsin (1 / 3) ∧ arcsin (1 / 3) < π / 2 ∧ sin (arcsin (1 / 3)) = 1 / 3 :=
  ⟨kot_arcsin _ (by norm_num) (by norm_num), kot_arcsin _ (by norm_num) (by norm_num)⟩

example := hitrejsi_ozji 1 2 3 _ _ one_pos two_pos (by norm_num) zgled_kota.1.1 zgled_kota.1.2.1 zgled_kota.2.1 zgled_kota.2.2.1
  zgled_kota.1.2.2 zgled_kota.2.2.2

/-! ## Rešeni primeri -/

/-- Primer 1: obrazec za jakost.
trditev: FIZ-SS-3/zvok#primer1-obrazec
besedilo: »$j = \dfrac{P}{4\pi r^2}$« -/
theorem primer1_obrazec (P r j : ℝ) (hr : r ≠ 0) : j * krogla r = P ↔ j = P / (4 * π * r ^ 2) := jakost_zvoka P r j hr

example := primer1_obrazec 1 1 1 one_ne_zero

/-- Primer 1, korak 1: površina krogle s polmerom 5 m.
trditev: FIZ-SS-3/zvok#primer1-povrsina
besedilo: »Moč se razleze po krogli s površino $S = 4\pi \cdot (5\,\mathrm{m})^2 \approx 314\,\mathrm{m^2}$.« -/
theorem primer1_povrsina : krogla 5 = 4 * π * 5 ^ 2 ∧ |krogla 5 - 314| < 0.5 := by
  have s := povrsina 5 314.1 314.2 (by norm_num) (by norm_num)
  refine ⟨rfl, ?_⟩; rw [abs_lt]; constructor <;> linarith [s.1, s.2]

/-- Jakost 5 m od izvira z 0,2 W: 6,4·10⁻⁴ na dve mesti.
pomozno -/
theorem jakost_5m : |jak 0.2 5 - 6.4 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) := by
  have j := jak_meje 0.2 5 314.1 314.2 0.000636 0.000637 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt]; norm_num at j ⊢; constructor <;> linarith [j.1, j.2]

/-- Primer 1, korak 2: jakost, tudi z zaokroženo površino 314 m².
trditev: FIZ-SS-3/zvok#primer1-jakost
besedilo: »Na vsak kvadratni meter pade $j = \dfrac{0{,}2\,\mathrm{W}}{314\,\mathrm{m^2}} \approx 6{,}4 \cdot 10^{-4}\,\mathrm{W/m^2}$.« -/
theorem primer1_jakost : |jak 0.2 5 - 6.4 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) ∧
    |(0.2 / 314 : ℝ) - 6.4 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) := ⟨jakost_5m, by rw [abs_lt]; norm_num⟩

/-- Primer 1, odgovor.
trditev: FIZ-SS-3/zvok#primer1-odgovor
besedilo: »Odgovor: jakost zvoka je okoli $6{,}4 \cdot 10^{-4}\,\mathrm{W/m^2}$.« -/
theorem primer1_odgovor : |jak 0.2 5 - 6.4 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) := jakost_5m

/-- Primer 2: pravilo o 10 dB in obrazec.
trditev: FIZ-SS-3/zvok#primer2-pravilo
besedilo: »Vsakih $10\,\mathrm{dB}$ pomeni $10$-krat večjo jakost; $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$« -/
theorem primer2_pravilo (j : ℝ) (hj : 0 < j) : raven (10 * j) - raven j = 10 ∧ raven j = 10 * Real.logb 10 (j / j0) :=
  ⟨by rw [(desetkrat_deset j 1 hj).1]; ring, rfl⟩

example := primer2_pravilo 1 one_pos

/-- Primer 2, korak 1: razlika ravni.
trditev: FIZ-SS-3/zvok#primer2-razlika
besedilo: »Razlika ravni je $100\,\mathrm{dB} - 50\,\mathrm{dB} = 50\,\mathrm{dB}$, to je petkrat po $10\,\mathrm{dB}$.« -/
theorem primer2_razlika (j₁ j₂ : ℝ) (e₁ : raven j₁ = 50) (e₂ : raven j₂ = 100) : raven j₂ - raven j₁ = 50 ∧ (50 : ℝ) = 5 * 10 := by
  rw [e₁, e₂]; norm_num

/-- pomozno -/
theorem koncert : 0 < 10 ^ 5 * j0 ∧ 0 < 10 ^ 10 * j0 ∧ raven (10 ^ 5 * j0) = 50 ∧ raven (10 ^ 10 * j0) = 100 :=
  ⟨krat_poz _ (by norm_num), krat_poz _ (by norm_num), by rw [raven_pot]; norm_num, by rw [raven_pot]; norm_num⟩

example := primer2_razlika _ _ koncert.2.2.1 koncert.2.2.2

/-- Primer 2, korak 2: razmerje jakosti.
trditev: FIZ-SS-3/zvok#primer2-razmerje
besedilo: »Jakost se je petkrat pomnožila z $10$: $\dfrac{j_2}{j_1} = 10^{5}$.« -/
theorem primer2_razmerje (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) (e₁ : raven j₁ = 50) (e₂ : raven j₂ = 100) : j₂ / j₁ = 10 ^ 5 :=
  (razlika_iff j₁ j₂ 5 h₁ h₂).1 (by rw [e₁, e₂]; norm_num)

example := primer2_razmerje _ _ koncert.1 koncert.2.1 koncert.2.2.1 koncert.2.2.2

/-- Primer 2, korak 3: jakost pri 100 dB.
trditev: FIZ-SS-3/zvok#primer2-jakost
besedilo: »Raven $100\,\mathrm{dB}$ je desetkrat po $10\,\mathrm{dB}$ nad pragom, zato $j_2 = 10^{10} \cdot 10^{-12}\,\mathrm{W/m^2} = 10^{-2}\,\mathrm{W/m^2}$.« -/
theorem primer2_jakost (j₂ : ℝ) (h₂ : 0 < j₂) (e₂ : raven j₂ = 100) :
    j₂ = 10 ^ 10 * 10 ^ (-12 : ℤ) ∧ j₂ = 10 ^ (-2 : ℤ) := by
  have := (raven_iff j₂ 10 h₂).1 (by rw [e₂]; norm_num)
  rw [div_eq_iff j0_poz.ne'] at this
  rw [this, j0]; norm_num

example := primer2_jakost _ koncert.2.1 koncert.2.2.2

/-- Primer 2, odgovor: 100 000-krat večja, 0,01 W/m².
trditev: FIZ-SS-3/zvok#primer2-odgovor
besedilo: »Odgovor: jakost na koncertu je $100\,000$-krat večja kot v razredu in znaša $0{,}01\,\mathrm{W/m^2}$.« -/
theorem primer2_odgovor (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) (e₁ : raven j₁ = 50) (e₂ : raven j₂ = 100) :
    j₂ = 100000 * j₁ ∧ j₂ = 0.01 := by
  have a := primer2_razmerje j₁ j₂ h₁ h₂ e₁ e₂
  rw [div_eq_iff h₁.ne'] at a
  exact ⟨by rw [a]; norm_num, by rw [(primer2_jakost j₂ h₂ e₂).2]; norm_num⟩

example := primer2_odgovor _ _ koncert.1 koncert.2.1 koncert.2.2.1 koncert.2.2.2

/-- Primer 3: obrazca in padec tona Δν = ν'₁ − ν'₂ pri v < c.
trditev: FIZ-SS-3/zvok#mars-obrazci
besedilo: »$\nu'_1 = \nu\,\dfrac{c}{c - v}$, $\nu'_2 = \nu\,\dfrac{c}{c + v}$, $\Delta\nu = \nu'_1 - \nu'_2$« -/
theorem mars_obrazci (c v nu X X' s s' : ℝ) (hv : 0 ≤ v) (h : v < c) (hn : 0 < nu) :
    slisana c v 0 X nu s = nu * (c / (c - v)) ∧ slisana c (-v) 0 X' nu s' = nu * (c / (c + v)) ∧
      slisana c v 0 X nu s - slisana c (-v) 0 X' nu s' = nu * (c / (c - v)) - nu * (c / (c + v)) := by
  have a := priblizevanje c v X nu s hv h hn.ne'
  have b := oddaljevanje c v X' nu s' hv (by linarith) hn.ne'
  exact ⟨a, b, by rw [a, b]⟩

example := mars_obrazci 240 10 84 0 0 0 0 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: približevanje 87,65 Hz (na stotinko).
trditev: FIZ-SS-3/zvok#mars-priblizevanje
besedilo: »Približevanje: $\nu'_1 = 84\,\mathrm{Hz} \cdot \dfrac{240}{230} \approx 87{,}65\,\mathrm{Hz}$. Imenovalec je manjši, ker so vrhovi zgoščeni.« -/
theorem mars_priblizevanje (X s : ℝ) : slisana 240 10 0 X 84 s = 84 * (240 / 230) ∧ |slisana 240 10 0 X 84 s - 87.65| < 0.005 := by
  have e : slisana 240 10 0 X 84 s = 84 * (240 / 230) := by
    rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

/-- Primer 3, korak 2: oddaljevanje natanko 80,64 Hz.
trditev: FIZ-SS-3/zvok#mars-oddaljevanje
besedilo: »Oddaljevanje: $\nu'_2 = 84\,\mathrm{Hz} \cdot \dfrac{240}{250} = 80{,}64\,\mathrm{Hz}$.« -/
theorem mars_oddaljevanje (X s : ℝ) : slisana 240 (-10) 0 X 84 s = 84 * (240 / 250) ∧ slisana 240 (-10) 0 X 84 s = 80.64 := by
  rw [oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Primer 3, korak 3: skok 7,0 Hz (na desetinko).
trditev: FIZ-SS-3/zvok#mars-skok
besedilo: »Skok ob preletu: $\Delta\nu \approx 87{,}65\,\mathrm{Hz} - 80{,}64\,\mathrm{Hz} \approx 7{,}0\,\mathrm{Hz}$.« -/
theorem mars_skok (X X' s s' : ℝ) : |slisana 240 10 0 X 84 s - slisana 240 (-10) 0 X' 84 s' - 7.0| < 0.05 ∧
    |(87.65 - 80.64 : ℝ) - 7.0| < 0.05 := by
  rw [(mars_priblizevanje X s).1, (mars_oddaljevanje X' s').2, abs_lt, abs_lt]; norm_num

/-- Primer 3, korak 4: na Zemlji 86,5 Hz in natanko 81,6 Hz, skok 4,9 Hz (na desetinko).
trditev: FIZ-SS-3/zvok#zemlja-skok
besedilo: »Na Zemlji: $84 \cdot \dfrac{340}{330} \approx 86{,}5\,\mathrm{Hz}$ in $84 \cdot \dfrac{340}{350} = 81{,}6\,\mathrm{Hz}$, skok le okoli $4{,}9\,\mathrm{Hz}$.« -/
theorem zemlja_skok (X X' s s' : ℝ) : |slisana 340 10 0 X 84 s - 86.5| < 0.05 ∧ slisana 340 10 0 X 84 s = 84 * (340 / 330) ∧
    slisana 340 (-10) 0 X' 84 s' = 84 * (340 / 350) ∧ slisana 340 (-10) 0 X' 84 s' = 81.6 ∧
      |slisana 340 10 0 X 84 s - slisana 340 (-10) 0 X' 84 s' - 4.9| < 0.05 := by
  rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num),
    oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), abs_lt, abs_lt]; norm_num

/-- Primer 3, odgovor: 87,7 Hz, 80,6 Hz, skok 7 Hz; pri isti hitrosti izvira je skok v snovi z večjo hitrostjo zvoka manjši.
trditev: FIZ-SS-3/zvok#mars-odgovor
besedilo: »Odgovor: mikrofon zazna okoli $87{,}7\,\mathrm{Hz}$ in nato $80{,}6\,\mathrm{Hz}$, ton pade za okoli $7\,\mathrm{Hz}$. Na Zemlji bi bil skok manjši, ker je $v$ tam manjši del hitrosti zvoka.« -/
theorem mars_odgovor (X s c c' v nu : ℝ) (hv : 0 < v) (h : v < c) (hc : c < c') (hn : 0 < nu) :
    |slisana 240 10 0 X 84 s - 87.7| < 0.05 ∧ |slisana 240 (-10) 0 X 84 s - 80.6| < 0.05 ∧
      |slisana 240 10 0 X 84 s - slisana 240 (-10) 0 X 84 s - 7| < 0.5 ∧ v / c' < v / c ∧
      nu * (c' / (c' - v)) - nu * (c' / (c' + v)) < nu * (c / (c - v)) - nu * (c / (c + v)) := by
  have hc0 := hv.trans h
  have m := (mars_priblizevanje X s).1
  have m' := (mars_oddaljevanje X s).2
  refine ⟨by rw [m, abs_lt]; norm_num, by rw [m', abs_lt]; norm_num, by rw [m, m', abs_lt]; norm_num, by gcongr, ?_⟩
  have e : ∀ x, v < x → nu * (x / (x - v)) - nu * (x / (x + v)) = 2 * nu * v / (x - v ^ 2 / x) := by
    intro x hx
    have x0 := hv.trans hx
    have a1 : x - v ≠ 0 := by linarith
    have a2 : x + v ≠ 0 := by linarith
    have a3 : x - v ^ 2 / x = (x - v) * (x + v) / x := by field_simp; ring
    rw [a3]; field_simp; ring
  rw [e c h, e c' (h.trans hc)]
  have b1 : v ^ 2 / c' < v ^ 2 / c := by gcongr
  have b2 : v ^ 2 / c < c := by rw [div_lt_iff₀ hc0]; nlinarith
  exact div_lt_div_of_pos_left (by positivity) (by linarith) (by linarith)

example := mars_odgovor 0 0 240 340 10 84 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost izvira iz oddane in slišane frekvence (v < c).
pomozno -/
theorem hitrost_iff (c v nu nu' : ℝ) (_hc : 0 < c) (h : v < c) (hn : 0 < nu) (hn' : 0 < nu') :
    nu' = nu * (c / (c - v)) ↔ v = c * (1 - nu / nu') := by
  have h1 : c - v ≠ 0 := by linarith
  constructor
  · intro e; field_simp at e ⊢; linarith
  · intro e
    have : c - v = c * (nu / nu') := by linarith
    rw [this]; field_simp

/-- Primer 4: obrazec, obrnjen za hitrost (v < c).
trditev: FIZ-SS-3/zvok#vozilo-obrazec
besedilo: »$\nu' = \nu\,\dfrac{c}{c - v}$ (za $v < c$), od tod $v = c\left(1 - \dfrac{\nu}{\nu'}\right)$« -/
theorem vozilo_obrazec (c v nu nu' : ℝ) (hc : 0 < c) (h : v < c) (hn : 0 < nu) (hn' : 0 < nu') :
    nu' = nu * (c / (c - v)) ↔ v = c * (1 - nu / nu') := hitrost_iff c v nu nu' hc h hn hn'

example := vozilo_obrazec 340 34 500 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: slišana frekvenca je višja od oddane natanko pri približevanju (0 < v).
trditev: FIZ-SS-3/zvok#vozilo-smer
besedilo: »Slišana frekvenca je višja, torej se vozilo približuje; velja enačba s $c - v$.« -/
theorem vozilo_smer (c v X nu s : ℝ) (h0 : -c < v) (h : v < c) (hn : 0 < nu) : nu < slisana c v 0 X nu s ↔ 0 < v := by
  rw [doppler c v 0 X nu s (by linarith) (by linarith) hn.ne', add_zero, lt_mul_iff_one_lt_right hn, one_lt_div (by linarith)]
  constructor <;> intro <;> linarith

example := vozilo_smer 340 34 0 500 0 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 2: vmesni korak c − v = c·ν/ν'.
trditev: FIZ-SS-3/zvok#vozilo-izrazimo
besedilo: »Izrazimo: $c - v = c\,\dfrac{\nu}{\nu'}$, zato $v = c\left(1 - \dfrac{\nu}{\nu'}\right)$.« -/
theorem vozilo_izrazimo (c v nu nu' : ℝ) (hc : 0 < c) (h : v < c) (hn : 0 < nu) (hn' : 0 < nu') (e : nu' = nu * (c / (c - v))) :
    c - v = c * (nu / nu') ∧ v = c * (1 - nu / nu') := by
  have := (hitrost_iff c v nu nu' hc h hn hn').1 e
  exact ⟨by linarith, this⟩

/-- Hitrost vozila: 68/3.
pomozno -/
theorem vozilo_podatki : (750 : ℝ) = 700 * (340 / (340 - 68 / 3)) := by norm_num

example := vozilo_izrazimo 340 (68 / 3) 700 750 (by norm_num) (by norm_num) (by norm_num) (by norm_num) vozilo_podatki

/-- Primer 4 (premisli): 22,7 m/s (na desetinko), 82 km/h (na celo).
trditev: FIZ-SS-3/zvok#vozilo-hitrost
besedilo: »$v = 340\,\mathrm{m/s} \cdot \left(1 - \dfrac{700}{750}\right) \approx 22{,}7\,\mathrm{m/s}$, kar je okoli $82\,\mathrm{km/h}$.« -/
theorem vozilo_hitrost (v : ℝ) (h : v < 340) (e : 750 = 700 * (340 / (340 - v))) :
    v = 340 * (1 - 700 / 750) ∧ |v - 22.7| < 0.05 ∧ |v / kmh - 82| < 0.5 := by
  have := (hitrost_iff 340 v 700 750 (by norm_num) h (by norm_num) (by norm_num)).1 e
  refine ⟨this, ?_, ?_⟩ <;> rw [this, abs_lt] <;> norm_num [kmh]

example := vozilo_hitrost (68 / 3) (by norm_num) vozilo_podatki

/-- Kot 42,8° (na desetinko) iz sinusa 0,68.
pomozno -/
theorem kot_letala (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : sin (st x) = 0.68) : |x - 42.8| < 0.05 := by
  have a := sin_meja 42.75 0 0.6799 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := sin_meja 42.85 0.68002 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := kot_med x 42.75 42.85 h0 h1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [e]; unfold st; linarith [a.2]) (by rw [e]; unfold st; linarith [b.1])
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Primer 5, korak 1: sin α = 0,68 da 42,8° (na desetinko).
trditev: FIZ-SS-3/zvok#letalo-kot
besedilo: »$\sin\alpha = \dfrac{340\,\mathrm{m/s}}{500\,\mathrm{m/s}} = 0{,}68$, zato je $\alpha \approx 42{,}8°$.« -/
theorem letalo_kot (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : sin (st x) = 340 / 500) : sin (st x) = 0.68 ∧ |x - 42.8| < 0.05 := by
  have e' : sin (st x) = 0.68 := by rw [e]; norm_num
  exact ⟨e', kot_letala x h0 h1 e'⟩

/-- Kot v stopinjah z danim sinusom.
pomozno -/
theorem kot_obstaja (s : ℝ) (h0 : 0 < s) (h1 : s < 1) : ∃ x, 0 < x ∧ x < 90 ∧ sin (st x) = s := by
  have hp := pi_pos
  have a := kot_arcsin s h0 h1
  refine ⟨arcsin s * 180 / π, by have := a.1; positivity, by rw [div_lt_iff₀ hp]; linarith [a.2.1], ?_⟩
  rw [show st (arcsin s * 180 / π) = arcsin s by unfold st; field_simp, a.2.2]

example : ∃ x : ℝ, |x - 42.8| < 0.05 := by
  obtain ⟨x, h0, h1, e⟩ := kot_obstaja 0.68 (by norm_num) (by norm_num)
  exact ⟨x, (letalo_kot x h0.le h1.le (by rw [e]; norm_num)).2⟩

/-- Primer 5, korak 2: premica plašča skozi letalo (0, h) navzdol nazaj pod kotom α zadene tla d za letalom natanko pri tan α = h/d.
trditev: FIZ-SS-3/zvok#letalo-tangens
besedilo: »Višina $h$ in razdalja $d$ sta kateti, zato je $\tan\alpha = \dfrac{h}{d}$.« -/
theorem letalo_tangens (h d α : ℝ) (hd : 0 < d) (hc : cos α ≠ 0) :
    (∃ t : ℝ, ((-d, 0) : ℝ × ℝ) = (0, h) + t • (-cos α, -sin α)) ↔ tan α = h / d := by
  rw [eq_div_iff hd.ne', tan_eq_sin_div_cos]
  constructor
  · rintro ⟨t, e⟩
    rw [Prod.ext_iff] at e
    simp at e
    have e1 : d = t * cos α := by linarith [e.1]
    rw [e1]; field_simp; linarith [e.2]
  · intro e
    refine ⟨d / cos α, ?_⟩
    ext
    · simp; field_simp
    · simp; field_simp at e ⊢; linarith

example := letalo_tangens 1 1 0 one_pos (by simp)

/-- Primer 5, obrazca: plašč se dotika vseh krogov (sin α = c/v) in zadene tla d za letalom na višini h (tan α = h/d).
trditev: FIZ-SS-3/zvok#letalo-obrazca
besedilo: »$\sin\alpha = \dfrac{c}{v}$, nato $\tan\alpha = \dfrac{h}{d}$« -/
theorem letalo_obrazca (c v s₀ h d α : ℝ) (hc : 0 < c) (hv : 0 < v) (h0 : 0 < α) (h1 : α < π / 2) (hd : 0 < d) :
    ((∀ s < s₀, odPlasca v s s₀ α = c * (s₀ - s)) ↔ sin α = c / v) ∧
      ((∃ t : ℝ, ((-d, 0) : ℝ × ℝ) = (0, h) + t • (-cos α, -sin α)) ↔ tan α = h / d) :=
  ⟨mach_iff c v s₀ α hc hv h0 h1, letalo_tangens h d α hd (cos_pos_of_mem_Ioo ⟨by linarith, h1⟩).ne'⟩

example := letalo_obrazca 1 2 0 1 1 (π / 6) one_pos two_pos (by positivity) (by linarith [pi_pos]) one_pos

/-- Primer 5, korak 3: d = h/tan 42,8° = 6,5 km (na desetinko).
trditev: FIZ-SS-3/zvok#letalo-razdalja
besedilo: »$d = \dfrac{h}{\tan\alpha}$, to je $d = \dfrac{6{,}0\,\mathrm{km}}{\tan 42{,}8°} \approx 6{,}5\,\mathrm{km}$.« -/
theorem letalo_razdalja (h d α : ℝ) (hd : 0 < d) (hh : 0 < h) (e : tan α = h / d) :
    d = h / tan α ∧ |6.0 * km / tan (st 42.8) - 6.5 * km| < 0.05 * km := by
  have a := sin_meja 42.8 0.6794 0.6795 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 42.8 0.7337 0.7338 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [e]; field_simp, ?_⟩
  change _ ≤ sin (st 42.8) ∧ sin (st 42.8) ≤ _ at a
  change _ ≤ cos (st 42.8) ∧ cos (st 42.8) ≤ _ at b
  have hs : 0 < sin (st 42.8) := by linarith [a.1]
  rw [tan_eq_sin_div_cos, div_div_eq_mul_div, km, abs_sub_lt_iff]
  constructor
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hs]; linarith [a.1, a.2, b.1, b.2]
  · rw [sub_lt_comm, lt_div_iff₀ hs]; linarith [a.1, a.2, b.1, b.2]

example := letalo_razdalja 1 1 (π / 4) one_pos one_pos (by rw [tan_pi_div_four]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Dvojna jakost doda med 3 in 3,05 dB.
pomozno -/
theorem dvojna_jakost (j : ℝ) (hj : 0 < j) : |raven (2 * j) - raven j - 3| < 0.05 := by
  rw [raven_razlika _ _ hj (by positivity), mul_div_cancel_right₀ _ hj.ne']
  have a := log_sp 2 10 3 (by norm_num) (by norm_num)
  have b := log_zg 2 69 21 (by norm_num) (by norm_num)
  norm_num at a b
  rw [abs_lt]; constructor <;> linarith

/-- Pogosta napaka: razlika 30 dB pomeni 1000-krat večjo jakost, dvakratna jakost doda okoli 3 dB.
trditev: FIZ-SS-3/zvok#napaka-decibeli
besedilo: »razlika $30\,\mathrm{dB}$ pomeni $1000$-krat večjo jakost. Dvakratna jakost doda le okoli $3\,\mathrm{dB}$.« -/
theorem napaka_decibeli (j₁ j₂ : ℝ) (h₁ : 0 < j₁) (h₂ : 0 < j₂) :
    (raven j₂ - raven j₁ = 30 ↔ j₂ / j₁ = 1000) ∧ |raven (2 * j₁) - raven j₁ - 3| < 0.05 := by
  refine ⟨?_, dvojna_jakost j₁ h₁⟩
  have := razlika_iff j₁ j₂ 3 h₁ h₂
  norm_num at this; exact this

example := napaka_decibeli 1 2 one_pos two_pos

/-- Pogosta napaka: površina krogle raste s kvadratom polmera, zato je dvakrat dlje jakost četrtina, ne polovica.
trditev: FIZ-SS-3/zvok#napaka-pol-jakosti
besedilo: »Energija se razleze po površini krogle, ki raste s kvadratom polmera. Dvakrat dlje je jakost štirikrat manjša.« -/
theorem napaka_pol_jakosti (P r : ℝ) (hP : 0 < P) (hr : 0 < r) :
    krogla (2 * r) = 4 * krogla r ∧ jak P (2 * r) = jak P r / 4 ∧ jak P (2 * r) ≠ jak P r / 2 := by
  have h := jak_poz hP hr
  have e := (kvadrat_razdalje P r 1).1
  exact ⟨by unfold krogla; ring, e, by rw [e]; intro hh; linarith⟩

example := napaka_pol_jakosti 1 1 one_pos one_pos

/-- Pogosta napaka: slišana frekvenca ni odvisna od razdalje X; mirujoče vozilo slišimo s pravo frekvenco.
trditev: FIZ-SS-3/zvok#napaka-blizina
besedilo: »Frekvenca je odvisna od smeri in hitrosti gibanja, ne od razdalje. Vozilo, ki stoji tik ob tebi, zveni s svojo pravo frekvenco.« -/
theorem napaka_blizina (c v nu X X' s s' : ℝ) (hc : 0 < c) (h : |v| < c) (hn : 0 < nu) :
    slisana c v 0 X nu s = slisana c v 0 X' nu s' ∧ slisana c 0 0 X nu s = nu := by
  have := abs_lt.1 h
  constructor
  · rw [doppler c v 0 X nu s (by linarith) (by linarith) hn.ne', doppler c v 0 X' nu s' (by linarith) (by linarith) hn.ne']
  · rw [doppler c 0 0 X nu s (by linarith) (by linarith) hn.ne']; field_simp; ring

example := napaka_blizina 340 34 500 0 1 0 0 (by norm_num) (by rw [abs_of_pos] <;> norm_num) (by norm_num)

/-- Povzetek: jakost je P/S, pri točkastem izviru P/(4πr²), dvakrat dlje štirikrat manj.
trditev: FIZ-SS-3/zvok#povzetek-jakost
besedilo: »Jakost zvoka je moč na enoto površine, $j = \dfrac{P}{S}$, enota $\mathrm{W/m^2}$. Za točkast izvir $j = \dfrac{P}{4\pi r^2}$: dvakrat dlje, štirikrat manj.« -/
theorem povzetek_jakost (P r : ℝ) : jak P r = P / krogla r ∧ jak P r = P / (4 * π * r ^ 2) ∧ jak P (2 * r) = jak P r / 4 :=
  ⟨rfl, rfl, (kvadrat_razdalje P r 1).1⟩

/-- Povzetek: +10 dB je desetkratna jakost, +3 dB (na desetinko) dvakratna.
trditev: FIZ-SS-3/zvok#povzetek-raven
besedilo: »Raven jakosti $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$, $j_0 = 10^{-12}\,\mathrm{W/m^2}$. $+10\,\mathrm{dB}$ pomeni desetkratno jakost, $+3\,\mathrm{dB}$ dvakratno.« -/
theorem povzetek_raven (j j' : ℝ) (hj : 0 < j) (hj' : 0 < j') : raven j = 10 * Real.logb 10 (j / j0) ∧ j0 = 10 ^ (-12 : ℤ) ∧
    (raven j' - raven j = 10 ↔ j' = 10 * j) ∧ |raven (2 * j) - raven j - 3| < 0.05 := by
  refine ⟨rfl, by norm_num [j0], ?_, dvojna_jakost j hj⟩
  have := razlika_iff j j' 1 hj hj'
  rw [div_eq_iff hj.ne'] at this
  norm_num at this; exact this

example := povzetek_raven 1 1 one_pos one_pos

/-- Povzetek: vsi Dopplerjevi obrazci z višjim oziroma nižjim tonom.
trditev: FIZ-SS-3/zvok#povzetek-doppler
besedilo: »Dopplerjev pojav: izvir se približuje, $\nu' = \nu\,\dfrac{c}{c - v}$ (za $v < c$, višji ton); oddaljuje, $c + v$ (nižji ton). Gibajoči se opazovalec: $\nu' = \nu\,\dfrac{c \pm u}{c}$.« -/
theorem povzetek_doppler (c v u X nu s : ℝ) (hv : 0 < v) (h : v < c) (hu : 0 ≤ u) (hu' : u < c) (hn : 0 < nu) :
    slisana c v 0 X nu s = nu * (c / (c - v)) ∧ nu < slisana c v 0 X nu s ∧ slisana c (-v) 0 X nu s = nu * (c / (c + v)) ∧
      slisana c (-v) 0 X nu s < nu ∧ slisana c 0 u X nu s = nu * ((c + u) / c) ∧ slisana c 0 (-u) X nu s = nu * ((c - u) / c) := by
  have a := priblizevanje c v X nu s hv.le h hn.ne'
  have b := oddaljevanje c v X nu s hv.le (hv.trans h) hn.ne'
  have k := visji_nizji c v nu hv h hn
  have o := gibajoci_opazovalec c u X nu s hu hu' hn
  exact ⟨a, by rw [a]; exact k.1, b, by rw [b]; exact k.2, o.2.1, o.2.2⟩

example := povzetek_doppler 340 34 20 0 500 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: stožec obstaja natanko pri v > c in ima sin α = c/v.
trditev: FIZ-SS-3/zvok#povzetek-mach
besedilo: »Nadzvočni izvir ($v > c$) vleče za seboj Machov stožec: $\sin\alpha = \dfrac{c}{v}$« -/
theorem povzetek_mach (c v t : ℝ) (hc : 0 < c) (hv : 0 < v) :
    (∃ α, 0 < α ∧ α < π / 2 ∧ ∀ s < t, odPlasca v s t α = c * (t - s)) ↔ c < v ∧ ∃ α, 0 < α ∧ α < π / 2 ∧ sin α = c / v := by
  constructor
  · rintro ⟨α, h0, h1, h⟩
    have e := (mach_iff c v t α hc hv h0 h1).1 h
    refine ⟨?_, α, h0, h1, e⟩
    have : sin α < 1 := by
      rw [← sin_pi_div_two]; exact sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) le_rfl h1
    rw [e, div_lt_one hv] at this; exact this
  · rintro ⟨-, α, h0, h1, e⟩
    exact ⟨α, h0, h1, (mach_iff c v t α hc hv h0 h1).2 e⟩

example := povzetek_mach 340 500 0 (by norm_num) (by norm_num)

/-! ## Korak za korakom -/

/-- Korak 1: razmerje jakosti in praga.
trditev: FIZ-SS-3/zvok#korak-razmerje
besedilo: »Deli s pragom: $\dfrac{j}{j_0} = \dfrac{3{,}2 \cdot 10^{-5}}{10^{-12}} = 3{,}2 \cdot 10^{7}$.« -/
theorem korak_razmerje : 3.2 * 10 ^ (-5 : ℤ) / j0 = 3.2 * 10 ^ 7 := by norm_num [j0]

/-- log₁₀(3,2·10⁷) med 7,5 in 7,55.
pomozno -/
theorem log_32 : 7.5 < Real.logb 10 (3.2 * 10 ^ 7) ∧ Real.logb 10 (3.2 * 10 ^ 7) < 7.55 := by
  have a := log_sp (3.2 * 10 ^ 7) 2 15 (by norm_num) (by norm_num)
  have b := log_zg (3.2 * 10 ^ 7) 20 151 (by norm_num) (by norm_num)
  push_cast at a b; constructor <;> linarith

/-- Korak 2: logaritem na desetinko.
trditev: FIZ-SS-3/zvok#korak-logaritem
besedilo: »$\log(3{,}2 \cdot 10^{7}) \approx 7{,}5$« -/
theorem korak_logaritem : |Real.logb 10 (3.2 * 10 ^ 7) - 7.5| < 0.05 := by
  rw [abs_lt]; constructor <;> linarith [log_32.1, log_32.2]

/-- Korak 3: raven 75 dB (na celo).
trditev: FIZ-SS-3/zvok#korak-raven
besedilo: »Pomnoži z $10\,\mathrm{dB}$: $L \approx 75\,\mathrm{dB}$.« -/
theorem korak_raven : |raven (3.2 * 10 ^ (-5 : ℤ)) - 75| < 0.5 := by
  rw [raven, korak_razmerje, abs_lt]; constructor <;> linarith [log_32.1, log_32.2]

/-- Korak 4: razmerje med 10⁷ in 10⁸ pomeni raven med 70 in 80 dB.
trditev: FIZ-SS-3/zvok#korak-smiselnost
besedilo: »Preveri smiselnost: razmerje je med $10^{7}$ ($70\,\mathrm{dB}$) in $10^{8}$ ($80\,\mathrm{dB}$), zato mora biti raven med $70\,\mathrm{dB}$ in $80\,\mathrm{dB}$.« -/
theorem korak_smiselnost (j : ℝ) (hj : 0 < j) (h1 : 10 ^ 7 < j / j0) (h2 : j / j0 < 10 ^ 8) :
    70 < raven j ∧ raven j < 80 ∧ (10 : ℝ) ^ 7 < 3.2 * 10 ^ 7 ∧ (3.2 * 10 ^ 7 : ℝ) < 10 ^ 8 := by
  have hp : 0 < j / j0 := by have := j0_poz; positivity
  have a := log_sp (j / j0) 1 7 hp (by simpa using h1)
  have b := log_zg (j / j0) 1 8 hp (by simpa using h2)
  push_cast at a b
  unfold raven
  refine ⟨by linarith, by linarith, by norm_num, by norm_num⟩

example := korak_smiselnost (3 * 10 ^ 7 * j0) (krat_poz _ (by norm_num)) (by rw [krat_j0]; norm_num) (by rw [krat_j0]; norm_num)

/-- Dva enaka zvočnika: dvojna jakost doda okoli 3 dB: 73 dB, ne 140 dB.
trditev: FIZ-SS-3/zvok#dva-zvocnika
besedilo: »Ko prižgeš še drugega, se jakost podvoji. Raven se poveča za $10\,\mathrm{dB} \cdot \log 2 \approx 3\,\mathrm{dB}$, torej na okoli $73\,\mathrm{dB}$, ne na $140\,\mathrm{dB}$.« -/
theorem dva_zvocnika (j : ℝ) (hj : 0 < j) (h : raven j = 70) :
    |10 * Real.logb 10 2 - 3| < 0.05 ∧ |raven (j + j) - 73| < 0.05 ∧ raven (j + j) ≠ 140 := by
  have a := dvojna_jakost j hj
  have b := raven_razlika j (2 * j) hj (by positivity)
  rw [mul_div_cancel_right₀ _ hj.ne'] at b
  rw [← two_mul]
  refine ⟨by rw [← b]; exact a, by rw [h] at a; rwa [sub_sub, show (70 + 3 : ℝ) = 73 by norm_num] at a, fun hh => ?_⟩
  rw [hh, h] at a; norm_num at a

example := dva_zvocnika (10 ^ 7 * j0) (krat_poz _ (by norm_num)) (by rw [raven_pot]; norm_num)

/-- Preveritev: pri približevanju je rezultat večji od ν, pri oddaljevanju manjši.
trditev: FIZ-SS-3/zvok#korak-preveri
besedilo: »Preveri: pri približevanju mora biti rezultat večji od $\nu$, pri oddaljevanju manjši.« -/
theorem korak_preveri (c v X nu s : ℝ) (hv : 0 < v) (h : v < c) (hn : 0 < nu) :
    nu < slisana c v 0 X nu s ∧ slisana c (-v) 0 X nu s < nu :=
  ⟨(mimovoznja c v nu hv h hn).2.1 X s, (mimovoznja c v nu hv h hn).2.2.2 X s⟩

example := korak_preveri 340 34 0 500 0 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: 36, 18, 12 je zaporedje pri 1/r, površina krogle pa raste z r², zato je pravo 36, 9, 4.
trditev: FIZ-SS-3/zvok#kviz-ena-skozi-r
besedilo: »Tako bi bilo, če bi jakost padala sorazmerno z $\frac{1}{r}$. Površina krogle pa raste z $r^2$.« -/
theorem kviz_ena_skozi_r (P r : ℝ) (h : jak P 1 = 36) : (36 / 2 : ℝ) = 18 ∧ (36 / 3 : ℝ) = 12 ∧ krogla r = r ^ 2 * krogla 1 ∧
    jak P 2 = 9 ∧ jak P 3 = 4 := by
  have a := jak_krat P 1 2
  have b := jak_krat P 1 3
  rw [mul_one, h] at a b
  rw [a, b]; refine ⟨by norm_num, by norm_num, by unfold krogla; ring, by norm_num, by norm_num⟩

example := kviz_ena_skozi_r (36 * (4 * π * 1 ^ 2)) 1 (by have := pi_pos; unfold jak krogla; field_simp)

/-- Kviz 1: četrtina in devetina jakosti na 1 m.
trditev: FIZ-SS-3/zvok#kviz-jakost
besedilo: »$j = \dfrac{P}{4\pi r^2}$: pri $2\,\mathrm{m}$ je jakost $\frac{1}{4}$, pri $3\,\mathrm{m}$ pa $\frac{1}{9}$ jakosti pri $1\,\mathrm{m}$.« -/
theorem kviz_jakost (P r : ℝ) : jak P r = P / (4 * π * r ^ 2) ∧ jak P 2 = 1 / 4 * jak P 1 ∧ jak P 3 = 1 / 9 * jak P 1 := by
  have a := jak_krat P 1 2
  have b := jak_krat P 1 3
  rw [mul_one] at a b
  exact ⟨rfl, by rw [a]; ring, by rw [b]; ring⟩

/-- Desetkrat večja razdalja zmanjša raven za 20 dB.
pomozno -/
theorem desetkrat_dlje (P r : ℝ) (hP : 0 < P) (hr : 0 < r) :
    jak P (10 * r) = jak P r / 100 ∧ raven (jak P (10 * r)) - raven (jak P r) = -20 := by
  have h := jak_poz hP hr
  have e : jak P (10 * r) = jak P r / 100 := by rw [jak_krat]; norm_num
  refine ⟨e, ?_⟩
  have := (razlika_iff (jak P r / 100) (jak P r) 2 (by positivity) h).2 (by field_simp; norm_num)
  rw [e]; push_cast at this; linarith

/-- Kviz 2: desetkrat dlje: jakost stokrat manjša, −20 dB.
trditev: FIZ-SS-3/zvok#kviz-dvajset
besedilo: »Decibelov ne deliš z razdaljo. Desetkrat večja razdalja zmanjša jakost za faktor $100$, to je $-20\,\mathrm{dB}$.« -/
theorem kviz_dvajset (P r : ℝ) (hP : 0 < P) (hr : 0 < r) :
    jak P (10 * r) = jak P r / 100 ∧ raven (jak P (10 * r)) - raven (jak P r) = -20 := desetkrat_dlje P r hP hr

example := kviz_dvajset 1 1 one_pos one_pos

/-- Kviz 2: 90 dB bi bilo pri desetkrat manjši jakosti, ta pa je stokrat manjša.
trditev: FIZ-SS-3/zvok#kviz-devetdeset
besedilo: »To bi veljalo, če bi jakost padla le desetkrat. Pada pa s kvadratom razdalje, torej stokrat.« -/
theorem kviz_devetdeset (P r j : ℝ) (hr : 0 < r) (hP : 0 < P) (hj : 0 < j) (h : raven (jak P r) = 100) :
    (raven j = 90 ↔ jak P r / j = 10) ∧ jak P (10 * r) = jak P r / 100 := by
  refine ⟨?_, (desetkrat_dlje P r hP hr).1⟩
  have := razlika_iff j (jak P r) 1 hj (jak_poz hP hr)
  norm_num at this
  rw [← this, h]; constructor <;> intro <;> linarith

/-- Izvir, ki na 1 m da 100 dB.
pomozno -/
theorem glasen : raven (jak (0.01 * (4 * π * 1 ^ 2)) 1) = 100 := by
  have hp := pi_pos
  rw [show jak (0.01 * (4 * π * 1 ^ 2)) 1 = 10 ^ 10 * j0 by unfold jak krogla j0; field_simp; norm_num, raven_pot]; norm_num

example := kviz_devetdeset (0.01 * (4 * π * 1 ^ 2)) 1 1 one_pos (by have := pi_pos; positivity) one_pos glasen

/-- Kviz 2: 100 dB na 10 m da 80 dB na 100 m.
trditev: FIZ-SS-3/zvok#kviz-osemdeset
besedilo: »Desetkrat dlje pomeni $10^2 = 100$-krat manjšo jakost, to je dvakrat po $10\,\mathrm{dB}$: $100\,\mathrm{dB} - 20\,\mathrm{dB} = 80\,\mathrm{dB}$.« -/
theorem kviz_osemdeset (P : ℝ) (hP : 0 < P) (h : raven (jak P 10) = 100) :
    (10 : ℝ) ^ 2 = 100 ∧ jak P 100 = jak P 10 / 100 ∧ raven (jak P 100) = 100 - 20 ∧ raven (jak P 100) = 80 := by
  have := desetkrat_dlje P 10 hP (by norm_num)
  rw [show (10 * 10 : ℝ) = 100 by norm_num, h] at this
  exact ⟨by norm_num, this.1, by linarith [this.2], by linarith [this.2]⟩

/-- pomozno -/
theorem glasen10 : 0 < 0.01 * (4 * π * 10 ^ 2) ∧ raven (jak (0.01 * (4 * π * 10 ^ 2)) 10) = 100 := by
  have hp := pi_pos
  refine ⟨by positivity, ?_⟩
  rw [show jak (0.01 * (4 * π * 10 ^ 2)) 10 = 10 ^ 10 * j0 by unfold jak krogla j0; field_simp; norm_num, raven_pot]; norm_num

example := kviz_osemdeset _ glasen10.1 glasen10.2

/-- Kviz 4: 640 Hz > 600 Hz pomeni v > 0: vozilo se približuje.
trditev: FIZ-SS-3/zvok#kviz-priblizuje
besedilo: »Slišana frekvenca je višja od oddane, zato so vrhovi zgoščeni: vozilo se približuje.« -/
theorem kviz_priblizuje (v X s : ℝ) (h0 : -340 < v) (h : v < 340) (e : slisana 340 v 0 X 600 s = 640) : 0 < v :=
  (vozilo_smer 340 v X 600 s h0 h (by norm_num)).1 (by rw [e]; norm_num)

/-- pomozno – podatki z v = 21,25 m/s izpolnijo pogoje -/
theorem kviz_podatki : slisana 340 21.25 0 0 600 0 = 640 := by
  rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num

example := kviz_priblizuje 21.25 0 0 (by norm_num) (by norm_num) kviz_podatki

/-- Kviz 4: obrazec za opazovalca da 23 m/s (na celo), pravi obrazec za izvir pa ne.
trditev: FIZ-SS-3/zvok#kviz-obrazec-opazovalca
besedilo: »To je formula za gibajočega se opazovalca, $\nu' = \nu\,\frac{c + u}{c}$. Tu se giblje izvir, zato velja $\nu' = \nu\,\frac{c}{c - v}$.« -/
theorem kviz_obrazec_opazovalca (u v X s : ℝ) (hu : -340 < u) (hv : 0 ≤ v) (h : v < 340) (e : slisana 340 0 u X 600 s = 640)
    (e' : slisana 340 v 0 X 600 s = 640) : 640 = 600 * ((340 + u) / 340) ∧ |u - 23| < 0.5 ∧ 640 = 600 * (340 / (340 - v)) ∧ v < 22 := by
  rw [doppler 340 0 u X 600 s (by linarith) (by norm_num) (by norm_num), sub_zero] at e
  rw [priblizevanje _ _ _ _ _ hv h (by norm_num)] at e'
  have hu' : u = 68 / 3 := by linarith
  have hv' := (hitrost_iff 340 v 600 640 (by norm_num) h (by norm_num) (by norm_num)).1 e'.symm
  exact ⟨e.symm, by rw [hu', abs_lt]; norm_num, e'.symm, by rw [hv']; norm_num⟩

example := kviz_obrazec_opazovalca (68 / 3) 21.25 0 0 (by norm_num) (by norm_num) (by norm_num)
  (by rw [doppler _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num) kviz_podatki

/-- Kviz 4: hitrost vozila 21 m/s (na celo).
trditev: FIZ-SS-3/zvok#kviz-hitrost
besedilo: »$v = c\left(1 - \dfrac{\nu}{\nu'}\right) = 340\,\mathrm{m/s} \cdot \left(1 - \dfrac{600}{640}\right) \approx 21\,\mathrm{m/s}$.« -/
theorem kviz_hitrost (v X s : ℝ) (hv : 0 ≤ v) (h : v < 340) (e : slisana 340 v 0 X 600 s = 640) :
    v = 340 * (1 - 600 / 640) ∧ |v - 21| < 0.5 := by
  rw [priblizevanje _ _ _ _ _ hv h (by norm_num)] at e
  have := (hitrost_iff 340 v 600 640 (by norm_num) h (by norm_num) (by norm_num)).1 e.symm
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩

example := kviz_hitrost 21.25 0 0 (by norm_num) (by norm_num) kviz_podatki

/-- pomozno -/
theorem sesalnik_raven : 1.0 * 10 ^ (-5 : ℤ) / j0 = 10 ^ 7 ∧ Real.logb 10 (10 ^ 7) = 7 ∧ raven (1.0 * 10 ^ (-5 : ℤ)) = 70 := by
  have a : 1.0 * 10 ^ (-5 : ℤ) / j0 = 10 ^ 7 := by norm_num [j0]
  have b : Real.logb 10 (10 ^ 7) = 7 := by have := (log_iff (10 ^ 7) 7 (by norm_num)).2 rfl; simpa using this
  exact ⟨a, b, by rw [raven, a, b]; norm_num⟩

/-- Kviz 6: brez faktorja 10 dobiš 7 namesto 70.
trditev: FIZ-SS-3/zvok#sesalnik-brez-deset
besedilo: »Pozabil si pomnožiti z $10\,\mathrm{dB}$: $L = 10\,\mathrm{dB} \cdot \log \dfrac{j}{j_0}$.« -/
theorem sesalnik_brez_deset : Real.logb 10 (1.0 * 10 ^ (-5 : ℤ) / j0) = 7 ∧
    10 * Real.logb 10 (1.0 * 10 ^ (-5 : ℤ) / j0) = 70 := by
  rw [sesalnik_raven.1, sesalnik_raven.2.1]; norm_num

/-- Kviz 6: brez deljenja s pragom dobiš −50 namesto 70.
trditev: FIZ-SS-3/zvok#sesalnik-brez-praga
besedilo: »Jakost moraš deliti z $j_0 = 10^{-12}\,\mathrm{W/m^2}$, preden logaritmiraš.« -/
theorem sesalnik_brez_praga : 10 * Real.logb 10 (1.0 * 10 ^ (-5 : ℤ)) = -50 ∧ raven (1.0 * 10 ^ (-5 : ℤ)) = 70 ∧
    j0 = 10 ^ (-12 : ℤ) := by
  refine ⟨?_, sesalnik_raven.2.2, by norm_num [j0]⟩
  have : (1.0 * 10 ^ (-5 : ℤ) : ℝ) = (10 ^ 5)⁻¹ := by norm_num
  rw [this, Real.logb_inv, (log_iff (10 ^ 5) 5 (by norm_num)).2 rfl]; norm_num

/-- Kviz 6: raven sesalnika je natanko 70 dB.
trditev: FIZ-SS-3/zvok#sesalnik
besedilo: »$L = 10\,\mathrm{dB} \cdot \log \dfrac{1{,}0\cdot10^{-5}}{10^{-12}} = 10\,\mathrm{dB} \cdot \log 10^{7} = 70\,\mathrm{dB}$.« -/
theorem sesalnik : raven (1.0 * 10 ^ (-5 : ℤ)) = 10 * Real.logb 10 (1.0 * 10 ^ (-5 : ℤ) / 10 ^ (-12 : ℤ)) ∧
    10 * Real.logb 10 (1.0 * 10 ^ (-5 : ℤ) / 10 ^ (-12 : ℤ)) = 10 * Real.logb 10 (10 ^ 7) ∧
      raven (1.0 * 10 ^ (-5 : ℤ)) = 70 := by
  have e : (10 : ℝ) ^ (-12 : ℤ) = j0 := by norm_num [j0]
  rw [e, sesalnik_raven.1]
  exact ⟨by rw [raven, sesalnik_raven.1], rfl, sesalnik_raven.2.2⟩

/-- Kviz 7: 850 Hz (natanko) slišiš pri približevanju, pri oddaljevanju je v imenovalcu c + v.
trditev: FIZ-SS-3/zvok#resevalno-850
besedilo: »To bi slišal, ko se vozilo približuje. Pri oddaljevanju je v imenovalcu $c + v$.« -/
theorem resevalno_850 (X s : ℝ) : slisana 340 20 0 X 800 s = 850 ∧ slisana 340 (-20) 0 X 800 s = 800 * (340 / (340 + 20)) := by
  refine ⟨?_, oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩
  rw [priblizevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Kviz 7: 753 Hz (na celo) je obrazec za opazovalca, ki se oddaljuje; za izvir velja c/(c + v).
trditev: FIZ-SS-3/zvok#resevalno-753
besedilo: »To je enačba za gibajočega se opazovalca. Tu se giblje izvir: $\nu' = \nu\,\dfrac{c}{c + v}$.« -/
theorem resevalno_753 (X s : ℝ) : |slisana 340 0 (-20) X 800 s - 753| < 0.5 ∧
    slisana 340 (-20) 0 X 800 s = 800 * (340 / (340 + 20)) := by
  refine ⟨?_, oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)⟩
  rw [doppler _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), abs_lt]; norm_num

/-- Kviz 7: 756 Hz (na celo), nižje od 800 Hz.
trditev: FIZ-SS-3/zvok#resevalno
besedilo: »$\nu' = \nu\,\dfrac{c}{c + v} = 800\,\mathrm{Hz} \cdot \dfrac{340}{360} \approx 756\,\mathrm{Hz}$. Ton je nižji, ker se izvir oddaljuje.« -/
theorem resevalno (X s : ℝ) : slisana 340 (-20) 0 X 800 s = 800 * (340 / 360) ∧ |slisana 340 (-20) 0 X 800 s - 756| < 0.5 ∧
    slisana 340 (-20) 0 X 800 s < 800 := by
  rw [oddaljevanje _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), abs_lt]; norm_num

/-- Kot 23,6° iz sinusa 0,40.
pomozno -/
theorem kot_izstrelka (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : sin (st x) = 0.4) : 23.576 < x ∧ x < 23.585 := by
  have a := sin_meja 23.576 0 0.39998 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := sin_meja 23.585 0.4001 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact kot_med x 23.576 23.585 h0 h1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [e]; unfold st; linarith [a.2]) (by rw [e]; unfold st; linarith [b.1])

/-- Kviz 8: kot s kosinusom c/v = 0,4 je 66,4° (na desetinko).
trditev: FIZ-SS-3/zvok#izstrelek-kosinus
besedilo: »To je kot, katerega kosinus je $\dfrac{c}{v}$. Na prilogi je $\sin\alpha = \dfrac{c}{v}$.« -/
theorem izstrelek_kosinus (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : cos (st x) = 340 / 850) : |x - 66.4| < 0.05 := by
  have k := kot_izstrelka (90 - x) (by linarith) (by linarith)
    (by rw [show st (90 - x) = π / 2 - st x by unfold st; ring, sin_pi_div_two_sub, e]; norm_num)
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example : ∃ x : ℝ, |x - 66.4| < 0.05 := by
  obtain ⟨x, h0, h1, e⟩ := kot_obstaja 0.4 (by norm_num) (by norm_num)
  exact ⟨90 - x, izstrelek_kosinus _ (by linarith) (by linarith)
    (by rw [show st (90 - x) = π / 2 - st x by unfold st; ring, cos_pi_div_two_sub, e]; norm_num)⟩

/-- Kviz 8: kot s tangensom 0,4 je 21,8° (na desetinko), pravi kot pa ima sinus c/v.
trditev: FIZ-SS-3/zvok#izstrelek-tangens
besedilo: »Zveza je sinus, ne tangens: $\sin\alpha = \dfrac{c}{v}$.« -/
theorem izstrelek_tangens (x y t : ℝ) (h0 : 0 ≤ x) (h1 : x < 90) (e : tan (st x) = 340 / 850) (hy : 0 < y) (hy' : y < 90)
    (h : ∀ s < t, odPlasca 850 s t (st y) = 340 * (t - s)) : |x - 21.8| < 0.05 ∧ sin (st y) = 340 / 850 := by
  have hp := pi_pos
  refine ⟨?_, (mach_iff 340 850 t (st y) (by norm_num) (by norm_num) (by unfold st; positivity) (by unfold st; nlinarith)).1 h⟩
  have hc : 0 < cos (st x) := cos_pos_of_mem_Ioo ⟨by unfold st; nlinarith, by unfold st; nlinarith⟩
  have hs : sin (st x) = 0.4 * cos (st x) := by
    rw [tan_eq_sin_div_cos, div_eq_iff hc.ne'] at e; rw [e]; norm_num
  have q := sin_sq_add_cos_sq (st x)
  have hs0 : 0 < sin (st x) := by rw [hs]; positivity
  have q2 : sin (st x) ^ 2 * 7.25 = 1 := by rw [hs] at q ⊢; nlinarith
  have a := sin_meja 21.75 0 0.3707 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := sin_meja 21.85 0.372 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := kot_med x 21.75 21.85 h0 h1.le (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by change _ ≤ sin (st 21.75) ∧ sin (st 21.75) ≤ _ at a; nlinarith [a.2])
    (by change _ ≤ sin (st 21.85) ∧ sin (st 21.85) ≤ _ at b; nlinarith [b.1])
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example : ∃ x : ℝ, |x - 21.8| < 0.05 := by
  have hp := pi_pos
  obtain ⟨y, y0, y1, ey⟩ := kot_obstaja 0.4 (by norm_num) (by norm_num)
  have a := arctan_lt_pi_div_two (0.4 : ℝ)
  have b := arctan_pos.2 (by norm_num : (0 : ℝ) < 0.4)
  refine ⟨arctan 0.4 * 180 / π, (izstrelek_tangens (arctan 0.4 * 180 / π) y 0 (by positivity) (by rw [div_lt_iff₀ hp]; linarith)
    (by rw [show st (arctan 0.4 * 180 / π) = arctan 0.4 by unfold st; field_simp, tan_arctan]; norm_num) y0 y1
    ((mach_iff 340 850 0 (st y) (by norm_num) (by norm_num) (by unfold st; positivity) (by unfold st; nlinarith)).2
      (by rw [ey]; norm_num))).1⟩

/-- Kviz 8: celotna odprtina stožca je 2α = 47,2° (na desetinko).
trditev: FIZ-SS-3/zvok#izstrelek-odprtina
besedilo: »To je celotna odprtina stožca. Kot $\alpha$ meriš od smeri gibanja do plašča.« -/
theorem izstrelek_odprtina (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : sin (st x) = 340 / 850) : |2 * x - 47.2| < 0.05 := by
  have k := kot_izstrelka x h0 h1 (by rw [e]; norm_num)
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example : ∃ x : ℝ, |2 * x - 47.2| < 0.05 := by
  obtain ⟨x, h0, h1, e⟩ := kot_obstaja 0.4 (by norm_num) (by norm_num)
  exact ⟨x, izstrelek_odprtina x h0.le h1.le (by rw [e]; norm_num)⟩

/-- Kviz 8: sin α = 0,40 natanko, α = 23,6° (na desetinko).
trditev: FIZ-SS-3/zvok#izstrelek
besedilo: »$\sin\alpha = \dfrac{340}{850} = 0{,}40$, zato je $\alpha \approx 23{,}6°$« -/
theorem izstrelek (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 90) (e : sin (st x) = 340 / 850) : sin (st x) = 0.40 ∧ |x - 23.6| < 0.05 := by
  have k := kot_izstrelka x h0 h1 (by rw [e]; norm_num)
  refine ⟨by rw [e]; norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example : ∃ x : ℝ, |x - 23.6| < 0.05 := by
  obtain ⟨x, h0, h1, e⟩ := kot_obstaja 0.4 (by norm_num) (by norm_num)
  exact ⟨x, (izstrelek x h0.le h1.le (by rw [e]; norm_num)).2⟩

end Evklid.Lekcije.FIZ_SS_3.Zvok
