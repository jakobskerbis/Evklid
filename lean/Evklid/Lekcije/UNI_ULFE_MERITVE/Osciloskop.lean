/-
vir: content/lessons/UNI-ULFE-MERITVE/osciloskop.md
sha256: b5be30f2835664057b829a76ce6dc46b2124e27a7c8cd46375f7c6f981c5f6ad
Model: količine so v osnovnih enotah SI, `mu`, `na`, `pk` so faktorji 10⁻⁶, 10⁻⁹, 10⁻¹²; koti so v radianih, `st` pretvori stopinje. `Urms T u` je koren povprečja u² čez čas T. `Y R C ω` je
admitanca vzporednega para R, C, `razm` razmerje napetosti sonde (delilnik iz admitanc). `H τ ω` = 1/(1 + jωτ) je prenosna funkcija sistema prvega reda, `odz τ t` = 1 − e^(−t/τ) njegov odziv na stopnico
(rešitev enačbe τy' + y = 1, y(0) = 0), pasovna širina B je frekvenca, pri kateri je |H| = 1/√2. Vzorci signala cos(2πft + φ) so vrednosti v časih n/f_s. Celica je v kazalcih zaporedna vezava R_s, R_c, C.
Seštevanje časov vzpona t_m = √(t_s² + t_o²) je predpostavka (lekcija jo navede kot približek). »≈« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi.
Ni v Leanu: izrek o vzorčenju (vzorci pri f_s > 2f_max signal natančno določajo), izvor pravila t_m = √(t_s² + t_o²), uhajanje spektra in okna, proženje in načini, sklopitev AC, ločljivost pretvornika,
napaka efektivne vrednosti pri necelem številu period, razmerje frekvenc 2 : 1, »v resnici« prisotnost motnje in njen izvor, zgodba, risba, analogija, besedila nalog, ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFE_MERITVE.Osciloskop

open Real Filter Topology Set
open scoped Nat

/-! ## Orodje -/

/-- Mikro. -/
noncomputable def mu : ℝ := 1 / 10 ^ 6
/-- Nano. -/
noncomputable def na : ℝ := 1 / 10 ^ 9
/-- Piko. -/
noncomputable def pk : ℝ := 1 / 10 ^ 12
/-- Stopinje v radiane. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Efektivna vrednost čez čas T. -/
noncomputable def Urms (T : ℝ) (u : ℝ → ℝ) : ℝ := √(1 / T * ∫ t in 0..T, u t ^ 2)
/-- Admitanca vzporedne vezave upora R in kondenzatorja C. -/
noncomputable def Y (R C w : ℝ) : ℂ := 1 / (R : ℂ) + (w * C : ℝ) * Complex.I
/-- Razmerje napetosti delilnika: konica R₁ ∥ C₁, vhod R₂ ∥ C₂. -/
noncomputable def razm (R₁ C₁ R₂ C₂ w : ℝ) : ℂ := Y R₁ C₁ w / (Y R₁ C₁ w + Y R₂ C₂ w)
/-- Prenosna funkcija sistema prvega reda. -/
noncomputable def H (T w : ℝ) : ℂ := 1 / (1 + (w * T : ℝ) * Complex.I)
/-- Odziv sistema prvega reda na enotsko stopnico. -/
noncomputable def odz (T t : ℝ) : ℝ := 1 - exp (-t / T)
/-- n-ti vzorec signala cos(2πft + p) pri vzorčevalni frekvenci s. -/
noncomputable def vz (f p s : ℝ) (n : ℕ) : ℝ := cos (2 * π * f * (n / s) + p)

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
/-- pomozno -/
theorem ln9 : 2.19722 < log 9 ∧ log 9 < 2.19723 := by
  constructor
  · rw [Real.lt_log_iff_exp_lt (by norm_num)]
    exact (epz (x := 2.19722) (y := 0.19722) (lo := 1) (hi := 9) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).2
  · rw [Real.log_lt_iff_lt_exp (by norm_num)]
    exact (epz (x := 2.19723) (y := 0.19723) (lo := 9) (hi := 10) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ty]) (by norm_num [ty])).1
/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
/-- pomozno -/
theorem ln9B {B : ℝ} (hB : 0 < B) : |log 9 / (2 * π * B) - 0.35 / B| < 0.0005 / B := by
  have h := ln9; have p := pim
  have e : log 9 / (2 * π * B) - 0.35 / B = (log 9 / (2 * π) - 0.35) / B := by have := pi_pos; field_simp
  rw [e, abs_div, abs_of_pos hB]
  refine div_lt_div_of_pos_right ?_ hB
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by linarith)]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by linarith)]; linarith
/-- pomozno -/
theorem s18 : (0.309016 < sin (st 18) ∧ sin (st 18) < 0.309018) ∧ (0.951056 < cos (st 18) ∧ cos (st 18) < 0.951057) := by
  have e : cos (2 * st 18) = (1 + √5) / 4 := by rw [← Real.cos_pi_div_five]; congr 1; rw [st]; ring
  have h5 : 2.236067 < √5 ∧ √5 < 2.236068 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have p := pim
  have a : 0 < sin (st 18) := sin_pos_of_pos_of_lt_pi (by rw [st]; linarith) (by rw [st]; linarith)
  have b : 0 < cos (st 18) := cos_pos_of_mem_Ioo ⟨by rw [st]; linarith, by rw [st]; linarith⟩
  have c1 : sin (st 18) ^ 2 = (3 - √5) / 8 := by have := cos_two_mul (st 18); have := sin_sq_add_cos_sq (st 18); nlinarith
  have c2 : cos (st 18) ^ 2 = (5 + √5) / 8 := by have := cos_two_mul (st 18); nlinarith
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> by_contra h <;> push Not at h <;> nlinarith
/-- pomozno -/
theorem s36 : (0.062785 < sin (st 3.6) ∧ sin (st 3.6) < 0.0628) ∧ (0.998 < cos (st 3.6) ∧ cos (st 3.6) < 0.99804) := by
  have p := pim
  obtain ⟨x, hx⟩ : ∃ x, x = st 3.6 := ⟨_, rfl⟩
  have h1 : 0.062831 < x ∧ x < 0.062832 := by rw [hx, st]; constructor <;> linarith
  have ha : |x| ≤ 1 := by rw [abs_of_pos (by linarith)]; linarith
  have s := abs_le.1 (Real.sin_bound ha); have c := abs_le.1 (Real.cos_bound ha)
  rw [abs_of_pos (by linarith)] at s c
  have q2 : 0.0039477 < x ^ 2 ∧ x ^ 2 < 0.0039479 := by constructor <;> nlinarith
  have q3 : 0.000248 < x ^ 3 ∧ x ^ 3 < 0.0002481 := by constructor <;> nlinarith
  have q4 : x ^ 4 < 0.0000156 := by nlinarith
  have q5 : 0 < x ^ 5 ∧ x ^ 5 < 0.000001 := ⟨pow_pos (by linarith) 5, by nlinarith [show 0 < x ^ 4 from pow_pos (by linarith) 4]⟩
  rw [← hx]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [s.1, s.2, c.1, c.2, q2.1, q2.2, q3.1, q3.2, q5.1, q5.2]
/-- pomozno -/
theorem s1421 : (0.2486 < sin (st 14.4) ∧ sin (st 14.4) < 0.2488) ∧ (0.3680 < sin (st 21.6) ∧ sin (st 21.6) < 0.3682) := by
  have e1 : st 14.4 = st 18 - st 3.6 := by rw [st, st, st]; ring
  have e2 : st 21.6 = st 18 + st 3.6 := by rw [st, st, st]; ring
  have a := s18; have b := s36
  rw [e1, e2, sin_sub, sin_add]
  generalize sin (st 18) = s at *; generalize cos (st 18) = c at *; generalize sin (st 3.6) = u at *; generalize cos (st 3.6) = v at *
  obtain ⟨⟨a1, a2⟩, a3, a4⟩ := a; obtain ⟨⟨b1, b2⟩, b3, b4⟩ := b
  have k1 : 0.309016 * 0.998 < s * v := by nlinarith
  have k2 : s * v < 0.309018 * 0.99804 := by nlinarith
  have k3 : 0.951056 * 0.062785 < c * u := by nlinarith
  have k4 : c * u < 0.951057 * 0.0628 := by nlinarith
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
/-- pomozno -/
theorem urms_sin {U T : ℝ} (p : ℝ) (hU : 0 ≤ U) (hT : 0 < T) : Urms T (fun t => U * sin (2 * π / T * t + p)) = U / √2 := by
  have hp := pi_pos
  have e : ∫ t in 0..T, (U * sin (2 * π / T * t + p)) ^ 2 = U ^ 2 * (T / 2) := by
    simp only [mul_pow]
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_mul_add (fun x => sin x ^ 2) (by positivity) p, integral_sin_sq]
    have a : 2 * π / T * T + p = p + 2 * π := by field_simp; ring
    rw [a, sin_add_two_pi, cos_add_two_pi, mul_zero, zero_add, smul_eq_mul]
    field_simp; ring
  rw [Urms, e, show 1 / T * (U ^ 2 * (T / 2)) = U ^ 2 / 2 by field_simp, Real.sqrt_div (sq_nonneg U), Real.sqrt_sq hU]
/-- pomozno -/
theorem nabla {R C w : ℝ} (hR : 0 < R) : 0 < (Y R C w).re := by
  have : (Y R C w).re = 1 / R := by simp [Y, ← Complex.ofReal_inv]
  rw [this]; positivity
/-- pomozno -/
theorem raz {R₁ C₁ R₂ C₂ w : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : razm R₁ C₁ R₂ C₂ w = ((R₂ / (R₁ + R₂) : ℝ) : ℂ) ↔ w * (R₁ * C₁ - R₂ * C₂) = 0 := by
  have n : Y R₁ C₁ w + Y R₂ C₂ w ≠ 0 := fun e => by
    have := congrArg Complex.re e
    rw [Complex.add_re, Complex.zero_re] at this
    linarith [nabla (C := C₁) (w := w) h1, nabla (C := C₂) (w := w) h2]
  have c1 : (R₁ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 h1.ne'
  have c2 : (R₂ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 h2.ne'
  have c3 : (R₁ : ℂ) + R₂ ≠ 0 := by rw [← Complex.ofReal_add]; exact Complex.ofReal_ne_zero.2 (by positivity)
  have k : Y R₁ C₁ w * (R₁ + R₂) - R₂ * (Y R₁ C₁ w + Y R₂ C₂ w) = ((w * (R₁ * C₁ - R₂ * C₂) : ℝ) : ℂ) * Complex.I := by
    rw [Y, Y]; push_cast; field_simp; ring
  rw [razm, Complex.ofReal_div, Complex.ofReal_add, div_eq_div_iff n c3, ← sub_eq_zero, k, mul_eq_zero, or_iff_left Complex.I_ne_zero, Complex.ofReal_eq_zero]
/-- pomozno -/
theorem absH (T w : ℝ) : ‖H T w‖ = 1 / √(1 + (w * T) ^ 2) := by
  rw [H, norm_div, norm_one, Complex.norm_def, Complex.normSq_apply]
  congr 2; simp; ring
/-- pomozno -/
theorem mejna {T w : ℝ} (hT : 0 < T) (hw : 0 < w) : ‖H T w‖ = 1 / √2 ↔ w = 1 / T := by
  rw [absH, div_eq_div_iff (by positivity) (by positivity), one_mul, one_mul, eq_comm, Real.sqrt_inj (by positivity) (by norm_num), eq_div_iff hT.ne']
  constructor <;> intro h
  · have : (w * T - 1) * (w * T + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with k | k
    · linarith
    · nlinarith [mul_pos hw hT]
  · rw [h]; norm_num
/-- pomozno -/
theorem dos {T c t : ℝ} (hT : 0 < T) (hc : c < 1) : odz T t = c ↔ t = T * log (1 / (1 - c)) := by
  have h : 0 < 1 - c := by linarith
  rw [odz, one_div, Real.log_inv]
  constructor
  · intro e
    have : log (1 - c) = -t / T := by rw [show 1 - c = exp (-t / T) by linarith, Real.log_exp]
    rw [this]; field_simp
  · rintro rfl
    rw [show -(T * -log (1 - c)) / T = log (1 - c) by field_simp, Real.exp_log h]; ring
/-- pomozno -/
theorem dodz {T : ℝ} (hT : 0 < T) (t : ℝ) : T * deriv (odz T) t + odz T t = 1 := by
  have : HasDerivAt (odz T) (exp (-t / T) / T) t := by
    refine ((((hasDerivAt_id t).neg.div_const T).exp).const_sub 1).congr_deriv ?_
    simp only [id, Pi.neg_apply]; ring
  rw [this.deriv, odz]; field_simp; ring
/-- pomozno -/
theorem zrc (f p : ℝ) {s : ℝ} (hs : 0 < s) (k : ℤ) (n : ℕ) : vz f p s n = vz (f - k * s) p s n := by
  rw [vz, vz, show 2 * π * f * (n / s) + p = 2 * π * (f - k * s) * (n / s) + p + ((k * n : ℤ) : ℝ) * (2 * π) by push_cast; field_simp; ring, cos_add_int_mul_two_pi]
/-- pomozno -/
theorem zrca (f p : ℝ) {s : ℝ} (hs : 0 < s) (k : ℤ) : (∀ n, vz f p s n = vz |f - k * s| p s n) ∨ ∀ n, vz f p s n = vz |f - k * s| (-p) s n := by
  rcases abs_choice (f - k * s) with h | h
  · left; intro n; rw [h]; exact zrc f p hs k n
  · right; intro n; rw [h, zrc f p hs k n, vz, vz, ← cos_neg]; congr 1; ring
/-- Zrcaljena frekvenca pri najbližjem k.
pomozno -/
theorem zrcm (f : ℝ) {s : ℝ} (hs : 0 < s) : |f - round (f / s) * s| ≤ s / 2 ∧ ∀ j : ℤ, |f - round (f / s) * s| ≤ |f - j * s| := by
  have e : ∀ j : ℤ, |f - j * s| = |f / s - j| * s := fun j => by rw [← abs_of_pos hs, ← abs_mul, abs_of_pos hs]; congr 1; field_simp
  constructor
  · rw [e]; nlinarith [abs_sub_round (f / s)]
  · intro j; rw [e, e]; exact mul_le_mul_of_nonneg_right (round_le (f / s) j) hs.le

/-! ## Razlaga: zaslon -/

/-- Napetost od temena do temena: sled na zaslonu sega od y₀ do y₀ + 4,6 razdelka.
trditev: UNI-ULFE-MERITVE/osciloskop#zaslon-upp
besedilo: »Napetost od temena do temena: $4{,}6 \cdot 20\,\mathrm{V} = 92\,\mathrm{V}$.« -/
theorem zaslon_upp (y₀ : ℝ) : 20 * (y₀ + 4.6) - 20 * y₀ = 4.6 * 20 ∧ (4.6 * 20 : ℝ) = 92 := by constructor <;> ring

/-- Perioda in frekvenca.
trditev: UNI-ULFE-MERITVE/osciloskop#zaslon-perioda
besedilo: »Perioda: $5{,}0 \cdot 5\,\mu\mathrm{s} = 25\,\mu\mathrm{s}$, torej frekvenca $40\,\mathrm{kHz}$.« -/
theorem zaslon_perioda : 5.0 * (5 * mu) = 25 * mu ∧ 1 / (25 * mu) = 40 * 10 ^ 3 := by norm_num [mu]

/-- Navpični odklon d(u) je sorazmeren z napetostjo, k_y voltov pa da en razdelek: iz odčitka y = d(u) dobiš u.
trditev: UNI-ULFE-MERITVE/osciloskop#napetost
besedilo: »$$u = k_y \cdot y$$« -/
theorem napetost (d : ℝ → ℝ) (ky u y : ℝ) (hk : ky ≠ 0) (h : ∀ c v, d (c * v) = c * d v) (h1 : d ky = 1) : y = d u ↔ u = ky * y := by
  have e : d u = u / ky := by rw [show u = u / ky * ky by field_simp, h, h1, mul_one]; field_simp
  rw [e, eq_div_iff hk, eq_comm, mul_comm]

example := napetost (fun v => v / 20) 20 92 4.6 (by norm_num) (fun c v => by ring) (by norm_num)

/-- Pika potuje vodoravno enakomerno, en razdelek v času k_x: v legi x je po času t = k_x · x.
trditev: UNI-ULFE-MERITVE/osciloskop#cas
besedilo: »$$t = k_x \cdot x$$« -/
theorem cas (X : ℝ → ℝ) (kx t : ℝ) (hk : kx ≠ 0) (h : ∀ s, HasDerivAt X (1 / kx) s) (h0 : X 0 = 0) : t = kx * X t := by
  have g : ∀ s, HasDerivAt (fun s => X s - 1 / kx * s) 0 s := fun s => ((h s).sub ((hasDerivAt_id s).const_mul (1 / kx))).congr_deriv (by ring)
  have := is_const_of_deriv_eq_zero (fun s => (g s).differentiableAt) (fun s => (g s).deriv) t 0
  simp only [h0, mul_zero, sub_zero] at this
  rw [show X t = 1 / kx * t by linarith]; field_simp

example := cas (fun s => 1 / 5 * s) 5 3 (by norm_num) (fun s => by simpa using (hasDerivAt_id s).const_mul (1 / 5 : ℝ)) (by norm_num)

/-- Frekvenca je število period v enoti časa: n period traja nT.
trditev: UNI-ULFE-MERITVE/osciloskop#frekvenca
besedilo: »Iz periode dobimo frekvenco $f = 1/T$.« -/
theorem frekvenca (T f : ℝ) (n : ℕ) (hn : n ≠ 0) (hf : f = n / (n * T)) : f = 1 / T := by
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hn
  rw [hf, div_mul_eq_div_div, div_self this]

example := frekvenca 0.5 2 3 (by norm_num) (by norm_num)

/-- Sinus z amplitudo U: teme je U, najmanjša vrednost −U, torej U_p = U_pp/2; efektivna vrednost je U/√2. Za pravokotni signal z amplitudo U > 0 je efektivna vrednost U, ne U/√2.
trditev: UNI-ULFE-MERITVE/osciloskop#efektivna
besedilo: »Iz napetosti od temena do temena $U_{pp}$ dobimo temensko vrednost $U_p = U_{pp}/2$. Za sinusni signal je efektivna vrednost $U_p/\sqrt{2}$, za druge oblike pa ne« -/
theorem efektivna (U T p : ℝ) (hU : 0 < U) (hT : 0 < T) : (∀ a b Upp : ℝ, IsGreatest (range fun t => U * sin (2 * π / T * t + p)) a → IsLeast (range fun t => U * sin (2 * π / T * t + p)) b → Upp = a - b → U = Upp / 2) ∧
    Urms T (fun t => U * sin (2 * π / T * t + p)) = U / √2 ∧ Urms T (fun t => if t < T / 2 then U else -U) = U ∧ U ≠ U / √2 := by
  have hp := pi_pos
  have g : ∀ q, ∃ t, 2 * π / T * t + p = q := fun q => ⟨(q - p) * T / (2 * π), by field_simp; ring⟩
  refine ⟨fun a b Upp ha hb hh => ?_, urms_sin p hU.le hT, ?_, ?_⟩
  · have a1 : a = U := ha.unique ⟨by obtain ⟨t, h⟩ := g (π / 2); exact ⟨t, by simp only [h]; simp⟩, by rintro _ ⟨t, rfl⟩; exact mul_le_of_le_one_right hU.le (sin_le_one _)⟩
    have b1 : b = -U := hb.unique ⟨by obtain ⟨t, h⟩ := g (-(π / 2)); exact ⟨t, by simp only [h]; simp⟩, by rintro _ ⟨t, rfl⟩; dsimp only; nlinarith [neg_one_le_sin (2 * π / T * t + p)]⟩
    rw [hh, a1, b1]; ring
  · have : ∀ t : ℝ, (if t < T / 2 then U else -U) ^ 2 = U ^ 2 := fun t => by split_ifs <;> ring
    simp only [Urms, this]
    rw [intervalIntegral.integral_const, smul_eq_mul, sub_zero, show 1 / T * (T * U ^ 2) = U ^ 2 by field_simp, Real.sqrt_sq hU.le]
  · intro h
    have h2 : 1 < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have := div_lt_self hU h2
    linarith

example := (efektivna 1 1 0 one_pos one_pos).2

/-! ## Razlaga: sonda -/

/-- Kompenzirani delilnik: razmerje je pri vseh frekvencah R₂/(R₁ + R₂) natanko tedaj, ko velja pogoj.
trditev: UNI-ULFE-MERITVE/osciloskop#kompenzacija
besedilo: »$$R_1 C_1 = R_2 C_2.$$« -/
theorem kompenzacija (R₁ C₁ R₂ C₂ : ℝ) (h1 : 0 < R₁) (h2 : 0 < R₂) : (∀ w, razm R₁ C₁ R₂ C₂ w = ((R₂ / (R₁ + R₂) : ℝ) : ℂ)) ↔ R₁ * C₁ = R₂ * C₂ := by
  constructor
  · intro h
    have := (raz h1 h2).1 (h 1)
    linarith
  · intro h w
    rw [raz h1 h2, h, sub_self, mul_zero]

example := kompenzacija 9 2 1 18 (by norm_num) (by norm_num)

/-- Dokaz: če je Y₂ = mY₁ pri vseh ω, velja 1/R₂ = m/R₁ in C₂ = mC₁, zato m = R₁/R₂ = C₂/C₁ in pogoj; obratno je pri pogoju razmerje povsod 1/(1 + m) (kondenzatorja nista prazna: C₁, C₂ > 0).
trditev: UNI-ULFE-MERITVE/osciloskop#kompenzacija-dokaz
besedilo: »Admitanci vej sta $Y_1 = 1/R_1 + \mathrm{j}\omega C_1$ in $Y_2 = 1/R_2 + \mathrm{j}\omega C_2$. Razmerje napetosti je $Y_1/(Y_1 + Y_2)$. To je neodvisno od $\omega$, če je $Y_2$ za vse $\omega$ isti večkratnik $Y_1$: $1/R_2 = m/R_1$ in $C_2 = mC_1$. Iz obeh sledi $m = R_1/R_2 = C_2/C_1$, torej $R_1C_1 = R_2C_2$. Obratno, če pogoj velja, je razmerje povsod $1/(1 + m) = R_2/(R_1 + R_2)$.« -/
theorem kompenzacija_dokaz (R₁ C₁ R₂ C₂ : ℝ) (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < C₁) : (∀ w, Y R₁ C₁ w = 1 / R₁ + Complex.I * w * C₁ ∧ Y R₂ C₂ w = 1 / R₂ + Complex.I * w * C₂) ∧
    (∀ m : ℝ, (∀ w, Y R₂ C₂ w = m * Y R₁ C₁ w) ↔ 1 / R₂ = m / R₁ ∧ C₂ = m * C₁) ∧ (∀ m : ℝ, 1 / R₂ = m / R₁ → C₂ = m * C₁ → m = R₁ / R₂ ∧ m = C₂ / C₁ ∧ R₁ * C₁ = R₂ * C₂) ∧
    (R₁ * C₁ = R₂ * C₂ → ∀ w, razm R₁ C₁ R₂ C₂ w = ((1 / (1 + R₁ / R₂) : ℝ) : ℂ) ∧ 1 / (1 + R₁ / R₂) = R₂ / (R₁ + R₂)) := by
  have e : 1 / (1 + R₁ / R₂) = R₂ / (R₁ + R₂) := by field_simp; ring
  have m1 : ∀ m : ℝ, 1 / R₂ = m / R₁ → m = R₁ / R₂ := fun m h => by field_simp at h ⊢; linarith
  refine ⟨fun w => ⟨by rw [Y]; push_cast; ring, by rw [Y]; push_cast; ring⟩, fun m => ⟨fun h => ?_, fun h w => ?_⟩, fun m a b => ?_, fun h w => ⟨by rw [e]; exact (kompenzacija R₁ C₁ R₂ C₂ h1 h2).2 h w, e⟩⟩
  · have a := h 1
    have r := congrArg Complex.re a
    have i := congrArg Complex.im a
    simp [Y, ← Complex.ofReal_inv] at r i
    exact ⟨by rw [one_div, r]; rfl, i⟩
  · apply Complex.ext
    · have := h.1; simp [Y, ← Complex.ofReal_inv]; rw [one_div] at this; rw [this]; rfl
    · simp [Y, ← Complex.ofReal_inv, h.2]; ring
  · have q := m1 m a
    refine ⟨q, by rw [b]; field_simp, ?_⟩
    rw [b, q]; field_simp

example := (kompenzacija_dokaz 9 2 1 18 (by norm_num) (by norm_num) (by norm_num)).2.2.1 9 (by norm_num) (by norm_num)
example := (kompenzacija_dokaz 9 2 1 18 (by norm_num) (by norm_num) (by norm_num)).2.2.2 (by norm_num) 1

/-! ## Razlaga: pasovna širina in čas vzpona -/

/-- pomozno -/
theorem l109 {T : ℝ} : T * log 10 - T * log (10 / 9) = T * log 9 := by
  rw [Real.log_div (by norm_num) (by norm_num)]; ring

/-- Izpeljava časa vzpona: odziv reši τy' + y = 1, y(0) = 0; časa za 10 % in 90 % ter razlika; mejna frekvenca iz |H| = 1/√2.
trditev: UNI-ULFE-MERITVE/osciloskop#cas-vzpona-izpeljava
besedilo: »Odziv na stopnico je $1 - \mathrm{e}^{-t/\tau}$. Do $10\,\%$ preteče $\tau \ln(10/9)$, do $90\,\%$ pa $\tau \ln 10$; razlika je $\tau \ln 9 \approx 2{,}2\,\tau$. Mejna frekvenca je $B = 1/(2\pi\tau)$« -/
theorem cas_vzpona_izpeljava (T : ℝ) (hT : 0 < T) : odz T 0 = 0 ∧ (∀ t, T * deriv (odz T) t + odz T t = 1) ∧ (∀ t, odz T t = 0.1 ↔ t = T * log (10 / 9)) ∧ (∀ t, odz T t = 0.9 ↔ t = T * log 10) ∧
    T * log 10 - T * log (10 / 9) = T * log 9 ∧ |log 9 - 2.2| < 0.05 ∧ ∀ B, 0 < B → (‖H T (2 * π * B)‖ = 1 / √2 ↔ B = 1 / (2 * π * T)) := by
  have h := ln9; have p := pi_pos
  refine ⟨by simp [odz], dodz hT, fun t => ?_, fun t => ?_, l109, by rw [abs_lt]; constructor <;> linarith, fun B hB => ?_⟩
  · rw [dos hT (by norm_num)]; norm_num
  · rw [dos hT (by norm_num)]; norm_num
  · rw [mejna hT (by positivity)]; constructor <;> intro k <;> field_simp at k ⊢ <;> linarith

example := (cas_vzpona_izpeljava 2 two_pos).2.2.2.2.2.2 1 one_pos

/-- Čas vzpona sistema s pasovno širino B: t₁, t₂ sta časa za 10 % in 90 %, B je frekvenca, pri kateri je |H| = 1/√2.
pomozno -/
theorem vzpon {T B t₁ t₂ : ℝ} (hT : 0 < T) (hB : 0 < B) (h : ‖H T (2 * π * B)‖ = 1 / √2) (h1 : odz T t₁ = 0.1) (h2 : odz T t₂ = 0.9) : t₂ - t₁ = log 9 / (2 * π * B) := by
  have k := cas_vzpona_izpeljava T hT
  have p := pi_pos
  rw [(k.2.2.1 t₁).1 h1, (k.2.2.2.1 t₂).1 h2, l109, (k.2.2.2.2.2.2 B hB).1 h]
  field_simp
/-- pomozno -/
theorem vzpon_zgled : ‖H 1 (2 * π * (1 / (2 * π * 1)))‖ = 1 / √2 ∧ odz 1 (1 * log (10 / 9)) = 0.1 ∧ odz 1 (1 * log 10) = 0.9 := by
  have k := cas_vzpona_izpeljava 1 one_pos
  exact ⟨(k.2.2.2.2.2.2 _ (by positivity)).2 rfl, (k.2.2.1 _).2 rfl, (k.2.2.2.1 _).2 rfl⟩

/-- Čas vzpona iz pasovne širine; 0,35 je faktor, zaokrožen na dve decimalki (napaka faktorja je pod 0,0005).
trditev: UNI-ULFE-MERITVE/osciloskop#cas-vzpona
besedilo: »$$t_r = \frac{\ln 9}{2\pi B} \approx \frac{0{,}35}{B}.$$« -/
theorem cas_vzpona (T B t₁ t₂ : ℝ) (hT : 0 < T) (hB : 0 < B) (h : ‖H T (2 * π * B)‖ = 1 / √2) (h1 : odz T t₁ = 0.1) (h2 : odz T t₂ = 0.9) :
    t₂ - t₁ = log 9 / (2 * π * B) ∧ |log 9 / (2 * π * B) - 0.35 / B| < 0.0005 / B := ⟨vzpon hT hB h h1 h2, ln9B hB⟩

example := cas_vzpona 1 _ _ _ one_pos (by positivity) vzpon_zgled.1 vzpon_zgled.2.1 vzpon_zgled.2.2

/-! ## Razlaga: digitalni osciloskop -/

/-- N vzorcev v razmikih 1/f_s.
trditev: UNI-ULFE-MERITVE/osciloskop#okno
besedilo: »Okno zajema traja $T_z = N/f_s$.« -/
theorem okno (N : ℕ) (s : ℝ) : ∑ _i ∈ Finset.range N, 1 / s = N / s := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring

/-- Prekrivanje: vzorci signala s frekvenco f so pri vsakem celem k enaki vzorcem signala z |f − k f_s| (faza kvečjemu zamenja predznak); pri najbližjem k je ta frekvenca najmanjša, največ f_s/2 in zato
manjša od f.
trditev: UNI-ULFE-MERITVE/osciloskop#prekrivanje
besedilo: »Komponenta s frekvenco $f$ nad $f_s/2$ se pokaže na napačni, **zrcaljeni** frekvenci $|f - k f_s|$ (najbližja vrednost za celo število $k$)« -/
theorem prekrivanje (f p s : ℝ) (hs : 0 < s) (hf : s / 2 < f) : (∀ k : ℤ, (∀ n, vz f p s n = vz |f - k * s| p s n) ∨ ∀ n, vz f p s n = vz |f - k * s| (-p) s n) ∧
    (∀ j : ℤ, |f - round (f / s) * s| ≤ |f - j * s|) ∧ |f - round (f / s) * s| ≤ s / 2 ∧ |f - round (f / s) * s| ≠ f :=
  ⟨zrca f p hs, (zrcm f hs).2, (zrcm f hs).1, fun e => by linarith [(zrcm f hs).1]⟩

example := prekrivanje 75 0 100 (by norm_num) (by norm_num)

/-- Razmik sosednjih frekvenc k f_s/N spektra; to so frekvence, ki imajo v oknu celo število k period.
trditev: UNI-ULFE-MERITVE/osciloskop#locljivost
besedilo: »$$\Delta f = \frac{f_s}{N} = \frac{1}{T_z}.$$« -/
theorem locljivost (N : ℕ) (s : ℝ) (hN : N ≠ 0) (hs : 0 < s) (k : ℕ) : ((k + 1 : ℕ) : ℝ) * (s / N) - k * (s / N) = s / N ∧ s / N = 1 / (N / s) ∧ ∀ f : ℝ, f * (N / s) = k ↔ f = k * (s / N) := by
  have : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hN
  refine ⟨by push_cast; ring, by field_simp, fun f => ?_⟩
  constructor <;> intro h
  · rw [← h]; field_simp
  · rw [h]; field_simp

example := locljivost 10000 100000 (by norm_num) (by norm_num) 3

/-- Desetkrat večja f_s pri istem N: ločljivost 100 Hz (preveliko za razliko 60 − 50), okno 10 ms; splošno večja f_s da večji Δf in krajše okno.
trditev: UNI-ULFE-MERITVE/osciloskop#premisli-locljivost
besedilo: »$\Delta f = f_s/N$ bi narasla na $100\,\mathrm{Hz}$, ker bi okno trajalo le $10\,\mathrm{ms}$« -/
theorem premisli_locljivost : (10 * 100000 / 10000 : ℝ) = 100 ∧ (10000 / (10 * 100000) : ℝ) = 10 / 1000 ∧ (100000 / 10000 : ℝ) = 10 ∧ (60 - 50 : ℝ) < 100 ∧
    ∀ N s s' : ℝ, 0 < N → 0 < s → s < s' → s / N < s' / N ∧ N / s' < N / s := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun N s s' hN hs h => ⟨div_lt_div_of_pos_right h hN, div_lt_div_of_pos_left hN hs h⟩⟩

example := premisli_locljivost.2.2.2.2 10 1 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 in 2 -/

/-- Sled sinusa na zaslonu z višino y_pp in dolžino periode x_T da napetost s periodo T = k_x x_T, temensko vrednostjo U_p = U_pp/2, U_pp = k_y y_pp, in efektivno vrednostjo U_p/√2.
pomozno -/
theorem sled {ky kx yp xT : ℝ} (p : ℝ) (h1 : 0 < ky) (h2 : 0 < kx) (h3 : 0 ≤ yp) (h4 : 0 < xT) :
    Function.Periodic (fun t => ky * (yp / 2 * sin (2 * π / xT * (t / kx) + p))) (kx * xT) ∧ IsGreatest (range fun t => ky * (yp / 2 * sin (2 * π / xT * (t / kx) + p))) (ky * yp / 2) ∧
      IsLeast (range fun t => ky * (yp / 2 * sin (2 * π / xT * (t / kx) + p))) (-(ky * yp / 2)) ∧ Urms (kx * xT) (fun t => ky * (yp / 2 * sin (2 * π / xT * (t / kx) + p))) = ky * yp / 2 / √2 := by
  have hp := pi_pos
  have g : ∀ q, ∃ t, 2 * π / xT * (t / kx) + p = q := fun q => ⟨(q - p) * xT * kx / (2 * π), by field_simp; ring⟩
  have c : 0 ≤ ky * (yp / 2) := by positivity
  refine ⟨fun t => ?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · simp only
    rw [show 2 * π / xT * ((t + kx * xT) / kx) + p = 2 * π / xT * (t / kx) + p + 2 * π by field_simp; ring, sin_add_two_pi]
  · obtain ⟨t, h⟩ := g (π / 2); exact ⟨t, by simp only [h]; simp; ring⟩
  · rintro _ ⟨t, rfl⟩; dsimp only; nlinarith [sin_le_one (2 * π / xT * (t / kx) + p)]
  · obtain ⟨t, h⟩ := g (-(π / 2)); exact ⟨t, by simp only [h]; simp; ring⟩
  · rintro _ ⟨t, rfl⟩; dsimp only; nlinarith [neg_one_le_sin (2 * π / xT * (t / kx) + p)]
  · rw [← urms_sin p (by positivity : 0 ≤ ky * yp / 2) (by positivity : 0 < kx * xT)]
    congr 1; funext t
    rw [show 2 * π / xT * (t / kx) = 2 * π / (kx * xT) * t by field_simp]; ring

/-- Sinus z amplitudo U in periodo T: efektivna vrednost; v času 1 opravi 1/T period.
trditev: UNI-ULFE-MERITVE/osciloskop#primer1-obrazci
besedilo: »$f = \dfrac{1}{T}$, $U_{ef} = \dfrac{U_p}{\sqrt{2}}$ (sinus)« -/
theorem primer1_obrazci (U T p : ℝ) (hU : 0 ≤ U) (hT : 0 < T) : (∀ f : ℝ, f * T = 1 ↔ f = 1 / T) ∧ Function.Periodic (fun t => U * sin (2 * π / T * t + p)) T ∧ Urms T (fun t => U * sin (2 * π / T * t + p)) = U / √2 := by
  refine ⟨fun f => (eq_div_iff hT.ne').symm, fun t => ?_, urms_sin p hU hT⟩
  simp only
  rw [show 2 * π / T * (t + T) + p = 2 * π / T * t + p + 2 * π by field_simp; ring, sin_add_two_pi]

example := primer1_obrazci 46 2 0 (by norm_num) (by norm_num)

/-- pomozno -/
theorem p25 : 5.0 * (5 * mu) = 25 * mu ∧ 5 * mu * 5.0 = 25 * mu := by norm_num [mu]

/-- Sled iz naloge (k_x = 5 μs, x_T = 5,0) se ponovi po 25 μs.
trditev: UNI-ULFE-MERITVE/osciloskop#primer1-perioda
besedilo: »Perioda: $T = 5{,}0 \cdot 5\,\mu\mathrm{s} = 25\,\mu\mathrm{s}$.« -/
theorem primer1_perioda (p : ℝ) : 5.0 * (5 * mu) = 25 * mu ∧ Function.Periodic (fun t => 20 * (4.6 / 2 * sin (2 * π / 5.0 * (t / (5 * mu)) + p))) (25 * mu) := by
  have h := (sled (ky := 20) (kx := 5 * mu) (yp := 4.6) (xT := 5.0) p (by norm_num) (by norm_num [mu]) (by norm_num) (by norm_num)).1
  exact ⟨p25.1, by rwa [p25.2] at h⟩

/-- Frekvenca.
trditev: UNI-ULFE-MERITVE/osciloskop#primer1-frekvenca
besedilo: »Frekvenca: $f = 1/(25 \cdot 10^{-6}\,\mathrm{s}) = 40\,000\,\mathrm{Hz} = 40\,\mathrm{kHz}$.« -/
theorem primer1_frekvenca : 1 / (25 * 10⁻¹ ^ 6 : ℝ) = 40000 ∧ (40000 : ℝ) = 40 * 10 ^ 3 := by norm_num

/-- Temenska napetost sledi iz naloge.
trditev: UNI-ULFE-MERITVE/osciloskop#primer1-teme
besedilo: »Od temena do temena: $U_{pp} = 4{,}6 \cdot 20\,\mathrm{V} = 92\,\mathrm{V}$, temenska vrednost je polovica: $U_p = 46\,\mathrm{V}$.« -/
theorem primer1_teme (p : ℝ) : (4.6 * 20 : ℝ) = 92 ∧ (92 / 2 : ℝ) = 46 ∧ IsGreatest (range fun t => 20 * (4.6 / 2 * sin (2 * π / 5.0 * (t / (5 * mu)) + p))) 46 := by
  have h := (sled (ky := 20) (kx := 5 * mu) (yp := 4.6) (xT := 5.0) p (by norm_num) (by norm_num [mu]) (by norm_num) (by norm_num)).2.1
  exact ⟨by norm_num, by norm_num, by rwa [show (20 * 4.6 / 2 : ℝ) = 46 by norm_num] at h⟩

/-- pomozno -/
theorem ef46 : |46 / √2 - 32.5| < 0.05 := by
  have e : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have h : 1.41421 < √2 ∧ √2 < 1.41422 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  rw [show 46 / √2 = 23 * √2 by field_simp; linarith, abs_lt]; constructor <;> linarith

/-- Efektivna napetost.
trditev: UNI-ULFE-MERITVE/osciloskop#primer1-efektivna
besedilo: »Signal je sinusen, zato $U_{ef} = 46\,\mathrm{V}/\sqrt{2} \approx 32{,}5\,\mathrm{V}$.« -/
theorem primer1_efektivna (p : ℝ) : Urms (25 * mu) (fun t => 20 * (4.6 / 2 * sin (2 * π / 5.0 * (t / (5 * mu)) + p))) = 46 / √2 ∧ |46 / √2 - 32.5| < 0.05 := by
  have h := (sled (ky := 20) (kx := 5 * mu) (yp := 4.6) (xT := 5.0) p (by norm_num) (by norm_num [mu]) (by norm_num) (by norm_num)).2.2.2
  exact ⟨by rwa [p25.2, show (20 * 4.6 / 2 : ℝ) = 46 by norm_num] at h, ef46⟩

/-- pomozno -/
theorem casi {ts tO tm : ℝ} (h1 : 0 ≤ ts) (h2 : 0 ≤ tm) : tm = √(ts ^ 2 + tO ^ 2) ↔ ts = √(tm ^ 2 - tO ^ 2) ∧ tO ^ 2 ≤ tm ^ 2 := by
  constructor
  · intro h
    have e : tm ^ 2 = ts ^ 2 + tO ^ 2 := by rw [h, Real.sq_sqrt (by positivity)]
    exact ⟨by rw [e, add_sub_cancel_right, Real.sqrt_sq h1], by rw [e]; nlinarith [sq_nonneg ts]⟩
  · rintro ⟨h, k⟩
    have e : ts ^ 2 = tm ^ 2 - tO ^ 2 := by rw [h, Real.sq_sqrt (by linarith)]
    rw [e, sub_add_cancel, Real.sqrt_sq h2]

/-- Čas vzpona osciloskopa s pasovno širino B (sistem prvega reda) ter seštevanje časov, obrnjeno na pravi čas t_s.
trditev: UNI-ULFE-MERITVE/osciloskop#primer2-obrazca
besedilo: »$t_o \approx \dfrac{0{,}35}{B}$, $t_m = \sqrt{t_s^2 + t_o^2}$« -/
theorem primer2_obrazca (B ts tO tm : ℝ) (hB : 0 < B) (h0 : tO = log 9 / (2 * π * B)) (h1 : 0 ≤ ts) (h2 : 0 ≤ tm) : |tO - 0.35 / B| < 0.0005 / B ∧ (tm = √(ts ^ 2 + tO ^ 2) ↔ ts = √(tm ^ 2 - tO ^ 2) ∧ tO ^ 2 ≤ tm ^ 2) :=
  ⟨by rw [h0]; exact ln9B hB, casi h1 h2⟩

example := primer2_obrazca 1 1 _ 2 one_pos rfl (by norm_num) (by norm_num)

/-- Čas vzpona osciloskopa.
trditev: UNI-ULFE-MERITVE/osciloskop#primer2-to
besedilo: »$t_o = 0{,}35/(100 \cdot 10^6\,\mathrm{Hz}) = 3{,}5\,\mathrm{ns}$« -/
theorem primer2_to : (0.35 / (100 * 10 ^ 6) : ℝ) = 3.5 * na := by norm_num [na]

/-- Pravi čas vzpona (v ns): edini t_s ≥ 0 z 4,2 = √(t_s² + 3,5²).
trditev: UNI-ULFE-MERITVE/osciloskop#primer2-ts
besedilo: »Izrazimo pravi čas: $t_s = \sqrt{t_m^2 - t_o^2} = \sqrt{4{,}2^2 - 3{,}5^2}\,\mathrm{ns} \approx 2{,}32\,\mathrm{ns}$.« -/
theorem primer2_ts : (∀ ts : ℝ, 0 ≤ ts → (4.2 = √(ts ^ 2 + 3.5 ^ 2) ↔ ts = √(4.2 ^ 2 - 3.5 ^ 2))) ∧ |√(4.2 ^ 2 - 3.5 ^ 2) - 2.32| < 0.005 := by
  refine ⟨fun ts h => ?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [casi h (by norm_num)]; norm_num

example := primer2_ts.1 1 (by norm_num)

/-- Želeni čas vzpona osciloskopa.
trditev: UNI-ULFE-MERITVE/osciloskop#primer2-zeleni
besedilo: »Želeni čas vzpona osciloskopa: $t_o' = 2{,}32/3\,\mathrm{ns} \approx 0{,}77\,\mathrm{ns}$.« -/
theorem primer2_zeleni : |(2.32 / 3 : ℝ) - 0.77| < 0.005 ∧ |√(4.2 ^ 2 - 3.5 ^ 2) / 3 - 0.77| < 0.01 := by
  have h := abs_lt.1 primer2_ts.2
  refine ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩

/-- Potrebna pasovna širina.
trditev: UNI-ULFE-MERITVE/osciloskop#primer2-sirina
besedilo: »Potrebna pasovna širina: $B' = 0{,}35/(0{,}77 \cdot 10^{-9}\,\mathrm{s}) \approx 4{,}5 \cdot 10^8\,\mathrm{Hz}$, okoli $450\,\mathrm{MHz}$.« -/
theorem primer2_sirina : |0.35 / (0.77 * 10⁻¹ ^ 9) - 4.5 * 10 ^ 8| < (0.05 * 10 ^ 8 : ℝ) ∧ (4.5 * 10 ^ 8 : ℝ) = 450 * 10 ^ 6 := by norm_num [abs_lt]

/-! ## Primer 3: impedanca celice -/

/-- Kazalec impedance zaporedne vezave R in kondenzatorja z reaktanco X. -/
noncomputable def Zk (R X : ℝ) : ℂ := (R : ℂ) - (X : ℂ) * Complex.I
/-- Kapacitivnost pri 1 kHz iz faznega kota (v stopinjah) in Z = 480. -/
noncomputable def Ck (f : ℝ) : ℝ := 1 / (2 * π * 1000 * (480 * sin (st f)))

/-- Kazalca kanalov sta U₂ = R_s I in U₁ = (R_s + R_c − jX_C) I. Fazni kot, za katerega kanal 2 prehiteva kanal 1, je arg(U₂/U₁) in ima pozitiven sinus; časovni zamik Δt pomeni φ = 360°Δt/T.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-obrazci
besedilo: »$\varphi = 360^\circ \cdot \dfrac{\Delta t}{T}$, $I = \dfrac{U_2}{R_s}$, $Z = \dfrac{U_1}{I}$, $R_s + R_c = Z\cos\varphi$, $X_C = Z\sin\varphi = \dfrac{1}{2\pi f C}$« -/
theorem primer3_obrazci (Rs Rc f C : ℝ) (I : ℂ) (h1 : 0 < Rs) (h2 : 0 ≤ Rc) (h3 : 0 < f) (h4 : 0 < C) (hI : I ≠ 0) (U₁ U₂ : ℂ) (e2 : U₂ = Rs * I) (e1 : U₁ = Zk (Rs + Rc) (1 / (2 * π * f * C)) * I) :
    ‖I‖ = ‖U₂‖ / Rs ∧ ‖Zk (Rs + Rc) (1 / (2 * π * f * C))‖ = ‖U₁‖ / ‖I‖ ∧ Rs + Rc = ‖Zk (Rs + Rc) (1 / (2 * π * f * C))‖ * cos (Complex.arg (U₂ / U₁)) ∧
      1 / (2 * π * f * C) = ‖Zk (Rs + Rc) (1 / (2 * π * f * C))‖ * sin (Complex.arg (U₂ / U₁)) ∧ 0 < sin (Complex.arg (U₂ / U₁)) ∧ ∀ T D t : ℝ, T ≠ 0 → sin (2 * π / T * (t + D)) = sin (2 * π / T * t + st (360 * (D / T))) := by
  have hp := pi_pos
  have nI : ‖I‖ ≠ 0 := norm_ne_zero_iff.2 hI
  obtain ⟨X, hX⟩ : ∃ X, X = 1 / (2 * π * f * C) := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = Rs + Rc := ⟨_, rfl⟩
  have R0 : 0 < R := by rw [hR]; linarith
  have X0 : 0 < X := by rw [hX]; positivity
  rw [← hX, ← hR]; rw [← hX, ← hR] at e1
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z = (R : ℂ) + X * Complex.I := ⟨_, rfl⟩
  have z1 : ‖Zk R X‖ = ‖z‖ := by rw [hz, Complex.norm_def, Complex.norm_def, Complex.normSq_apply, Complex.normSq_apply]; congr 1; simp [Zk]
  have zr : z.re = R := by simp [hz]
  have zi : z.im = X := by simp [hz]
  have pm : Zk R X * z = ((R ^ 2 + X ^ 2 : ℝ) : ℂ) := by rw [Zk, hz]; push_cast; linear_combination -(X : ℂ) ^ 2 * Complex.I_sq
  have q : 0 < R ^ 2 + X ^ 2 := by positivity
  have n0 : Zk R X ≠ 0 := fun e => by rw [e, zero_mul] at pm; exact q.ne' (Complex.ofReal_eq_zero.1 pm.symm)
  have a : U₂ / U₁ = ((Rs / (R ^ 2 + X ^ 2) : ℝ) : ℂ) * z := by
    have q' : (((R ^ 2 + X ^ 2 : ℝ)) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 q.ne'
    rw [e1, e2, mul_div_mul_right _ _ hI, Complex.ofReal_div, div_mul_eq_mul_div, div_eq_div_iff n0 q', ← pm]; ring
  have zn : z ≠ 0 := fun e => by rw [e, Complex.zero_re] at zr; exact R0.ne zr
  rw [a, Complex.arg_real_mul _ (by positivity), z1, Complex.norm_mul_cos_arg, Complex.norm_mul_sin_arg, Complex.sin_arg]
  refine ⟨by rw [e2, norm_mul, Complex.norm_real, Real.norm_of_nonneg h1.le]; field_simp, by rw [e1, norm_mul, z1]; field_simp, zr.symm, zi.symm, by rw [zi]; exact div_pos X0 (norm_pos_iff.2 zn), fun T D t hT => ?_⟩
  congr 1; rw [st]; field_simp; ring

example := primer3_obrazci 100 300 1 1 1 (by norm_num) (by norm_num) one_pos one_pos one_ne_zero _ _ rfl rfl

/-- Časovni zamik in perioda pri 1 kHz.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-zamik
besedilo: »Časovni zamik: $\Delta t = 0{,}5 \cdot 100\,\mu\mathrm{s} = 50\,\mu\mathrm{s}$; perioda je $T = 1\,\mathrm{ms}$.« -/
theorem primer3_zamik : 0.5 * (100 * mu) = 50 * mu ∧ (1 / 1000 : ℝ) = 1 * (1 / 10 ^ 3) := by norm_num [mu]

/-- Fazni kot; kanal 2 (tok) prehiteva kanal 1: reaktanca Z sin φ v modelu R − jX je pozitivna, kar je kapacitivna veja.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-kot
besedilo: »Fazni kot: $\varphi = 360^\circ \cdot 50/1000 = 18^\circ$« -/
theorem primer3_kot : (360 * (50 / 1000) : ℝ) = 18 ∧ 0 < sin (st 18) := ⟨by norm_num, by linarith [s18.1.1]⟩

/-- Amplituda toka.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-tok
besedilo: »Tok: $I = 0{,}50\,\mathrm{V}/100\,\Omega = 5{,}0\,\mathrm{mA}$ (amplituda).« -/
theorem primer3_tok : (0.50 / 100 : ℝ) = 5.0 / 1000 := by norm_num

/-- Impedanca celote.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-impedanca
besedilo: »Impedanca celote: $Z = 2{,}40\,\mathrm{V}/0{,}0050\,\mathrm{A} = 480\,\Omega$.« -/
theorem primer3_impedanca : (2.40 / 0.0050 : ℝ) = 480 ∧ (0.0050 : ℝ) = 0.50 / 100 := by norm_num

/-- Delovni del.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-delovni
besedilo: »Delovni del: $Z\cos 18^\circ \approx 456{,}5\,\Omega$; od tega odštejemo merilni upor: $R_c \approx 456{,}5\,\Omega - 100\,\Omega = 356{,}5\,\Omega$.« -/
theorem primer3_delovni : |480 * cos (st 18) - 456.5| < 0.05 ∧ (456.5 - 100 : ℝ) = 356.5 ∧ ∀ Rc, 100 + Rc = 480 * cos (st 18) → |Rc - 356.5| < 0.05 := by
  have h := s18.2
  refine ⟨by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by norm_num, fun Rc e => by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩

example := primer3_delovni.2.2 (480 * cos (st 18) - 100) (by ring)

/-- pomozno -/
theorem ck {f a b lo hi : ℝ} (h1 : a < sin (st f)) (h2 : sin (st f) < b) (ha : 0 < a) (hlo : 0 < lo) (l : lo * (2 * 3.141593 * 1000 * (480 * b)) < 1) (r : 1 < hi * (2 * 3.141592 * 1000 * (480 * a))) :
    lo < Ck f ∧ Ck f < hi := by
  have p := pim
  have q : 0 < sin (st f) := ha.trans h1
  have hhi : 0 < hi := by by_contra h; push Not at h; nlinarith [mul_nonneg (neg_nonneg.2 h) (show 0 ≤ 2 * 3.141592 * 1000 * (480 * a) by positivity)]
  have k1 : π * sin (st f) < 3.141593 * b := mul_lt_mul'' p.2 h2 pi_pos.le q.le
  have k2 : 3.141592 * a < π * sin (st f) := mul_lt_mul'' p.1 h1 (by norm_num) ha.le
  have d : 0 < 2 * π * 1000 * (480 * sin (st f)) := by have := pi_pos; positivity
  rw [Ck, lt_div_iff₀ d, div_lt_iff₀ d]
  constructor
  · nlinarith
  · nlinarith

/-- Jalovi del in kapacitivnost (z zaokroženo reaktanco 148,3 in natanko).
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-jalovi
besedilo: »Jalovi del: $X_C = Z\sin 18^\circ \approx 148{,}3\,\Omega$, zato $C = 1/(2\pi \cdot 1000 \cdot 148{,}3)\,\mathrm{F} \approx 1{,}07\,\mu\mathrm{F}$.« -/
theorem primer3_jalovi : |480 * sin (st 18) - 148.3| < 0.05 ∧ |1 / (2 * π * 1000 * 148.3) - 1.07 * mu| < 0.005 * mu ∧ |Ck 18 - 1.07 * mu| < 0.005 * mu ∧
    ∀ C, 0 < C → (1 / (2 * π * 1000 * C) = 480 * sin (st 18) ↔ C = Ck 18) := by
  have h := s18.1; have p := pim
  have k := ck (lo := 0.000001066) (hi := 0.000001074) h.1 h.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith [h.1, h.2], ?_, by rw [mu, abs_lt]; constructor <;> linarith [k.1, k.2], fun C hC => ?_⟩
  · rw [mu, abs_lt]
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by linarith)]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by linarith)]; linarith
  · have q : 0 < sin (st 18) := by linarith [h.1]
    have := pi_pos
    rw [Ck, div_eq_iff (by positivity), eq_div_iff (by positivity)]
    constructor <;> intro e <;> linarith

example := primer3_jalovi.2.2.2 1 one_pos

/-- pomozno -/
theorem ckk : (1.329 * mu < Ck 14.4 ∧ Ck 14.4 < 1.3345 * mu) ∧ (0.896 * mu < Ck 21.6 ∧ Ck 21.6 < 0.904 * mu) := by
  have h := s1421
  have a := ck (lo := 0.000001329) (hi := 0.0000013345) h.1.1 h.1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := ck (lo := 0.000000896) (hi := 0.000000904) h.2.1 h.2.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [mu]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [a.1, a.2, b.1, b.2]

/-- Negotovost odčitka.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-negotovost
besedilo: »Negotovost: $\pm 0{,}1$ razdelka je $\pm 10\,\mu\mathrm{s}$ oziroma $\pm 3{,}6^\circ$. Za $\varphi = 14{,}4^\circ$ dobimo $C \approx 1{,}33\,\mu\mathrm{F}$, za $21{,}6^\circ$ pa $C \approx 0{,}90\,\mu\mathrm{F}$.« -/
theorem primer3_negotovost : 0.1 * (100 * mu) = 10 * mu ∧ (360 * (10 / 1000) : ℝ) = 3.6 ∧ (18 - 3.6 : ℝ) = 14.4 ∧ (18 + 3.6 : ℝ) = 21.6 ∧ |Ck 14.4 - 1.33 * mu| < 0.005 * mu ∧ |Ck 21.6 - 0.90 * mu| < 0.005 * mu := by
  have h := ckk
  refine ⟨by ring, by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> rw [mu] at * <;> rw [abs_lt] <;> constructor <;> linarith [h.1.1, h.1.2, h.2.1, h.2.2]

/-- Relativni odstopanji kapacitivnosti.
trditev: UNI-ULFE-MERITVE/osciloskop#primer3-odstopanje
besedilo: »$C$ negotov za okoli $+24\,\%$ oziroma $-16\,\%$« -/
theorem primer3_odstopanje : |Ck 14.4 / Ck 18 - 1 - 0.24| < 0.005 ∧ |Ck 21.6 / Ck 18 - 1 - -0.16| < 0.005 := by
  have e : ∀ f, 0 < sin (st f) → Ck f / Ck 18 = sin (st 18) / sin (st f) := fun f hf => by
    have := pi_pos; have : 0 < sin (st 18) := by linarith [s18.1.1]
    rw [Ck, Ck]; field_simp
  have h := s1421; have k := s18.1
  have a : 0 < sin (st 14.4) := by linarith [h.1.1]
  have b : 0 < sin (st 21.6) := by linarith [h.2.1]
  rw [e _ a, e _ b, sub_sub, sub_sub, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ a]; linarith [h.1.2, k.1]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ a]; linarith [h.1.1, k.2]
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ b]; linarith [h.2.2, k.1]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ b]; linarith [h.2.1, k.2]

/-! ## Primer 4 -/

/-- Obrazci za okno in spekter: frekvence prikaza so k Δf s k ≤ N/2, torej do f_s/2; frekvenca f se pokaže pri |f − k f_s|.
trditev: UNI-ULFE-MERITVE/osciloskop#primer4-obrazci
besedilo: »$T_z = \dfrac{N}{f_s}$, $\Delta f = \dfrac{1}{T_z}$, prikaz do $\dfrac{f_s}{2}$, zrcaljena frekvenca $|f - k f_s|$« -/
theorem primer4_obrazci (N : ℕ) (s : ℝ) (hN : N ≠ 0) (hs : 0 < s) : ∑ _i ∈ Finset.range N, 1 / s = N / s ∧ s / N = 1 / (N / s) ∧ (∀ k : ℕ, k * (s / N) ≤ s / 2 ↔ (k : ℝ) ≤ N / 2) ∧
    ∀ (f p : ℝ) (k : ℤ), (∀ n, vz f p s n = vz |f - k * s| p s n) ∨ ∀ n, vz f p s n = vz |f - k * s| (-p) s n := by
  have h : 0 < (N : ℝ) := Nat.cast_pos.2 (Nat.pos_of_ne_zero hN)
  refine ⟨okno N s, by field_simp, fun k => ?_, fun f p k => zrca f p hs k⟩
  rw [mul_div_assoc', div_le_iff₀ h]
  constructor <;> intro e <;> nlinarith

example := primer4_obrazci 10000 100000 (by norm_num) (by norm_num)

/-- Dolžina okna.
trditev: UNI-ULFE-MERITVE/osciloskop#primer4-okno
besedilo: »Dolžina okna: $T_z = 10\,000/100\,000\,\mathrm{s} = 0{,}1\,\mathrm{s}$.« -/
theorem primer4_okno : (10000 / 100000 : ℝ) = 0.1 := by norm_num

/-- Ločljivost; harmonske komponente brnenja m · 50 Hz so natanko na črtah spektra 5m · Δf.
trditev: UNI-ULFE-MERITVE/osciloskop#primer4-locljivost
besedilo: »Ločljivost: $\Delta f = 1/0{,}1\,\mathrm{s} = 10\,\mathrm{Hz}$« -/
theorem primer4_locljivost : (1 / 0.1 : ℝ) = 10 ∧ ∀ m : ℕ, (m * 50 : ℝ) = (5 * m : ℕ) * (1 / 0.1) := ⟨by norm_num, fun m => by push_cast; ring⟩

/-- pomozno -/
theorem rnd {x : ℝ} {k : ℤ} (h1 : (k : ℝ) - 1 / 2 ≤ x) (h2 : x < k + 1 / 2) : round x = k := by
  rw [round_eq, Int.floor_eq_iff]; constructor <;> linarith

/-- Motnja pri 75 kHz (vse v kHz): najbližji večkratnik f_s je 1 · 100, vzorci so enaki vzorcem signala s 25 kHz.
trditev: UNI-ULFE-MERITVE/osciloskop#primer4-motnja
besedilo: »Prikaz sega do $f_s/2 = 50\,\mathrm{kHz}$. Motnja pri $75\,\mathrm{kHz}$ je nad to mejo, zato se zrcali: $|75 - 100|\,\mathrm{kHz} = 25\,\mathrm{kHz}$« -/
theorem primer4_motnja : (100 / 2 : ℝ) = 50 ∧ (50 : ℝ) < 75 ∧ |(75 : ℝ) - 100| = 25 ∧ round (75 / 100 : ℝ) = 1 ∧ ∀ p n, vz 75 p 100 n = vz 25 (-p) 100 n := by
  refine ⟨by norm_num, by norm_num, by rw [abs_of_neg (by norm_num)]; norm_num, rnd (by norm_num) (by norm_num), fun p n => ?_⟩
  rw [zrc 75 p (by norm_num : (0 : ℝ) < 100) 1 n, vz, vz, ← cos_neg]; congr 1; push_cast; ring

/-! ## Povzetek in za izpit -/

/-- Sinusna sled z višino y_pp in periodo x_T na zaslonu.
trditev: UNI-ULFE-MERITVE/osciloskop#povzetek-casovni
besedilo: »Časovni prikaz: $u = k_y y$, $t = k_x x$; iz periode $f = 1/T$; $U_p = U_{pp}/2$, pri sinusu $U_{ef} = U_p/\sqrt{2}$.« -/
theorem povzetek_casovni (ky kx yp xT p : ℝ) (h1 : 0 < ky) (h2 : 0 < kx) (h3 : 0 ≤ yp) (h4 : 0 < xT) (u : ℝ → ℝ) (hu : ∀ x, u (kx * x) = ky * (yp / 2 * sin (2 * π / xT * x + p))) :
    Function.Periodic u (kx * xT) ∧ (∀ a b Up : ℝ, IsGreatest (range u) a → IsLeast (range u) b → Up = (a - b) / 2 → Up = ky * yp / 2 ∧ Urms (kx * xT) u = Up / √2) ∧
      ∀ f : ℝ, f * (kx * xT) = 1 ↔ f = 1 / (kx * xT) := by
  have e : u = fun t => ky * (yp / 2 * sin (2 * π / xT * (t / kx) + p)) := funext fun t => by rw [← hu]; congr 1; field_simp
  obtain ⟨a1, a2, a3, a4⟩ := sled p h1 h2 h3 h4
  rw [← e] at a1 a2 a3 a4
  refine ⟨a1, fun a b Up ha hb hh => ?_, fun f => (eq_div_iff (by positivity)).symm⟩
  have : Up = ky * yp / 2 := by rw [hh, ha.unique a2, hb.unique a3]; ring
  exact ⟨this, by rw [this, a4]⟩

example := povzetek_casovni 20 5 4.6 5 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (fun t => 20 * (4.6 / 2 * sin (2 * π / 5 * (t / 5) + 0))) (fun x => by rw [mul_div_cancel_left₀ _ (by norm_num : (5 : ℝ) ≠ 0)])

/-- Sonda 10 : 1: razmerje je 1/10 pri vseh frekvencah natanko pri kompenzaciji; upornost obremenitve naraste z 1 na 10 MΩ.
trditev: UNI-ULFE-MERITVE/osciloskop#povzetek-sonda
besedilo: »sonda 10:1 zmanjša obremenitev, kompenzirana je pri $R_1C_1 = R_2C_2$.« -/
theorem povzetek_sonda (R₁ C₁ R₂ C₂ : ℝ) (h2 : 0 < R₂) (h1 : R₁ = 9 * R₂) : ((∀ w, razm R₁ C₁ R₂ C₂ w = ((1 / 10 : ℝ) : ℂ)) ↔ R₁ * C₁ = R₂ * C₂) ∧ R₁ + R₂ = 10 * R₂ := by
  have e : R₂ / (R₁ + R₂) = 1 / 10 := by rw [h1]; field_simp; norm_num
  rw [← e]
  exact ⟨kompenzacija R₁ C₁ R₂ C₂ (by rw [h1]; positivity) h2, by rw [h1]; ring⟩

example := povzetek_sonda 9 2 1 18 one_pos (by norm_num)

/-- Časovni zamik Δt sinusa s periodo T je fazni zamik 360° · Δt/T.
trditev: UNI-ULFE-MERITVE/osciloskop#povzetek-faza
besedilo: »Fazni zamik dveh kanalov: $\varphi = 360^\circ \cdot \Delta t/T$.« -/
theorem povzetek_faza (T D U : ℝ) (hT : T ≠ 0) (t : ℝ) : U * sin (2 * π / T * (t + D)) = U * sin (2 * π / T * t + st (360 * D / T)) := by
  congr 2; rw [st]; field_simp; ring

example := povzetek_faza 1 0.05 0.5 one_ne_zero 3

/-- Pri f ≤ f_max < f_s/2 je med zrcaljenimi frekvencami |f − k f_s| najmanjša f sama (k = 0), sicer prikazana frekvenca ni prava. Da vzorci signal natančno določajo, tu ni dokazano.
trditev: UNI-ULFE-MERITVE/osciloskop#povzetek-digitalno
besedilo: »sicer prekrivanje na $|f - kf_s|$.« -/
theorem povzetek_digitalno (f p s : ℝ) (hs : 0 < s) (h0 : 0 ≤ f) : (∀ k : ℤ, (∀ n, vz f p s n = vz |f - k * s| p s n) ∨ ∀ n, vz f p s n = vz |f - k * s| (-p) s n) ∧
    (s > 2 * f → ∀ k : ℤ, k ≠ 0 → f < |f - k * s|) ∧ (s < 2 * f → ∃ k : ℤ, |f - k * s| < f) := by
  refine ⟨zrca f p hs, fun h k hk => ?_, fun h => ⟨round (f / s), by linarith [(zrcm f hs).1]⟩⟩
  rcases lt_or_gt_of_ne hk with q | q
  · have : (k : ℝ) ≤ -1 := by exact_mod_cast Int.le_sub_one_of_lt q
    rw [abs_of_nonneg (by nlinarith)]; nlinarith
  · have : (1 : ℝ) ≤ k := by exact_mod_cast q
    rw [abs_of_neg (by nlinarith)]; nlinarith

example := (povzetek_digitalno 10 0 50 (by norm_num) (by norm_num)).2.1 (by norm_num) 1 one_ne_zero
example := (povzetek_digitalno 60 0 50 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Spekter N vzorcev: črte k Δf do f_s/2; Δf = f_s/N je 1/T_z in pri dani f_s se manjša z dolžino okna.
trditev: UNI-ULFE-MERITVE/osciloskop#povzetek-fft
besedilo: »sega do $f_s/2$, ločljivost $\Delta f = 1/T_z$« -/
theorem povzetek_fft (N : ℕ) (s Tz : ℝ) (hN : N ≠ 0) (hs : 0 < s) (hT : Tz = ∑ _i ∈ Finset.range N, 1 / s) : s / N = 1 / Tz ∧ (∀ k : ℕ, k * (s / N) ≤ s / 2 ↔ (k : ℝ) ≤ N / 2) := by
  have h := primer4_obrazci N s hN hs
  rw [hT, h.1]; exact ⟨h.2.1, h.2.2.1⟩

example := povzetek_fft 10000 100000 _ (by norm_num) (by norm_num) rfl

/-- Izpeljava za sistem prvega reda: časa za 10 % in 90 % odziva, B iz |H| = 1/√2.
trditev: UNI-ULFE-MERITVE/osciloskop#izpit-cas-vzpona
besedilo: »izpeljavo $t_r \approx 0{,}35/B$ za sistem prvega reda« -/
theorem izpit_cas_vzpona (T B t₁ t₂ : ℝ) (hT : 0 < T) (hB : 0 < B) (h : ‖H T (2 * π * B)‖ = 1 / √2) (h1 : odz T t₁ = 0.1) (h2 : odz T t₂ = 0.9) : |(t₂ - t₁) - 0.35 / B| < 0.0005 / B := by
  rw [vzpon hT hB h h1 h2]; exact ln9B hB

example := izpit_cas_vzpona 1 _ _ _ one_pos (by positivity) vzpon_zgled.1 vzpon_zgled.2.1 vzpon_zgled.2.2

/-! ### Naloga 1 -/

/-- Pogoj kompenzacije, rešen na C₁.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-kompenzacija
besedilo: »a) Pogoj kompenzacije: $C_1 = R_2C_2/R_1 = 10^6 \cdot 20 \cdot 10^{-12}/(9 \cdot 10^6)\,\mathrm{F} \approx 2{,}22\,\mathrm{pF}$.« -/
theorem n1_kompenzacija : (∀ R₁ C₁ R₂ C₂ : ℝ, R₁ ≠ 0 → (R₁ * C₁ = R₂ * C₂ ↔ C₁ = R₂ * C₂ / R₁)) ∧ |10 ^ 6 * 20 * 10⁻¹ ^ 12 / (9 * 10 ^ 6) - 2.22 * pk| < 0.005 * pk := by
  refine ⟨fun R₁ C₁ R₂ C₂ h => by rw [eq_div_iff h, mul_comm C₁], by norm_num [pk, abs_lt]⟩

example := n1_kompenzacija.1 9 2 1 18 (by norm_num)

/-- Zaporedna kondenzatorja (isti naboj, vsota napetosti); s C₁ = 20/9 pF je nadomestna kapacitivnost natanko 2 pF. Brez uporov je admitanca zaporedne vezave jωC.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-zaporedna
besedilo: »$C = C_1C_2/(C_1 + C_2) = 2{,}0\,\mathrm{pF}$.« -/
theorem n1_zaporedna : (∀ C₁ C₂ C q U U₁ U₂ : ℝ, 0 < C₁ → 0 < C₂ → q ≠ 0 → q = C₁ * U₁ → q = C₂ * U₂ → U = U₁ + U₂ → q = C * U → C = C₁ * C₂ / (C₁ + C₂)) ∧
    20 / 9 * pk * (20 * pk) / (20 / 9 * pk + 20 * pk) = 2.0 * pk ∧ (20 / 9 * pk : ℝ) = 10 ^ 6 * (20 * pk) / (9 * 10 ^ 6) := by
  refine ⟨?_, by norm_num [pk], by ring⟩
  intro C₁ C₂ C q U U₁ U₂ h1 h2 hq a b c d
  have e1 : U₁ = q / C₁ := by rw [a]; field_simp
  have e2 : U₂ = q / C₂ := by rw [b]; field_simp
  rw [c, e1, e2] at d
  field_simp at d ⊢
  linarith

example := n1_zaporedna.1 2 2 1 2 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Reaktanca pri 10 MHz; več kot tisočkrat manjša od 10 MΩ.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-reaktanca
besedilo: »$X = 1/(2\pi \cdot 10^7 \cdot 2{,}0 \cdot 10^{-12})\,\Omega \approx 7{,}96\,\mathrm{k\Omega}$« -/
theorem n1_reaktanca : |1 / (2 * π * 10 ^ 7 * 2.0 * 10⁻¹ ^ 12) - 7.96 * 10 ^ 3| < 0.005 * 10 ^ 3 ∧ 1000 * (1 / (2 * π * 10 ^ 7 * 2.0 * 10⁻¹ ^ 12)) < 10 * 10 ^ 6 := by
  have p := pim
  have e : 1 / (2 * π * 10 ^ 7 * 2.0 * 10⁻¹ ^ 12) = 25000 / π := by have := pi_pos; field_simp; norm_num
  rw [e, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ pi_pos]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ pi_pos]; linarith
  · rw [← lt_div_iff₀' (by norm_num), div_lt_iff₀ pi_pos]; linarith

/-- Kapacitivna delitev: na skupnem vozlišču je ob skoku naboj kondenzatorjev enak, C₁(U − v) = C₂v.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-rob
besedilo: »se napetost razdeli kapacitivno: $C_1/(C_1 + C_2) = 3/23 \approx 0{,}130$, torej $5\,\mathrm{V} \cdot 0{,}130 \approx 0{,}65\,\mathrm{V}$.« -/
theorem n1_rob : (∀ C₁ C₂ U v : ℝ, 0 < C₁ → 0 < C₂ → (C₁ * (U - v) = C₂ * v ↔ v = U * (C₁ / (C₁ + C₂)))) ∧ (3 * pk / (3 * pk + 20 * pk) = 3 / 23) ∧ |(3 / 23 : ℝ) - 0.130| < 0.0005 ∧
    (5 * 0.130 : ℝ) = 0.65 ∧ |(5 * (3 / 23) : ℝ) - 0.65| < 0.005 := by
  refine ⟨fun C₁ C₂ U v h1 h2 => ?_, by norm_num [pk], by norm_num [abs_lt], by norm_num, by norm_num [abs_lt]⟩
  rw [mul_div_assoc', eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := n1_rob.1 3 20 5 1 (by norm_num) (by norm_num)

/-- pomozno -/
theorem prehod {R₁ R₂ C₁ C₂ U v₀ : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < C₁) (h4 : 0 < C₂) {T V : ℝ} (hT : T = R₁ * R₂ / (R₁ + R₂) * (C₁ + C₂)) (hV : V = U * (R₂ / (R₁ + R₂))) :
    (∀ t, (U - (V + (v₀ - V) * exp (-t / T))) / R₁ + C₁ * -deriv (fun t => V + (v₀ - V) * exp (-t / T)) t = (V + (v₀ - V) * exp (-t / T)) / R₂ + C₂ * deriv (fun t => V + (v₀ - V) * exp (-t / T)) t) ∧
      Tendsto (fun t => V + (v₀ - V) * exp (-t / T)) atTop (𝓝 V) := by
  have T0 : 0 < T := by rw [hT]; positivity
  constructor
  · intro t
    have d : HasDerivAt (fun t => V + (v₀ - V) * exp (-t / T)) ((v₀ - V) * (exp (-t / T) * (-1 / T))) t := by
      refine (((((hasDerivAt_id t).neg.div_const T).exp).const_mul (v₀ - V)).const_add V).congr_deriv ?_
      simp only [id, Pi.neg_apply]
    rw [d.deriv]
    generalize exp (-t / T) = q
    have k : (C₁ + C₂) / T = 1 / R₁ + 1 / R₂ := by rw [hT]; field_simp; ring
    have m : U / R₁ = V * (1 / R₁ + 1 / R₂) := by rw [hV]; field_simp; ring
    linear_combination m + (v₀ - V) * q * k
  · have a : Tendsto (fun t : ℝ => -t / T) atTop atBot := by
      have := tendsto_id.atTop_div_const T0
      exact (tendsto_neg_atTop_atBot.comp this).congr fun t => by simp [neg_div]
    simpa using ((Real.tendsto_exp_atBot.comp a).const_mul (v₀ - V)).const_add V

/-- Ustaljeno stanje: tok skozi kondenzatorja je nič, tok skozi upora je enak.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-ustaljeno
besedilo: »V ustaljenem stanju odloča uporovni delilnik: $5\,\mathrm{V} \cdot 1/10 = 0{,}50\,\mathrm{V}$.« -/
theorem n1_ustaljeno (v : ℝ) : ((5 - v) / (9 * 10 ^ 6) = v / 10 ^ 6 ↔ v = 5 * (1 / 10)) ∧ (5 * (1 / 10) : ℝ) = 0.50 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Prenihaj z zaokroženo in natančno vrednostjo.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-prenihaj
besedilo: »Prenihaj: $0{,}65/0{,}50 - 1 \approx 0{,}30$, torej okoli $30\,\%$ (točno $30{,}4\,\%$).« -/
theorem n1_prenihaj : (0.65 / 0.50 - 1 : ℝ) = 0.30 ∧ |(5 * (3 / 23) / 0.50 - 1 : ℝ) - 0.304| < 0.0005 := by norm_num [abs_lt]

/-- Napetost v(t) = V + (v₀ − V) e^(−t/τ) izpolnjuje ravnovesje tokov v vozlišču med vejama in gre proti ustaljeni vrednosti V; τ je zmnožek vzporedne upornosti in vsote kapacitivnosti.
trditev: UNI-ULFE-MERITVE/osciloskop#n1-konstanta
besedilo: »Napetost se umiri s časovno konstanto, ki jo določata vzporedni upornosti in vsota kapacitivnosti (Theveninova upornost z vidika kondenzatorjev): $\tau = (R_1 \parallel R_2)(C_1 + C_2) = 0{,}9\,\mathrm{M\Omega} \cdot 23\,\mathrm{pF} \approx 20{,}7\,\mu\mathrm{s}$.« -/
theorem n1_konstanta (R₁ R₂ C₁ C₂ U v₀ T V : ℝ) (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < C₁) (h4 : 0 < C₂) (hT : T = R₁ * R₂ / (R₁ + R₂) * (C₁ + C₂)) (hV : V = U * (R₂ / (R₁ + R₂))) :
    ((∀ t, (U - (V + (v₀ - V) * exp (-t / T))) / R₁ + C₁ * -deriv (fun t => V + (v₀ - V) * exp (-t / T)) t = (V + (v₀ - V) * exp (-t / T)) / R₂ + C₂ * deriv (fun t => V + (v₀ - V) * exp (-t / T)) t) ∧
      Tendsto (fun t => V + (v₀ - V) * exp (-t / T)) atTop (𝓝 V)) ∧ 9 * 10 ^ 6 * (1 * 10 ^ 6) / (9 * 10 ^ 6 + 1 * 10 ^ 6) = (0.9 * 10 ^ 6 : ℝ) ∧ 0.9 * 10 ^ 6 * (3 * pk + 20 * pk) = 20.7 * mu :=
  ⟨prehod h1 h2 h3 h4 hT hV, by norm_num, by norm_num [pk, mu]⟩

example := n1_konstanta 9 1 3 20 5 0.65 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ### Naloga 2 -/

/-- Modul prenosne funkcije.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-prenosna
besedilo: »Nizkoprepustni sistem prvega reda ima prenosno funkcijo $1/(1 + \mathrm{j}\omega\tau)$; njen modul pade na $1/\sqrt{2}$ pri $\omega\tau = 1$, torej $B = 1/(2\pi\tau)$.« -/
theorem n2_prenosna (T : ℝ) (hT : 0 < T) : (∀ w, H T w = 1 / (1 + Complex.I * w * T)) ∧ (∀ w, 0 < w → (‖H T w‖ = 1 / √2 ↔ w * T = 1)) ∧ ∀ B, 0 < B → (‖H T (2 * π * B)‖ = 1 / √2 ↔ B = 1 / (2 * π * T)) := by
  refine ⟨fun w => by rw [H]; push_cast; ring_nf, fun w hw => by rw [mejna hT hw, eq_div_iff hT.ne'], (cas_vzpona_izpeljava T hT).2.2.2.2.2.2⟩

example := n2_prenosna 1 one_pos
example := (n2_prenosna 1 one_pos).2.1 1 one_pos

/-- Časa, ko odziv doseže 0,1 in 0,9.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-casa
besedilo: »Odziv na enotsko stopnico je $1 - \mathrm{e}^{-t/\tau}$. Vrednost $0{,}1$ doseže pri $t_1 = \tau\ln(10/9)$, vrednost $0{,}9$ pri $t_2 = \tau\ln 10$.« -/
theorem n2_casa (T : ℝ) (hT : 0 < T) (t : ℝ) : (odz T t = 0.1 ↔ t = T * log (10 / 9)) ∧ (odz T t = 0.9 ↔ t = T * log 10) :=
  ⟨(cas_vzpona_izpeljava T hT).2.2.1 t, (cas_vzpona_izpeljava T hT).2.2.2.1 t⟩

example := n2_casa 2 two_pos 1

/-- Razlika časov.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-razlika
besedilo: »$t_r = t_2 - t_1 = \tau\ln 9 \approx 2{,}197\,\tau$.« -/
theorem n2_razlika (T t₁ t₂ : ℝ) (hT : 0 < T) (h1 : odz T t₁ = 0.1) (h2 : odz T t₂ = 0.9) : t₂ - t₁ = T * log 9 ∧ |log 9 - 2.197| < 0.0005 := by
  have h := ln9
  refine ⟨by rw [((n2_casa T hT t₁).1).1 h1, ((n2_casa T hT t₂).2).1 h2, l109], by rw [abs_lt]; constructor <;> linarith⟩

example := n2_razlika 1 _ _ one_pos vzpon_zgled.2.1 vzpon_zgled.2.2

/-- Vstavljena časovna konstanta.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-vstavljeno
besedilo: »Vstavimo $\tau = 1/(2\pi B)$: $t_r = \ln 9/(2\pi B) \approx 0{,}350/B$.« -/
theorem n2_vstavljeno (T B : ℝ) (hB : 0 < B) (hT : T = 1 / (2 * π * B)) : T * log 9 = log 9 / (2 * π * B) ∧ |log 9 / (2 * π * B) - 0.350 / B| < 0.0005 / B := by
  refine ⟨by rw [hT]; ring, ?_⟩
  have := ln9B hB
  rwa [show (0.350 : ℝ) = 0.35 by norm_num]

example := n2_vstavljeno _ 1 one_pos rfl

/-- pomozno -/
theorem rel {q tO : ℝ} (hq : 0 < q) (ht : 0 < tO) : √((q * tO) ^ 2 + tO ^ 2) / (q * tO) = √(1 + 1 / q ^ 2) := by
  rw [div_eq_iff (by positivity), ← Real.sqrt_sq (show 0 ≤ q * tO by positivity), ← Real.sqrt_mul (by positivity)]
  congr 1
  rw [Real.sqrt_sq (by positivity)]; field_simp

/-- Relativna napaka izmerjenega časa.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-napaka
besedilo: »Naj bo $t_s = q\,t_o$. Relativna napaka je $t_m/t_s - 1 = \sqrt{1 + 1/q^2} - 1$.« -/
theorem n2_napaka (q tO ts tm : ℝ) (hq : 0 < q) (ht : 0 < tO) (h : ts = q * tO) (hm : tm = √(ts ^ 2 + tO ^ 2)) : tm / ts - 1 = √(1 + 1 / q ^ 2) - 1 := by rw [hm, h, rel hq ht]

example := n2_napaka 3 1 _ _ (by norm_num) one_pos rfl rfl

/-- pomozno -/
theorem mejaq {q : ℝ} (hq : 0 < q) : (√(1 + 1 / q ^ 2) ≤ 1.05 ↔ 1 / q ^ 2 ≤ 0.1025) ∧ (1 / q ^ 2 ≤ 0.1025 ↔ 1 / √0.1025 ≤ q) := by
  constructor
  · rw [Real.sqrt_le_left (by norm_num)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · have s : 0 < √(0.1025 : ℝ) := Real.sqrt_pos.2 (by norm_num)
    rw [div_le_iff₀ (by positivity), div_le_iff₀ s, ← Real.sqrt_sq hq.le, ← Real.sqrt_mul (sq_nonneg q), Real.sqrt_sq hq.le, Real.one_le_sqrt, mul_comm]
/-- pomozno -/
theorem q312 : |1 / √0.1025 - 3.123| < 0.0005 := by
  have h : 0.320156 < √(0.1025 : ℝ) ∧ √(0.1025 : ℝ) < 0.320157 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
  have s : 0 < √(0.1025 : ℝ) := by linarith [h.1]
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ s]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ s]; linarith

/-- Pogoj za največ 5 % napake; natančna meja je q ≥ 1/√0,1025 ≈ 3,123, zaokroženo navzgor na dve decimalki 3,13: pri 3,13 pogoj velja, pri 3,12 še ne.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-pogoj
besedilo: »Pogoj $\sqrt{1 + 1/q^2} \le 1{,}05$ da $1/q^2 \le 1{,}1025 - 1 = 0{,}1025$, torej $q \ge 3{,}13$.« -/
theorem n2_pogoj : (1.05 ^ 2 : ℝ) = 1.1025 ∧ (1.1025 - 1 : ℝ) = 0.1025 ∧ (∀ q : ℝ, 0 < q → (√(1 + 1 / q ^ 2) ≤ 1.05 ↔ 1 / q ^ 2 ≤ 0.1025) ∧ (1 / q ^ 2 ≤ 0.1025 ↔ q ≥ 1 / √0.1025)) ∧ |1 / √0.1025 - 3.123| < 0.0005 ∧
    √(1 + 1 / 3.13 ^ 2) ≤ 1.05 ∧ ¬ √(1 + 1 / 3.12 ^ 2) ≤ 1.05 :=
  ⟨by norm_num, by norm_num, fun _ h => mejaq h, q312, (mejaq (by norm_num)).1.2 (by norm_num), fun h => absurd ((mejaq (by norm_num)).1.1 h) (by norm_num)⟩

example := n2_pogoj.2.2.1 4 (by norm_num)

/-- pomozno -/
theorem nap35 : |√(1 + 1 / 3 ^ 2) - 1 - 0.054| < 0.0005 ∧ |√(1 + 1 / 5 ^ 2) - 1 - 0.020| < 0.0005 := by
  have a := abs_lt.1 (kor (1 + 1 / 3 ^ 2) 1.054 0.0005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have b := abs_lt.1 (kor (1 + 1 / 5 ^ 2) 1.020 0.0005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]

/-- Preverba pri q = 3 in q = 5.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-preverba
besedilo: »Preverba: pri $q = 3$ je napaka $5{,}4\,\%$, pri $q = 5$ pa $2{,}0\,\%$.« -/
theorem n2_preverba : |√(1 + 1 / 3 ^ 2) - 1 - 0.054| < 0.0005 ∧ |√(1 + 1 / 5 ^ 2) - 1 - 0.020| < 0.0005 := nap35

/-- Odgovor: najmanjše razmerje q = t_s/t_o za napako do 5 % je 1/√0,1025 ≈ 3,123, zaokroženo navzgor 3,13 (okoli 3), pri q = 5 je napaka okoli 2 %.
trditev: UNI-ULFE-MERITVE/osciloskop#n2-odgovor
besedilo: »Odgovor: $t_r = \ln 9/(2\pi B) \approx 0{,}35/B$; osciloskop mora biti vsaj okoli $3$-krat hitrejši od signala za napako do $5\,\%$, za napako okoli $2\,\%$ pa $5$-krat.« -/
theorem n2_odgovor (B : ℝ) (hB : 0 < B) : |log 9 / (2 * π * B) - 0.35 / B| < 0.0005 / B ∧ IsLeast {q : ℝ | 0 < q ∧ √(1 + 1 / q ^ 2) - 1 ≤ 0.05} (1 / √0.1025) ∧ |1 / √0.1025 - 3| < 0.5 ∧
    |√(1 + 1 / 5 ^ 2) - 1 - 0.02| < 0.005 := by
  have h := abs_lt.1 q312; have k := abs_lt.1 nap35.2
  have p : 0 < 1 / √(0.1025 : ℝ) := by linarith [h.1]
  have c : ∀ q : ℝ, 0 < q → (√(1 + 1 / q ^ 2) - 1 ≤ 0.05 ↔ 1 / √0.1025 ≤ q) := fun q hq => by
    rw [← (mejaq hq).2, ← (mejaq hq).1]; constructor <;> intro h <;> linarith
  exact ⟨ln9B hB, ⟨⟨p, (c _ p).2 le_rfl⟩, fun q hq => (c q hq.1).1 hq.2⟩, by rw [abs_lt]; constructor <;> linarith [h.1, h.2], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := n2_odgovor 1 one_pos

/-! ## Bolj natančno -/

/-- x = A_x sin a, y = A_y sin(a + φ): točke krivulje ustrezajo enačbi elipse (pri sin φ ≠ 0 je kvadratna oblika pozitivno definitna); na navpični osi (x = 0) je |y| = A_y |sin φ|, pri prehodu navzgor pa y₀ = A_y sin φ.
trditev: UNI-ULFE-MERITVE/osciloskop#lissajous
besedilo: »Za dva sinusa iste frekvence z amplitudama $A_x$ in $A_y$ ter faznim zamikom $\varphi$ nastane elipsa. Kjer seka navpično os, je $y_0 = A_y\sin\varphi$, zato $\sin\varphi = y_0/A_y$« -/
theorem lissajous (Ax Ay p : ℝ) (h1 : 0 < Ax) (h2 : 0 < Ay) (hp : sin p ≠ 0) : (∀ a, (Ax * sin a / Ax) ^ 2 - 2 * cos p * (Ax * sin a / Ax) * (Ay * sin (a + p) / Ay) + (Ay * sin (a + p) / Ay) ^ 2 = sin p ^ 2) ∧
    (∀ X Z : ℝ, X ≠ 0 ∨ Z ≠ 0 → 0 < X ^ 2 - 2 * cos p * X * Z + Z ^ 2) ∧ (∀ a, Ax * sin a = 0 → |Ay * sin (a + p)| = Ay * |sin p|) ∧ (∀ a, Ax * sin a = 0 → 0 < cos a → Ay * sin (a + p) = Ay * sin p) ∧
    ∀ y₀, y₀ = Ay * sin p ↔ sin p = y₀ / Ay := by
  have c1 : cos p ^ 2 < 1 := by have := sin_sq_add_cos_sq p; have := sq_pos_of_ne_zero hp; linarith
  have s0 : ∀ a, Ax * sin a = 0 → sin a = 0 := fun a h => (mul_eq_zero.1 h).resolve_left h1.ne'
  refine ⟨fun a => ?_, fun X Z h => ?_, fun a h => ?_, fun a h hc => ?_, fun y => by rw [eq_div_iff h2.ne', mul_comm, eq_comm]⟩
  · rw [mul_div_cancel_left₀ _ h1.ne', mul_div_cancel_left₀ _ h2.ne', sin_add]
    linear_combination sin p ^ 2 * (sin_sq_add_cos_sq a) - sin a ^ 2 * (sin_sq_add_cos_sq p)
  · have e : X ^ 2 - 2 * cos p * X * Z + Z ^ 2 = (X - cos p * Z) ^ 2 + (1 - cos p ^ 2) * Z ^ 2 := by ring
    rw [e]
    rcases eq_or_ne Z 0 with rfl | hZ
    · have := h.resolve_right (fun k => k rfl); have := sq_pos_of_ne_zero this; nlinarith
    · have := mul_pos (sub_pos.2 c1) (sq_pos_of_ne_zero hZ); nlinarith [sq_nonneg (X - cos p * Z)]
  · have s := s0 a h
    have c : |cos a| = 1 := by rw [← Real.sqrt_sq_eq_abs, show cos a ^ 2 = 1 by have := sin_sq_add_cos_sq a; rw [s] at this; linarith, Real.sqrt_one]
    rw [sin_add, s, zero_mul, zero_add, abs_mul, abs_mul, c, one_mul, abs_of_pos h2]
  · have s := s0 a h
    have c : cos a = 1 := by have := sin_sq_add_cos_sq a; rw [s] at this; nlinarith
    rw [sin_add, s, c]; ring

example := lissajous 1 2 (π / 2) one_pos two_pos (by simp)
example := (lissajous 1 2 (π / 2) one_pos two_pos (by simp)).2.2.2.1 0 (by simp) (by simp)
example := (lissajous 1 2 (π / 2) one_pos two_pos (by simp)).2.1 1 0 (by simp)

/-- N vzorcev sinusa z amplitudo U čez natanko m period (N ne deli 2m, torej vsaj 3 vzorci pri eni periodi): izračun iz vzorcev da natanko U/√2.
trditev: UNI-ULFE-MERITVE/osciloskop#efektivna-vzorci
besedilo: »Digitalni osciloskop računa $U_{ef} = \sqrt{\frac{1}{N}\sum u_i^2}$ prek celega števila period« -/
theorem efektivna_vzorci (N m : ℕ) (U p : ℝ) (hN : N ≠ 0) (hm : ¬ N ∣ 2 * m) (hU : 0 ≤ U) : √(1 / N * ∑ i ∈ Finset.range N, (U * sin (2 * π * m * (i / N) + p)) ^ 2) = U / √2 := by
  have n0 : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have n1 : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have pc : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 pi_pos.ne'
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z = Complex.exp (2 * π * Complex.I * ((2 * m : ℕ) / N)) := ⟨_, rfl⟩
  have z1 : z ≠ 1 := fun e => by
    rw [hz, Complex.exp_eq_one_iff] at e
    obtain ⟨k, hk⟩ := e
    have h2 : ((2 * m : ℕ) : ℂ) = k * N := by
      have : (2 * π * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
      have h3 : ((2 * m : ℕ) : ℂ) / N = k := mul_left_cancel₀ this (by rw [hk]; ring)
      rw [← h3]; field_simp
    have h4 : ((2 * m : ℕ) : ℤ) = k * N := by exact_mod_cast h2
    exact hm (Int.natCast_dvd_natCast.1 ⟨k, by rw [h4]; ring⟩)
  have zN : z ^ N = 1 := by
    rw [hz, ← Complex.exp_nat_mul, Complex.exp_eq_one_iff]
    exact ⟨(2 * m : ℕ), by push_cast; field_simp⟩
  have g : ∑ i ∈ Finset.range N, z ^ i = 0 := by
    have := mul_geom_sum z N
    rw [zN, sub_self] at this
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 z1)
  have c : ∑ i ∈ Finset.range N, cos (2 * (2 * π * m * (i / N) + p)) = 0 := by
    have e : ∀ i ∈ Finset.range N, cos (2 * (2 * π * m * (i / N) + p)) = (Complex.exp (2 * p * Complex.I) * z ^ i).re := fun i _ => by
      rw [hz, ← Complex.exp_nat_mul, ← Complex.exp_add, ← Complex.exp_ofReal_mul_I_re]
      congr 2; push_cast; field_simp; ring
    rw [Finset.sum_congr rfl e, ← Complex.re_sum, ← Finset.mul_sum, g, mul_zero, Complex.zero_re]
  have s : ∑ i ∈ Finset.range N, (U * sin (2 * π * m * (i / N) + p)) ^ 2 = U ^ 2 * (N / 2) := by
    have e : ∀ i ∈ Finset.range N, (U * sin (2 * π * m * (i / N) + p)) ^ 2 = U ^ 2 * (1 / 2) - U ^ 2 / 2 * cos (2 * (2 * π * m * (i / N) + p)) := fun i _ => by
      rw [cos_two_mul, cos_sq']; ring
    rw [Finset.sum_congr rfl e, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, c, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
  rw [s, show 1 / (N : ℝ) * (U ^ 2 * (N / 2)) = U ^ 2 / 2 by field_simp, Real.sqrt_div (sq_nonneg U), Real.sqrt_sq hU]

example := efektivna_vzorci 8 1 46 0 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Frekvenca iz zaslona.
trditev: UNI-ULFE-MERITVE/osciloskop#kviz-frekvenca
besedilo: »$T = 4{,}0 \cdot 0{,}2\,\mathrm{ms} = 0{,}8\,\mathrm{ms}$, zato $f = 1/T = 1250\,\mathrm{Hz}$.« -/
theorem kviz_frekvenca : (4.0 * (0.2 / 10 ^ 3) : ℝ) = 0.8 / 10 ^ 3 ∧ 1 / (0.8 / 10 ^ 3 : ℝ) = 1250 := by norm_num

/-- Prekompenzirana sonda: razmerje pri visokih frekvencah gre proti C₁/(C₁ + C₂), ki je natanko pri C₁ > R₂C₂/R₁ večje od enosmernega; napetost po skoku U se od U C₁/(C₁ + C₂) umiri na U R₂/(R₁ + R₂).
trditev: UNI-ULFE-MERITVE/osciloskop#kviz-prekompenzirana
besedilo: »Pri $C_1 > R_2C_2/R_1$ visoke frekvence (robovi) pridejo skozi z večjim razmerjem kot enosmerna komponenta; rob preniha in se nato umiri« -/
theorem kviz_prekompenzirana (R₁ C₁ R₂ C₂ : ℝ) (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < C₁) (h4 : 0 < C₂) : (C₁ > R₂ * C₂ / R₁ ↔ C₁ / (C₁ + C₂) > R₂ / (R₁ + R₂)) ∧ razm R₁ C₁ R₂ C₂ 0 = ((R₂ / (R₁ + R₂) : ℝ) : ℂ) ∧
    Tendsto (razm R₁ C₁ R₂ C₂) atTop (𝓝 ((C₁ / (C₁ + C₂) : ℝ) : ℂ)) ∧ ∀ U T : ℝ, T = R₁ * R₂ / (R₁ + R₂) * (C₁ + C₂) →
      Tendsto (fun t => U * (R₂ / (R₁ + R₂)) + (U * (C₁ / (C₁ + C₂)) - U * (R₂ / (R₁ + R₂))) * exp (-t / T)) atTop (𝓝 (U * (R₂ / (R₁ + R₂)))) := by
  refine ⟨?_, (raz h1 h2).2 (zero_mul _), ?_, fun U T hT => (prehod h1 h2 h3 h4 hT rfl).2⟩
  · rw [gt_iff_lt, gt_iff_lt, div_lt_iff₀ h1, div_lt_div_iff₀ (by positivity) (by positivity)]
    constructor <;> intro h <;> nlinarith
  · have a : Tendsto (fun w : ℝ => ((w⁻¹ : ℝ) : ℂ)) atTop (𝓝 0) := by
      have := (Complex.continuous_ofReal.tendsto 0).comp tendsto_inv_atTop_zero
      rw [Complex.ofReal_zero] at this; exact this
    have c0 : ((C₁ : ℂ) + C₂) * Complex.I ≠ 0 := mul_ne_zero (by rw [← Complex.ofReal_add]; exact Complex.ofReal_ne_zero.2 (by positivity)) Complex.I_ne_zero
    have b := ((a.mul_const (1 / (R₁ : ℂ))).add_const ((C₁ : ℂ) * Complex.I)).div ((a.mul_const (1 / (R₁ : ℂ) + 1 / R₂)).add_const (((C₁ : ℂ) + C₂) * Complex.I)) (by simpa using c0)
    rw [zero_mul, zero_add, zero_mul, zero_add, mul_div_mul_right _ _ Complex.I_ne_zero] at b
    rw [Complex.ofReal_div, Complex.ofReal_add]
    refine b.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with w hw
    have w0 : (w : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hw.ne'
    simp only [Pi.div_apply]
    rw [razm, Y, Y, ← mul_div_mul_left _ _ w0]
    push_cast
    congr 1 <;> field_simp <;> ring

example := (kviz_prekompenzirana 9 3 1 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2.2 5 _ rfl

/-- Korak izračuna t_o je pravilen.
trditev: UNI-ULFE-MERITVE/osciloskop#kviz-to
besedilo: »$0{,}35/(200 \cdot 10^6\,\mathrm{Hz}) = 1{,}75\,\mathrm{ns}$ je pravilno.« -/
theorem kviz_to : (0.35 / (200 * 10 ^ 6) : ℝ) = 1.75 * na := by norm_num [na]

/-- Kvadratno seštevanje (v ns): edini t_s ≥ 0 je okoli 1,79; navadno odštevanje da 0,75, kar pogoju ne ustreza.
trditev: UNI-ULFE-MERITVE/osciloskop#kviz-ts
besedilo: »Časa vzpona se seštevata kvadratno: $t_s = \sqrt{2{,}5^2 - 1{,}75^2}\,\mathrm{ns} \approx 1{,}79\,\mathrm{ns}$, ne $0{,}75\,\mathrm{ns}$.« -/
theorem kviz_ts : (∀ ts : ℝ, 0 ≤ ts → (2.5 = √(ts ^ 2 + 1.75 ^ 2) ↔ ts = √(2.5 ^ 2 - 1.75 ^ 2))) ∧ |√(2.5 ^ 2 - 1.75 ^ 2) - 1.79| < 0.005 ∧ (2.5 - 1.75 : ℝ) = 0.75 ∧ √(2.5 ^ 2 - 1.75 ^ 2) ≠ 0.75 := by
  have k := kor (2.5 ^ 2 - 1.75 ^ 2) 1.79 0.005 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun ts h => ?_, k, by norm_num, fun e => ?_⟩
  · rw [casi h (by norm_num)]; norm_num
  · rw [e] at k; norm_num [abs_lt] at k

example := kviz_ts.1 1 (by norm_num)

/-- Pri f_s = 50 (kHz) je prikaz do 25; vsaka višja frekvenca se pokaže pri napačni, 60 kHz pri 10 kHz.
trditev: UNI-ULFE-MERITVE/osciloskop#kviz-zrcaljenje
besedilo: »Pri $f_s = 50\,\mathrm{kS/s}$ prikaz sega le do $25\,\mathrm{kHz}$; višje komponente se pokažejo na napačnih frekvencah« -/
theorem kviz_zrcaljenje : (50 / 2 : ℝ) = 25 ∧ (∀ f : ℝ, 25 < f → |f - round (f / 50) * 50| ≤ 25 ∧ |f - round (f / 50) * 50| ≠ f) ∧ round (60 / 50 : ℝ) = 1 ∧ |(60 : ℝ) - 50| = 10 ∧ ∀ p n, vz 60 p 50 n = vz 10 p 50 n := by
  refine ⟨by norm_num, fun f h => ?_, rnd (by norm_num) (by norm_num), by norm_num, fun p n => ?_⟩
  · have := (zrcm f (by norm_num : (0 : ℝ) < 50)).1
    exact ⟨by linarith, fun e => by linarith⟩
  · rw [zrc 60 p (by norm_num : (0 : ℝ) < 50) 1 n]; norm_num

example := kviz_zrcaljenje.2.1 60 (by norm_num)

end Evklid.Lekcije.UNI_ULFE_MERITVE.Osciloskop
