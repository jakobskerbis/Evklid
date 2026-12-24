/-
vir: content/lessons/UNI-ULFMF-OPTIKA/polarizacija.md
sha256: adb8384d37167582f50ae7f67dfe49319ca16f345a4d253218d49d8a914d3b7f
Model: vzdolž žarka je E vektor v ravnini ℝ × ℝ, kot osi v stopinjah od prve osi (`st` pretvori v radiane), jakost je k·|E|². Polarizator `Pol η a` prepusti projekcijo na svojo os, od nje delež η
gostote toka (idealen: η = 1). Nepolarizirana svetloba je povprečje jakosti po enakomerno porazdeljeni smeri φ na celem krogu (integral), delno polarizirana je vsota nepolariziranega in
linearno polariziranega dela (jakosti se seštejeta, dela nista skladna). Malusov zakon, polovica in verige polarizatorjev so izpeljani iz tega. Pri odboju sta predpostavki lomni zakon in
zveznost tangencialnih komponent E in H na meji (`MejaS`, `MejaP`, µ = 1); Fresnelovi razmerji in Brewstrov zakon sta izpeljana. Na ploščicah se tok ohranja (kar se ne odbije, gre naprej).
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta, »okoli« s povedano mejo.
Ni v Leanu: kaj svetloba je in da je naravna svetloba nepolarizirana; zvok nima polarizacije; zgradba folije, sevanje dipolov, sipanje na nebu, dvolomnost kristalov (lomna količnika sta
podatka); polarizacijska očala in lega Sonca; da je odbita svetloba blizu Brewstrovega kota skoraj povsem polarizirana
(dokazano je pri samem kotu); da krožno polarizirano svetlobo od nepolarizirane loči šele četrtvalna ploščica; LCD, fotoelastičnost, saharimetrija; besedila nalog, vprašanj in risbi.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFMF_OPTIKA.Polarizacija

open Real Filter Topology MeasureTheory

/-! ## Orodje: vrednosti kotnih funkcij -/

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
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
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
/-- pomozno -/ theorem sin_meja' (θ lo hi q : ℝ) (hq : q = (90 - θ) * 3.1415926536 / 180) (h0 : 33 ≤ θ) (h1 : θ ≤ 90) (a : lo < 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 -
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000))) (b : 1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320 +
      ((90 - θ) / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000)) < hi) : lo < sin (st θ) ∧ sin (st θ) < hi := by
  rw [sin_kompl]; exact cos_meja _ lo hi q hq (by linarith) (by linarith) a b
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
/-- pomozno -/ theorem kot {x u : ℝ} (lo hi : ℝ) (h0 : 0 ≤ x) (h9 : x ≤ 90) (h : sin (st x) = u) (l : 0 ≤ lo) (lh : lo ≤ hi) (h' : hi ≤ 90)
    (a : sin (st lo) < u) (b : u < sin (st hi)) : lo < x ∧ x < hi := by
  rw [← h] at a b; exact ⟨(sin_raste_iff l (lh.trans h') h0 h9).1 a, (sin_raste_iff h0 h9 (l.trans lh) h').1 b⟩
/-- pomozno -/ theorem cos_poz {x : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) : 0 < cos (st x) := by
  have hp := pi_pos; refine cos_pos_of_mem_Ioo ⟨?_, ?_⟩ <;> unfold st
  · have : 0 ≤ x * π / 180 := by positivity
    linarith
  · nlinarith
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
/-- Meji za kot z danim tangensom: primerjava s sinusom in kosinusom mejnih kotov.
pomozno -/
theorem ktm {t lo hi : ℝ} (h0 : 0 ≤ lo) (l : lo < 90) (h1 : 0 ≤ hi) (h : hi < 90) (a : sin (st lo) < t * cos (st lo)) (b : t * cos (st hi) < sin (st hi)) : lo < kt t ∧ kt t < hi := by
  have hp := pi_pos
  have k : ∀ x : ℝ, 0 ≤ x → x < 90 → arctan (tan (st x)) = x * π / 180 := fun x h0 h9 => by
    rw [st]; exact arctan_tan (by have : 0 ≤ x * π / 180 := by positivity
                                  linarith) (by nlinarith)
  have p1 := cos_poz h0 l; have p2 := cos_poz h1 h
  constructor
  · have := arctan_strictMono (show tan (st lo) < t by rw [tan_eq_sin_div_cos, div_lt_iff₀ p1]; exact a)
    rw [k lo h0 l] at this; unfold kt; rw [lt_div_iff₀ hp]; linarith
  · have := arctan_strictMono (show t < tan (st hi) by rw [tan_eq_sin_div_cos, lt_div_iff₀ p2]; exact b)
    rw [k hi h1 h] at this; unfold kt; rw [div_lt_iff₀ hp]; linarith
/-- pomozno -/ theorem kt_en {x t : ℝ} (h0 : 0 ≤ x) (h9 : x < 90) (h : tan (st x) = t) : x = kt t := by
  have hp := pi_pos; subst h
  rw [kt, st, arctan_tan (by have : 0 ≤ x * π / 180 := by positivity
                             linarith) (by nlinarith)]; field_simp
/-- pomozno -/ theorem bl {x u e : ℝ} (lo hi : ℝ) (h : lo < x ∧ x < hi) (a : u - e ≤ lo) (b : hi ≤ u + e) : |x - u| < e := by rw [abs_lt]; constructor <;> linarith [h.1, h.2]
/-- pomozno -/ theorem kot_eq {x y : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 90) (hy : 0 ≤ y) (hy' : y ≤ 90) (h : sin (st x) = sin (st y)) : x = y := by
  rcases lt_trichotomy x y with a | a | a
  · exact absurd h (sin_raste hx a hy').ne
  · exact a
  · exact absurd h (sin_raste hy a hx').ne'
/-- pomozno -/ theorem c0 : cos (st 0) = 1 := by simp [st]
/-- pomozno -/ theorem c90 : cos (st 90) = 0 := by rw [show st 90 = π / 2 by unfold st; ring, cos_pi_div_two]
/-- pomozno -/ theorem c30 : cos (st 30) ^ 2 = 3 / 4 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six, div_pow, sq_sqrt (by norm_num)]; norm_num
/-- pomozno -/ theorem c45 : cos (st 45) ^ 2 = 1 / 2 := by rw [show st 45 = π / 4 by unfold st; ring, cos_pi_div_four, div_pow, sq_sqrt (by norm_num)]; norm_num
/-- pomozno -/ theorem c60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/ theorem st_a (x y : ℝ) : st (x + y) = st x + st y := by unfold st; ring
/-- pomozno -/ theorem st_s (x y : ℝ) : st (x - y) = st x - st y := by unfold st; ring
/-- pomozno -/ theorem s_k (x : ℝ) : sin (st (90 - x)) = cos (st x) := by rw [sin_kompl]; congr 2; ring
/-- pomozno -/ theorem c_k (x : ℝ) : cos (st (90 - x)) = sin (st x) := (sin_kompl x).symm

/-! ## Polarizator in Malusov zakon -/

/-- Jakost polja E (k je sorazmernostni faktor). -/
noncomputable def Ja (k : ℝ) (E : ℝ × ℝ) : ℝ := k * (E.1 ^ 2 + E.2 ^ 2)
/-- Linearno polarizirano polje z amplitudo A v smeri φ (radiani). -/
noncomputable def lin (A φ : ℝ) : ℝ × ℝ := (A * cos φ, A * sin φ)
/-- Polarizator z osjo a (stopinje): ostane komponenta vzdolž osi, od nje delež η gostote toka. -/
noncomputable def Pol (η a : ℝ) (E : ℝ × ℝ) : ℝ × ℝ := lin (√η * (E.1 * cos (st a) + E.2 * sin (st a))) (st a)
/-- pomozno -/ theorem ja_lin (k A φ : ℝ) : Ja k (lin A φ) = k * A ^ 2 := by unfold Ja lin; linear_combination k * A ^ 2 * sin_sq_add_cos_sq φ
/-- pomozno -/ theorem pol_lin (η a A φ : ℝ) : Pol η a (lin A φ) = lin (√η * (A * cos (st a - φ))) (st a) := by unfold Pol lin; rw [cos_sub]; congr 2 <;> ring
/-- Razlaga: jakost je sorazmerna s kvadratom amplitude.
trditev: UNI-ULFMF-OPTIKA/polarizacija#jakost-amplituda
besedilo: »Gostota svetlobnega toka (jakost) $I$ je sorazmerna s kvadratom amplitude polja: $I \propto E_0^2$« -/
theorem jakost_amplituda (k A φ s : ℝ) : Ja k (lin A φ) = k * A ^ 2 ∧ Ja k (lin (s * A) φ) = s ^ 2 * Ja k (lin A φ) := by rw [ja_lin, ja_lin]; exact ⟨rfl, by ring⟩
/-- Malusov zakon: idealen polarizator z osjo a, vpadno polje v smeri a + θ; prepuščeno polje je vzdolž osi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#malusov-zakon
besedilo: »$$I = I_0\cos^2\theta,$$« -/
theorem malus (k A a θ : ℝ) : Ja k (Pol 1 a (lin A (st (a + θ)))) = Ja k (lin A (st (a + θ))) * cos (st θ) ^ 2 ∧
    Pol 1 a (lin A (st (a + θ))) = lin (A * cos (st θ)) (st a) := by
  have e : cos (st a - st (a + θ)) = cos (st θ) := by rw [st_a, ← cos_neg]; congr 1; ring
  rw [pol_lin, ja_lin, ja_lin, e, sqrt_one]; exact ⟨by ring, by rw [one_mul]⟩
/-- Razlaga, izpeljava: polje je vsota komponente vzdolž osi in pravokotne; prva ima amplitudo E₀cos θ, druga E₀sin θ, prva gre skozi, druga ne.
trditev: UNI-ULFMF-OPTIKA/polarizacija#malus-izpeljava
besedilo: »**Izpeljava.** Amplitudo $E_0$ razstavimo na komponento vzdolž osi, $E_0\cos\theta$, in pravokotno, $E_0\sin\theta$. Polarizator prepusti le prvo. Ker je $I \propto E^2$, je $I/I_0 = (E_0\cos\theta)^2/E_0^2 = \cos^2\theta$.« -/
theorem malus_izpeljava (k A a θ : ℝ) (hk : 0 < k) (hA : 0 < A) :
    lin A (st (a + θ)) = lin (A * cos (st θ)) (st a) + lin (A * sin (st θ)) (st (a + 90)) ∧ Pol 1 a (lin (A * cos (st θ)) (st a)) = lin (A * cos (st θ)) (st a) ∧
      Pol 1 a (lin (A * sin (st θ)) (st (a + 90))) = 0 ∧ Ja k (Pol 1 a (lin A (st (a + θ)))) / Ja k (lin A (st (a + θ))) = (A * cos (st θ)) ^ 2 / A ^ 2 ∧
        (A * cos (st θ)) ^ 2 / A ^ 2 = cos (st θ) ^ 2 := by
  refine ⟨?_, ?_, ?_, ?_, by field_simp⟩
  · have e : st (a + 90) = st a + π / 2 := by unfold st; ring
    rw [e, st_a]; unfold lin; rw [cos_add, sin_add, sin_add_pi_div_two, cos_add_pi_div_two]; ext <;> simp <;> ring
  · rw [pol_lin]; simp
  · rw [pol_lin, show st a - st (a + 90) = -(π / 2) by unfold st; ring, cos_neg, cos_pi_div_two]; simp [lin]
  · rw [(malus k A a θ).1, ja_lin]; field_simp
example := malus_izpeljava 1 2 0 30 one_pos two_pos
/-- Naloga 2, korak 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-dva-malus
besedilo: »Malusov zakon: za linearno polarizirano svetlobo z gostoto toka $I_0$, katere smer polarizacije oklepa kot $\theta$ s prepustno osjo idealnega polarizatorja, je $I = I_0\cos^2\theta$. Izpeljava: prepuščena je komponenta $E_0\cos\theta$, $I \propto E^2$.« -/
theorem naloga_dva_malus (k A a θ I₀ : ℝ) (h : I₀ = k * A ^ 2) : Ja k (Pol 1 a (lin A (st (a + θ)))) = I₀ * cos (st θ) ^ 2 ∧ Pol 1 a (lin A (st (a + θ))) = lin (A * cos (st θ)) (st a) := by
  rw [(malus k A a θ).1, ja_lin, h]; exact ⟨rfl, (malus k A a θ).2⟩
example := naloga_dva_malus 2 3 10 30 18 (by norm_num)
/-- Preizkus: pri kotu 90° je prepuščeno polje nič; pri 60° je amplituda polovica, gostota toka četrtina.
trditev: UNI-ULFMF-OPTIKA/polarizacija#prekrizana
besedilo: »Nič, ker je $\cos 90^\circ = 0$« -/
theorem prekrizana (A a : ℝ) : Pol 1 a (lin A (st (a + 90))) = 0 := by rw [(malus 1 A a 90).2, c90]; simp [lin]
/-- Napaka cos namesto cos²: pri 60° je delež gostote toka 1/4, ne 1/2.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kosinus-namesto-kvadrata
besedilo: »Polarizator projicira amplitudo, gostota toka pa je sorazmerna s kvadratom amplitude. Pri $60^\circ$ prepusti $25\,\%$, ne $50\,\%$.« -/
theorem kosinus_kvadrat (k A a : ℝ) (hk : 0 < k) (hA : 0 < A) : Ja k (Pol 1 a (lin A (st (a + 60)))) = 0.25 * Ja k (lin A (st (a + 60))) ∧
    Ja k (Pol 1 a (lin A (st (a + 60)))) ≠ 0.5 * Ja k (lin A (st (a + 60))) ∧ Pol 1 a (lin A (st (a + 60))) = lin (0.5 * A) (st a) := by
  have p : 0 < k * A ^ 2 := by positivity
  rw [(malus k A a 60).1, (malus k A a 60).2, c60, ja_lin]; refine ⟨by ring, fun h => ?_, by congr 1; ring⟩
  linarith
example := kosinus_kvadrat 1 1 0 one_pos one_pos

/-! ## Nepolarizirana svetloba in verige polarizatorjev -/

/-- Polje za zaporedjem polarizatorjev z osmi iz seznama. -/
noncomputable def veriga (η : ℝ) (l : List ℝ) (E : ℝ × ℝ) : ℝ × ℝ := l.foldl (fun E a => Pol η a E) E
/-- Produkt cos² zaporednih zasukov, začenši s smerjo a. -/
noncomputable def fk (a : ℝ) : List ℝ → ℝ
  | [] => 1
  | b :: l => cos (st (b - a)) ^ 2 * fk b l
/-- Jakost nepolarizirane svetlobe z vpadno jakostjo I₀ za polarizatorji: povprečje po smeri φ. -/
noncomputable def In (η I₀ : ℝ) (l : List ℝ) : ℝ := (2 * π)⁻¹ * ∫ φ in (0 : ℝ)..2 * π, Ja 1 (veriga η l (lin (√I₀) φ))
/-- pomozno -/ theorem veriga_J (η : ℝ) (hη : 0 ≤ η) (l : List ℝ) : ∀ A a : ℝ, Ja 1 (veriga η l (lin A (st a))) = A ^ 2 * η ^ l.length * fk a l := by
  induction l with
  | nil => intro A a; simp [veriga, ja_lin, fk]
  | cons b l ih =>
    intro A a
    have : veriga η (b :: l) (lin A (st a)) = veriga η l (lin (√η * (A * cos (st b - st a))) (st b)) := by simp only [veriga, List.foldl_cons]; rw [pol_lin]
    rw [this, ih, List.length_cons, fk, st_s, mul_pow, sq_sqrt hη]; ring
/-- Povprečje kvadrata kosinusa po celem krogu.
pomozno -/
theorem povp_cos (a : ℝ) : (2 * π)⁻¹ * ∫ φ in (0 : ℝ)..2 * π, cos (a - φ) ^ 2 = 1 / 2 := by
  have hp := pi_pos
  rw [intervalIntegral.integral_comp_sub_left (fun x => cos x ^ 2) a, integral_cos_sq]
  have e1 : cos (a - 2 * π) = cos a := cos_sub_two_pi a
  have e2 : sin (a - 2 * π) = sin a := sin_sub_two_pi a
  rw [e1, e2, sub_zero]; field_simp; ring
/-- Za prvim polarizatorjem je I₀/2, vsak naslednji množi s cos² zasuka (in z η).
pomozno -/
theorem veriga_nepol (η I₀ a : ℝ) (l : List ℝ) (hη : 0 ≤ η) (hI : 0 ≤ I₀) : In η I₀ (a :: l) = I₀ / 2 * η ^ (l.length + 1) * fk a l := by
  have e : ∀ φ : ℝ, Ja 1 (veriga η (a :: l) (lin (√I₀) φ)) = I₀ * η ^ (l.length + 1) * fk a l * cos (st a - φ) ^ 2 := fun φ => by
    have : veriga η (a :: l) (lin (√I₀) φ) = veriga η l (lin (√η * (√I₀ * cos (st a - φ))) (st a)) := by simp only [veriga, List.foldl_cons]; rw [pol_lin]
    rw [this, veriga_J η hη, mul_pow, mul_pow, sq_sqrt hη, sq_sqrt hI]; ring
  unfold In; simp only [e]
  rw [intervalIntegral.integral_const_mul]
  linear_combination I₀ * η ^ (l.length + 1) * fk a l * povp_cos (st a)
example := veriga_nepol 0.9 600 0 [45, 90] (by norm_num) (by norm_num)
/-- pomozno -/ theorem in1 {I₀ : ℝ} (hI : 0 ≤ I₀) (a : ℝ) (l : List ℝ) : In 1 I₀ (a :: l) = I₀ / 2 * fk a l := by rw [veriga_nepol 1 I₀ a l zero_le_one hI, one_pow]; ring
/-- pomozno -/ theorem in_0 {I₀ : ℝ} (hI : 0 ≤ I₀) : In 1 I₀ [] = I₀ := by
  have hp := pi_pos
  unfold In; simp only [veriga, List.foldl_nil, ja_lin, sq_sqrt hI]; simp; field_simp
/-- Razlaga: nepolarizirana svetloba za idealnim polarizatorjem v kateri koli legi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#nepolarizirana-polovica
besedilo: »**Posledica (nepolarizirana svetloba).** Za nepolarizirano svetlobo z gostoto toka $I_0$ idealen polarizator v vsaki legi prepusti $I_0/2$. Kot $\theta$ je namreč naključen in enakomerno porazdeljen, povprečje $\cos^2\theta$ po celem krogu pa je $\tfrac{1}{2}$, ker je $\cos^2\theta = \tfrac12(1 + \cos 2\theta)$ in se člen $\cos 2\theta$ v povprečju izniči.« -/
theorem nepol_polovica (I₀ a : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [] = I₀ ∧ In 1 I₀ [a] = I₀ / 2 ∧ (2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π, cos θ ^ 2 = 1 / 2 ∧
    (∀ θ : ℝ, cos θ ^ 2 = 1 / 2 * (1 + cos (2 * θ))) ∧ (2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π, cos (2 * θ) = 0 := by
  have h := povp_cos 0
  refine ⟨in_0 hI, by rw [in1 hI]; simp [fk], ?_, fun θ => by rw [cos_two_mul]; ring, ?_⟩
  · simpa using h
  · rw [intervalIntegral.integral_comp_mul_left (fun x => cos x) two_ne_zero, integral_cos]
    rw [show 2 * (2 * π) = 2 * π + 2 * π by ring, sin_add_two_pi, sin_two_pi]; simp
example := nepol_polovica 400 17 (by norm_num)
/-- Kviz: povprečje cos² je 1/2, zato je za polarizatorjem I₀/2 v vsaki legi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-polovica
besedilo: »povprečje $\cos^2\theta$ je $\tfrac12$, zato polarizator v vsaki legi prepusti $I_0/2$.« -/
theorem kviz_polovica (I₀ : ℝ) (hI : 0 ≤ I₀) : (2 * π)⁻¹ * ∫ θ in (0 : ℝ)..2 * π, cos θ ^ 2 = 1 / 2 ∧ ∀ a, In 1 I₀ [a] = I₀ / 2 := ⟨(nepol_polovica I₀ 0 hI).2.2.1, fun a => (nepol_polovica I₀ a hI).2.1⟩
example := kviz_polovica 400 (by norm_num)
/-- Kviz: lega osi ne vpliva na prepuščeno nepolarizirano svetlobo.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-vsaka-lega
besedilo: »Za nepolarizirano svetlobo prepusti vsaka lega polovico.« -/
theorem kviz_vsaka_lega (I₀ a b : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [a] = I₀ / 2 ∧ In 1 I₀ [a] = In 1 I₀ [b] := by rw [(nepol_polovica I₀ a hI).2.1, (nepol_polovica I₀ b hI).2.1]; exact ⟨rfl, rfl⟩
example := kviz_vsaka_lega 1 0 90 zero_le_one
/-- Pogosta napaka: I₀cos²30° = 0,75 I₀ ni prepuščena jakost nepolarizirane svetlobe; Malusov faktor nastopi šele pri drugem polarizatorju.
trditev: UNI-ULFMF-OPTIKA/polarizacija#malus-nepolarizirana
besedilo: »Nepolarizirana svetloba nima smeri, od katere bi merili kot. Prvi polarizator vedno prepusti $I_0/2$; Malusov zakon velja šele za vsak naslednji.« -/
theorem malus_nepol (I₀ a θ : ℝ) (hI : 0 < I₀) : In 1 I₀ [a] = I₀ / 2 ∧ In 1 I₀ [a] ≠ I₀ * cos (st 30) ^ 2 ∧ ∀ l : List ℝ, fk a (l ++ [l.getLastD a + θ]) = fk a l * cos (st θ) ^ 2 := by
  refine ⟨(nepol_polovica I₀ a hI.le).2.1, by rw [(nepol_polovica I₀ a hI.le).2.1, c30]; intro h; linarith, fun l => ?_⟩
  induction l generalizing a with
  | nil => simp [fk]
  | cons b l ih => rw [List.cons_append, fk, fk, List.getLastD_cons, ih b, mul_assoc]
example := malus_nepol 1 0 30 one_pos
/-- Razlaga: osi 0°, 45°, 90°. Za njimi je I₀/2, I₀/4, I₀/8, brez srednjega nič.
trditev: UNI-ULFMF-OPTIKA/polarizacija#trije-polarizatorji
besedilo: »Prvi polarizator prepusti $I_0/2$. Srednji, zasukan za $45^\circ$, prepusti $\tfrac12 I_0\cos^2 45^\circ = I_0/4$, svetloba pa je zdaj polarizirana pod $45^\circ$. Zadnji je glede na to smer spet zasukan za $45^\circ$ in prepusti $I_0/8$« -/
theorem trije (I₀ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [0] = I₀ / 2 ∧ In 1 I₀ [0, 45] = 1 / 2 * I₀ * cos (st 45) ^ 2 ∧ In 1 I₀ [0, 45] = I₀ / 4 ∧ In 1 I₀ [0, 45, 90] = I₀ / 8 ∧ In 1 I₀ [0, 90] = 0 := by
  have h := c45; simp only [in1 hI, fk]; norm_num [c90, h]; exact ⟨by ring, by ring, by ring⟩
example := trije 400 (by norm_num)
/-- Premisli: srednji polarizator ima smer x. Za zadnjim ni svetlobe natanko tedaj, ko je x vzporeden s prvim ali z zadnjim (x v [0°, 90°]).
trditev: UNI-ULFMF-OPTIKA/polarizacija#srednji-vzporeden
besedilo: »Ne. Srednji polarizator je vzporeden s prvim, zato prepusti vso svetlobo in ji smeri ne spremeni ($\cos^2 0^\circ = 1$). Zadnji je na to smer še vedno pravokoten in prepusti nič. Posveti se le, če srednji ni vzporeden ne s prvim ne z zadnjim.« -/
theorem srednji_vzporeden (I₀ x : ℝ) (hI : 0 < I₀) (h0 : 0 ≤ x) (h9 : x ≤ 90) : cos (st 0) ^ 2 = 1 ∧ In 1 I₀ [0, 0] = I₀ / 2 ∧ In 1 I₀ [0, 0, 90] = 0 ∧ (0 < In 1 I₀ [0, x, 90] ↔ x ≠ 0 ∧ x ≠ 90) := by
  refine ⟨by rw [c0]; norm_num, by rw [in1 hI.le]; simp [fk, c0], by rw [in1 hI.le]; simp [fk, c90], ?_⟩
  rw [in1 hI.le]; simp only [fk, sub_zero, mul_one, c_k]
  constructor
  · intro h; constructor <;> rintro rfl
    · rw [s0] at h; simp at h
    · rw [c90] at h; simp at h
  · rintro ⟨a, b⟩
    have := cos_poz h0 (lt_of_le_of_ne h9 b); have := sin_raste le_rfl (lt_of_le_of_ne h0 (Ne.symm a)) h9; rw [s0] at this; positivity
example := srednji_vzporeden 1 30 one_pos (by norm_num) (by norm_num)
/-- Primer 1: osi 0° in θ.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-ena-formula
besedilo: »Prvi polarizator: $I_1 = I_0/2$. Drugi: $I_2 = I_1\cos^2\theta$.« -/
theorem primer1_formula (I₀ θ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [0] = I₀ / 2 ∧ In 1 I₀ [0, θ] = In 1 I₀ [0] * cos (st θ) ^ 2 := by rw [in1 hI, in1 hI]; simp [fk]
example := primer1_formula 400 30 (by norm_num)
/-- Primer 1, korak 1: vrednost je enaka za vsako lego prve osi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-ena-prvi
besedilo: »Vpadna svetloba je nepolarizirana, zato kot pri prvem polarizatorju ne nastopa: $I_1 = 400/2\,\mathrm{W/m^2} = 200\,\mathrm{W/m^2}$.« -/
theorem primer1_prvi (a : ℝ) : In 1 400 [a] = 400 / 2 ∧ In 1 400 [a] = 200 := by rw [(nepol_polovica 400 a (by norm_num)).2.1]; norm_num
/-- pomozno -/ theorem primer1_30 : In 1 400 [0, 30] = 150 := by rw [in1 (by norm_num)]; simp only [fk, sub_zero, c30]; norm_num
/-- pomozno -/ theorem primer1_60 : In 1 400 [0, 60] = 50 := by rw [in1 (by norm_num)]; simp only [fk, sub_zero, c60]; norm_num
/-- Primer 1, korak 2.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-ena-trideset
besedilo: »Za prvim polarizatorjem je svetloba linearno polarizirana, zato za drugega velja Malusov zakon: $I_2 = 200\,\mathrm{W/m^2} \cdot \cos^2 30^\circ = 200 \cdot 0{,}75\,\mathrm{W/m^2} = 150\,\mathrm{W/m^2}$.« -/
theorem primer1_drugi : In 1 400 [0, 30] = 200 * cos (st 30) ^ 2 ∧ cos (st 30) ^ 2 = 0.75 ∧ In 1 400 [0, 30] = 150 := by rw [primer1_30, c30]; norm_num
/-- Primer 1, korak 3: dvojni kot, tretjina svetlobe.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-ena-sestdeset
besedilo: »Pri $60^\circ$: $I_2' = 200 \cdot 0{,}25\,\mathrm{W/m^2} = 50\,\mathrm{W/m^2}$. Kot se je podvojil, prepuščena svetloba pa se je zmanjšala na tretjino, ker zakon ni linearen v kotu.« -/
theorem primer1_tretji : cos (st 60) ^ 2 = 0.25 ∧ In 1 400 [0, 60] = 200 * 0.25 ∧ In 1 400 [0, 60] = 50 ∧ In 1 400 [0, 2 * 30] = In 1 400 [0, 30] / 3 := by
  rw [show (2 : ℝ) * 30 = 60 by norm_num, primer1_60, primer1_30, c60]; norm_num
/-- Primer 1, odgovor.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-ena-odgovor
besedilo: »Odgovor: za parom je $150\,\mathrm{W/m^2}$, pri kotu $60^\circ$ pa $50\,\mathrm{W/m^2}$.« -/
theorem primer1_odgovor : In 1 400 [0, 30] = 150 ∧ In 1 400 [0, 60] = 50 := ⟨primer1_30, primer1_60⟩
/-- Jakost za parom, I₀ = 120.
pomozno – številska vrednost, ki jo uporabijo trije izreki s citati razlag -/
theorem kviz15 : In 1 120 [0, 60] = 15 := by rw [in1 (by norm_num)]; simp only [fk, sub_zero, c60]; norm_num
/-- Kviz: brez faktorja 1/2 nastane 30 namesto 15.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-brez-polovice
besedilo: »Pozabil si, da prvi polarizator iz nepolarizirane svetlobe prepusti le polovico: $120 \cdot \cos^2 60^\circ = 30$.« -/
theorem kviz_brez_polovice : 120 * cos (st 60) ^ 2 = 30 ∧ In 1 120 [0] = 120 / 2 ∧ In 1 120 [0, 60] ≠ 120 * cos (st 60) ^ 2 := by
  rw [kviz15, (nepol_polovica 120 0 (by norm_num)).2.1, c60]; norm_num
/-- Kviz: s kotom med osjo in pravokotnico nastane 45 namesto 15.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-kot-do-pravokotnice
besedilo: »Vzel si kot med osjo in pravokotnico, $\cos^2 30^\circ = 0{,}75$. Kot v Malusovem zakonu je kot med obema prepustnima osema, $60^\circ$.« -/
theorem kviz_pravokotnica : cos (st 30) ^ 2 = 0.75 ∧ 120 / 2 * cos (st (90 - 60)) ^ 2 = 45 ∧ In 1 120 [0, 60] = 120 / 2 * cos (st 60) ^ 2 ∧ In 1 120 [0, 60] ≠ 120 / 2 * cos (st (90 - 60)) ^ 2 := by
  rw [kviz15, show (90 : ℝ) - 60 = 30 by norm_num, c30, c60]; norm_num
/-- Kviz: prvi prepusti 60, drugi 15.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-petnajst
besedilo: »Prvi prepusti $60\,\mathrm{W/m^2}$, drugi $60 \cdot \cos^2 60^\circ = 60 \cdot 0{,}25 = 15\,\mathrm{W/m^2}$.« -/
theorem kviz_petnajst : In 1 120 [0] = 60 ∧ In 1 120 [0, 60] = 60 * cos (st 60) ^ 2 ∧ 60 * cos (st 60) ^ 2 = 60 * 0.25 ∧ In 1 120 [0, 60] = 15 := by
  rw [kviz15, (nepol_polovica 120 0 (by norm_num)).2.1, c60]; norm_num
/-- Risba s puščicami: senca enotske puščice na os pod 45°, dva zasuka po 45° in zasuk naravnost za 90°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#senca-puscice
besedilo: »Vsak polarizator iz puščice $\vec{E}$ obdrži le senco na svojo os. Senca puščice dolžine $1$ na os, zasukano za $45^\circ$, je dolga $\cos 45^\circ \approx 0{,}71$, gostota toka pa sledi kvadratu: $0{,}5$. Dvakrat po $45^\circ$ da $\tfrac12 \cdot \tfrac12 \cdot \tfrac12 = \tfrac18$. Naravnost za $90^\circ$ pa je senca nič.« -/
theorem senca (a I₀ : ℝ) (hI : 0 ≤ I₀) : Pol 1 a (lin 1 (st (a + 45))) = lin (cos (st 45)) (st a) ∧ |cos (st 45) - 0.71| < 0.005 ∧ cos (st 45) ^ 2 = 0.5 ∧ In 1 I₀ [0, 45, 90] = 1 / 2 * (1 / 2) * (1 / 2) * I₀ ∧
    (1 / 2 * (1 / 2) * (1 / 2) : ℝ) = 1 / 8 ∧ Pol 1 a (lin 1 (st (a + 90))) = 0 := by
  refine ⟨by rw [(malus 1 1 a 45).2, one_mul], ?_, by rw [c45]; norm_num, by rw [(trije I₀ hI).2.2.2.1]; ring, by norm_num, prekrizana 1 a⟩
  have h := c45; have p := cos_poz (x := 45) (by norm_num) (by norm_num); rw [abs_lt]; constructor <;> nlinarith
example := senca 0 1 zero_le_one

/-! ## Delno polarizirana svetloba -/

/-- Zmes nepolariziranega dela Iₙ in linearno polariziranega dela Iₚ v smeri φ₀ za idealnim polarizatorjem z osjo a. -/
noncomputable def Zm (Iₙ Iₚ φ₀ a : ℝ) : ℝ := In 1 Iₙ [a] + Ja 1 (Pol 1 a (lin (√Iₚ) (st φ₀)))
/-- Stopnja polarizacije iz največje in najmanjše jakosti. -/
noncomputable def Sp (M m : ℝ) : ℝ := (M - m) / (M + m)
/-- pomozno -/ theorem zm_f {Iₙ Iₚ : ℝ} (φ₀ a : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) : Zm Iₙ Iₚ φ₀ a = Iₙ / 2 + Iₚ * cos (st (a - φ₀)) ^ 2 := by
  rw [Zm, (nepol_polovica Iₙ a hn).2.1, pol_lin, ja_lin, sqrt_one, one_mul, one_mul, mul_pow, sq_sqrt hp, st_s]
/-- Primer 4, korak 1: med vrtenjem polarizatorja je jakost najmanj Iₙ/2 in največ Iₙ/2 + Iₚ; obe vrednosti sta doseženi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#zmes-meji
besedilo: »Nepolarizirani del vedno prepusti polovico, polarizirani pa od $0$ do vsega, odvisno od lege. Zato je $I_{min} = I_n/2$ in $I_{max} = I_n/2 + I_p$.« -/
theorem zmes_meji (Iₙ Iₚ φ₀ : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) (Iₙ / 2) ∧ IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) (Iₙ / 2 + Iₚ) := by
  refine ⟨⟨⟨φ₀ + 90, ?_⟩, ?_⟩, ⟨⟨φ₀, ?_⟩, ?_⟩⟩
  · rw [zm_f _ _ hn hp, add_sub_cancel_left, c90]; ring
  · rintro _ ⟨a, rfl⟩; rw [zm_f _ _ hn hp]; have := sq_nonneg (cos (st (a - φ₀))); nlinarith
  · rw [zm_f _ _ hn hp, sub_self, c0]; ring
  · rintro _ ⟨a, rfl⟩; rw [zm_f _ _ hn hp]; have := cos_sq_le_one (st (a - φ₀)); nlinarith
example := zmes_meji 40 30 10 (by norm_num) (by norm_num)
/-- pomozno -/ theorem zm_eno {Iₙ Iₚ φ₀ M m : ℝ} (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) (hM : IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) M) (hm : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) m) :
    m = Iₙ / 2 ∧ M = Iₙ / 2 + Iₚ := ⟨hm.unique (zmes_meji Iₙ Iₚ φ₀ hn hp).1, hM.unique (zmes_meji Iₙ Iₚ φ₀ hn hp).2⟩
/-- Definicija stopnje polarizacije, uporabljena na zmesi: P je delež polariziranega dela v celoti.
trditev: UNI-ULFMF-OPTIKA/polarizacija#stopnja-polarizacije
besedilo: »$$P = \frac{I_{max} - I_{min}}{I_{max} + I_{min}},$$« -/
theorem stopnja (Iₙ Iₚ φ₀ M m : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) (hM : IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) M) (hm : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) m) :
    Sp M m = (M - m) / (M + m) ∧ Sp M m = Iₚ / (Iₙ + Iₚ) := by
  obtain ⟨rfl, rfl⟩ := zm_eno hn hp hM hm; refine ⟨rfl, ?_⟩; rw [Sp]; congr 1 <;> ring
/-- pomozno -/ theorem zm_4030 : IsGreatest (Set.range (Zm 40 30 0)) 50 ∧ IsLeast (Set.range (Zm 40 30 0)) 20 := by
  have h := zmes_meji 40 30 0 (by norm_num) (by norm_num); norm_num at h; exact ⟨h.2, h.1⟩
example := stopnja 40 30 0 50 20 (by norm_num) (by norm_num) zm_4030.1 zm_4030.2
/-- Povzetek: stopnja iz skrajnih jakosti je med 0 in 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#povzetek-stopnja
besedilo: »Stopnja polarizacije $P = (I_{max} - I_{min})/(I_{max} + I_{min})$.« -/
theorem povzetek_stopnja (M m : ℝ) (h0 : 0 ≤ m) (h : m ≤ M) (hM : 0 < M) : Sp M m = (M - m) / (M + m) ∧ 0 ≤ Sp M m ∧ Sp M m ≤ 1 := by
  have p : 0 < M + m := by linarith
  exact ⟨rfl, div_nonneg (by linarith) p.le, (div_le_one p).2 (by linarith)⟩
example := povzetek_stopnja 50 20 (by norm_num) (by norm_num) (by norm_num)
/-- Skrajna primera: brez polariziranega dela P = 0, brez nepolariziranega P = 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#skrajni-stopnji
besedilo: »kjer sta $I_{max}$ in $I_{min}$ največja in najmanjša gostota svetlobnega toka za vrtečim se polarizatorjem. Za nepolarizirano svetlobo je $P = 0$, za linearno polarizirano $P = 1$.« -/
theorem skrajni (I φ₀ M m : ℝ) (hI : 0 < I) : (IsGreatest (Set.range (Zm I 0 φ₀)) M → IsLeast (Set.range (Zm I 0 φ₀)) m → Sp M m = 0) ∧
    (IsGreatest (Set.range (Zm 0 I φ₀)) M → IsLeast (Set.range (Zm 0 I φ₀)) m → Sp M m = 1) :=
  ⟨fun a b => by rw [(stopnja I 0 φ₀ M m hI.le le_rfl a b).2]; simp, fun a b => by rw [(stopnja 0 I φ₀ M m le_rfl hI.le a b).2, zero_add, div_self hI.ne']⟩
example := skrajni 5 0 2.5 2.5 (by norm_num)
/-- Primer 4, formule.
trditev: UNI-ULFMF-OPTIKA/polarizacija#zmes-formule
besedilo: »$P = \dfrac{I_{max} - I_{min}}{I_{max} + I_{min}}$, $I_{min} = \dfrac{I_n}{2}$, $I_{max} = \dfrac{I_n}{2} + I_p$« -/
theorem zmes_formule (Iₙ Iₚ φ₀ M m : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) (hM : IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) M) (hm : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) m) :
    Sp M m = (M - m) / (M + m) ∧ m = Iₙ / 2 ∧ M = Iₙ / 2 + Iₚ := ⟨rfl, zm_eno hn hp hM hm⟩
example := zmes_formule 40 30 0 50 20 (by norm_num) (by norm_num) zm_4030.1 zm_4030.2
/-- Primer 4, korak 2.
trditev: UNI-ULFMF-OPTIKA/polarizacija#stopnja-stevilo
besedilo: »Stopnja polarizacije: $P = \dfrac{50 - 20}{50 + 20} = \dfrac{30}{70} \approx 0{,}43$.« -/
theorem stopnja_st : Sp 50 20 = 30 / 70 ∧ |Sp 50 20 - 0.43| < 0.005 := by unfold Sp; norm_num [abs_lt]
/-- Primer 4, koraka 3 in premisli: iz izmerjenih skrajnih jakosti 50 in 20 sledita oba dela zmesi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#zmes-stevila
besedilo: »$I_n = 2I_{min} = 40\,\mathrm{W/m^2}$, $I_p = I_{max} - I_{min} = 30\,\mathrm{W/m^2}$. Skupna gostota toka je $70\,\mathrm{W/m^2} = I_{max} + I_{min}$, polarizirani del pa $30/70 \approx 0{,}43$ od nje, kar je ravno $P$.« -/
theorem zmes_st (Iₙ Iₚ φ₀ : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) (hM : IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) 50) (hm : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) 20) :
    Iₙ = 2 * 20 ∧ Iₙ = 40 ∧ Iₚ = 50 - 20 ∧ Iₚ = 30 ∧ Iₙ + Iₚ = 70 ∧ (70 : ℝ) = 50 + 20 ∧ Sp 50 20 = Iₚ / (Iₙ + Iₚ) ∧ |Iₚ / (Iₙ + Iₚ) - 0.43| < 0.005 := by
  obtain ⟨a, b⟩ := zm_eno hn hp hM hm
  have e1 : Iₙ = 40 := by linarith
  have e2 : Iₚ = 30 := by linarith
  subst e1 e2; unfold Sp; norm_num [abs_lt]
example := zmes_st 40 30 0 (by norm_num) (by norm_num) zm_4030.1 zm_4030.2
/-- Primer 4, korak 3: P je res delež polariziranega dela.
trditev: UNI-ULFMF-OPTIKA/polarizacija#zmes-preveri
besedilo: »preveri, da je $P = I_p/(I_n + I_p)$.« -/
theorem zmes_preveri (Iₙ Iₚ φ₀ : ℝ) (hn : 0 ≤ Iₙ) (hp : 0 ≤ Iₚ) (hM : IsGreatest (Set.range (Zm Iₙ Iₚ φ₀)) 50) (hm : IsLeast (Set.range (Zm Iₙ Iₚ φ₀)) 20) : Sp 50 20 = Iₚ / (Iₙ + Iₚ) :=
  (stopnja Iₙ Iₚ φ₀ 50 20 hn hp hM hm).2
example := zmes_preveri 40 30 0 (by norm_num) (by norm_num) zm_4030.1 zm_4030.2

/-! ## Odboj: Fresnelovi razmerji in Brewstrov kot -/

/-- Lomni zakon: iz snovi n₁ pod kotom x v snov n₂ pod kotom y. -/
def Lom (n₁ n₂ x y : ℝ) : Prop := n₁ * sin (st x) = n₂ * sin (st y)
/-- s-komponenta: E je vzporeden z mejo, zato 1 + r = t; tangencialni H (∝ n·E·cos) je zvezen. -/
def MejaS (n₁ n₂ x y r t : ℝ) : Prop := 1 + r = t ∧ n₁ * cos (st x) * (1 - r) = n₂ * cos (st y) * t
/-- p-komponenta: H (∝ n·E) je vzporeden z mejo in zvezen, zvezna je tudi tangencialna komponenta E. -/
def MejaP (n₁ n₂ x y r t : ℝ) : Prop := n₁ * (1 + r) = n₂ * t ∧ cos (st x) * (1 - r) = cos (st y) * t
/-- Kota sta na območju: vpadni med 0° in 90°, lomni pod 90°; velja lomni zakon. -/
structure Odboj (n₁ n₂ x y : ℝ) : Prop where
  h1 : 0 < n₁
  h2 : 0 < n₂
  x0 : 0 < x
  x9 : x < 90
  y0 : 0 ≤ y
  y9 : y < 90
  lom : Lom n₁ n₂ x y
/-- pomozno -/ theorem Odboj.poz {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) : 0 < sin (st x) ∧ 0 < cos (st x) ∧ 0 < sin (st y) ∧ 0 < cos (st y) := by
  obtain ⟨h1, h2, x0, x9, y0, y9, l⟩ := o
  have a := sin_raste le_rfl x0 x9.le; rw [s0] at a
  have b : 0 < n₂ * sin (st y) := by rw [← l]; positivity
  exact ⟨a, cos_poz x0.le x9, pos_of_mul_pos_right b h2.le, cos_poz y0 y9⟩
/-- pomozno -/ theorem Odboj.vs {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) : 0 < sin (st (x + y)) ∧ 0 < cos (st (x - y)) := by
  obtain ⟨a, b, c, d⟩ := o.poz; rw [st_a, st_s, sin_add, cos_sub]; constructor <;> positivity
/-- Fresnelova enačba za s-komponento, izpeljana iz pogojev na meji in lomnega zakona.
trditev: UNI-ULFMF-OPTIKA/polarizacija#fresnel-s
besedilo: »$$r_s = -\frac{\sin(\theta_1 - \theta_2)}{\sin(\theta_1 + \theta_2)},$$« -/
theorem fresnel_s (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaS n₁ n₂ x y r t) : r = -(sin (st (x - y)) / sin (st (x + y))) := by
  have p := o.vs.1
  rw [← neg_div, eq_div_iff p.ne', st_a, st_s, sin_add, sin_sub]
  obtain ⟨e, f⟩ := h; have l := o.lom; unfold Lom at l; rw [← e] at f
  have k : n₁ * (r * (sin (st x) * cos (st y) + cos (st x) * sin (st y)) + (sin (st x) * cos (st y) - cos (st x) * sin (st y))) = 0 := by
    linear_combination cos (st y) * (1 + r) * l - sin (st y) * f
  rcases mul_eq_zero.1 k with k | k
  · exact absurd k o.h1.ne'
  · linarith
/-- pomozno -/ theorem fr_p {n₁ n₂ x y r t : ℝ} (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) : r * (sin (st (x + y)) * cos (st (x - y))) = sin (st (x - y)) * cos (st (x + y)) := by
  obtain ⟨e, f⟩ := h; have l := o.lom; unfold Lom at l
  have q := sin_sq_add_cos_sq (st x); have q' := sin_sq_add_cos_sq (st y)
  have k : n₁ * (r * (sin (st x) * cos (st x) + sin (st y) * cos (st y)) - (sin (st x) * cos (st x) - sin (st y) * cos (st y))) = 0 := by
    linear_combination -cos (st x) * (1 - r) * l - n₂ * sin (st y) * f + sin (st y) * cos (st y) * e
  have k' : r * (sin (st x) * cos (st x) + sin (st y) * cos (st y)) = sin (st x) * cos (st x) - sin (st y) * cos (st y) := by
    rcases mul_eq_zero.1 k with k | k
    · exact absurd k o.h1.ne'
    · linarith
  rw [st_a, st_s, sin_add, cos_sub, sin_sub, cos_add]
  linear_combination k' + sin (st x) * cos (st x) * (r - 1) * q' + sin (st y) * cos (st y) * (r + 1) * q
/-- Fresnelova enačba za p-komponento, kjer je tan(θ₁ + θ₂) definiran.
trditev: UNI-ULFMF-OPTIKA/polarizacija#fresnel-p
besedilo: »$$r_p = \frac{\tan(\theta_1 - \theta_2)}{\tan(\theta_1 + \theta_2)}.$$« -/
theorem fresnel_p (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (c : cos (st (x + y)) ≠ 0) : tan (st (x + y)) ≠ 0 ∧ r = tan (st (x - y)) / tan (st (x + y)) := by
  have k := fr_p o h; obtain ⟨a, b⟩ := o.vs
  refine ⟨by rw [tan_eq_sin_div_cos]; exact div_ne_zero a.ne' c, ?_⟩
  rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, div_div_div_eq, eq_div_iff (by positivity)]; linear_combination k
/-- pomozno -/ theorem x_ne_y {n₁ n₂ x y : ℝ} (o : Odboj n₁ n₂ x y) (hn : n₁ ≠ n₂) : x ≠ y := by
  rintro rfl; exact hn (mul_right_cancel₀ o.poz.1.ne' o.lom)
/-- pomozno -/ theorem sin_raz {x y : ℝ} (x0 : 0 ≤ x) (x9 : x < 90) (y0 : 0 ≤ y) (y9 : y < 90) (h : sin (st (x - y)) = 0) : x = y := by
  rcases le_total x y with a | a
  · have := kot_eq (x := y - x) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, ← neg_eq_zero, ← sin_neg, ← h]; congr 1; unfold st; ring)
    linarith
  · have := kot_eq (x := x - y) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, h])
    linarith
/-- pomozno -/ theorem cos_vs {x y : ℝ} (x0 : 0 ≤ x) (x9 : x < 90) (y0 : 0 ≤ y) (y9 : y < 90) : cos (st (x + y)) = 0 ↔ x + y = 90 := by
  constructor
  · intro h
    rcases le_total (x + y) 90 with a | a
    · have := kot_eq (x := 90 - (x + y)) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by rw [s0, ← h, s_k])
      linarith
    · have := kot_eq (x := x + y - 90) (y := 0) (by linarith) (by linarith) le_rfl (by norm_num) (by
        rw [s0, ← neg_eq_zero, ← sin_neg, show -st (x + y - 90) = st (90 - (x + y)) by unfold st; ring, s_k, h])
      linarith
  · intro h; rw [h, c90]
/-- Brewstrov izrek: za različni snovi je odboj p-komponente nič natanko tedaj, ko sta odbiti in lomljeni žarek pravokotna, in natanko tedaj, ko je tan θ₁ = n₂/n₁.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewstrov-zakon
besedilo: »$$\tan\theta_B = \frac{n_2}{n_1},$$« -/
theorem brewster (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (hn : n₁ ≠ n₂) : (r = 0 ↔ tan (st x) = n₂ / n₁) ∧ (r = 0 ↔ x + y = 90) := by
  have k := fr_p o h; obtain ⟨a, b⟩ := o.vs; obtain ⟨s1, c1, s2, c2⟩ := o.poz; have l := o.lom; unfold Lom at l
  have A : r = 0 ↔ x + y = 90 := by
    rw [← cos_vs o.x0.le o.x9 o.y0 o.y9]
    constructor
    · intro e; rw [e, zero_mul] at k
      exact (mul_eq_zero.1 k.symm).resolve_left fun e => x_ne_y o hn (sin_raz o.x0.le o.x9 o.y0 o.y9 e)
    · intro e; rw [e, mul_zero] at k; exact (mul_eq_zero.1 k).resolve_right (by positivity)
  refine ⟨A.trans ?_, A⟩
  rw [tan_eq_sin_div_cos, div_eq_div_iff c1.ne' o.h1.ne']
  constructor
  · intro e; rw [show y = 90 - x by linarith, s_k] at l; linarith
  · intro e
    have : sin (st y) = sin (st (90 - x)) := by rw [s_k]; refine mul_left_cancel₀ o.h2.ne' ?_; linarith
    have := kot_eq o.y0 o.y9.le (by linarith [o.x9]) (by linarith [o.x0]) this; linarith
/-- Zgled: pri kotu kt(n₂/n₁) so vsi pogoji izpolnjeni, r = 0.
pomozno -/
theorem brew_obst (n₁ n₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) : Odboj n₁ n₂ (kt (n₂ / n₁)) (90 - kt (n₂ / n₁)) ∧ MejaP n₁ n₂ (kt (n₂ / n₁)) (90 - kt (n₂ / n₁)) 0 (n₁ / n₂) := by
  have q : 0 < n₂ / n₁ := by positivity
  obtain ⟨a, b, c⟩ := kt_p q.le
  have a' : 0 < kt (n₂ / n₁) := lt_of_le_of_ne a fun e => by rw [← e] at c; simp [st] at c; exact absurd c (by positivity)
  have p := cos_poz a b
  rw [tan_eq_sin_div_cos, div_eq_div_iff p.ne' h1.ne'] at c
  refine ⟨⟨h1, h2, a', b, by linarith, by linarith, by unfold Lom; rw [s_k]; linarith⟩, by field_simp; norm_num, ?_⟩
  rw [c_k, sub_zero, mul_one]; field_simp; linarith
/-- pomozno -/ theorem o_vz : Odboj 1 1.5 (kt (1.5 / 1)) (90 - kt (1.5 / 1)) := (brew_obst 1 1.5 one_pos (by norm_num)).1
/-- pomozno -/ theorem p_vz : MejaP 1 1.5 (kt (1.5 / 1)) (90 - kt (1.5 / 1)) 0 (1 / 1.5) := (brew_obst 1 1.5 one_pos (by norm_num)).2
/-- pomozno -/ theorem s_vz (n₁ n₂ x y : ℝ) (o : Odboj n₁ n₂ x y) : MejaS n₁ n₂ x y ((n₁ * cos (st x) - n₂ * cos (st y)) / (n₁ * cos (st x) + n₂ * cos (st y))) (1 + (n₁ * cos (st x) - n₂ * cos (st y)) / (n₁ * cos (st x) + n₂ * cos (st y))) := by
  have := o.h1; have := o.h2; obtain ⟨-, a, -, b⟩ := o.poz
  have p : 0 < n₁ * cos (st x) + n₂ * cos (st y) := by positivity
  refine ⟨rfl, ?_⟩; field_simp; ring
example := fresnel_s 1 1.5 _ _ _ _ o_vz (s_vz _ _ _ _ o_vz)
example := brewster 1 1.5 _ _ _ _ o_vz p_vz (by norm_num)
/-- Zgled z enakima snovema pri 30°: ni odboja in cos(θ₁ + θ₂) ≠ 0.
pomozno -/
theorem o_30 : Odboj 1 1 30 30 ∧ MejaP 1 1 30 30 0 1 ∧ cos (st (30 + 30)) ≠ 0 :=
  ⟨⟨one_pos, one_pos, by norm_num, by norm_num, by norm_num, by norm_num, rfl⟩, ⟨by norm_num, by ring⟩, by rw [show (30 : ℝ) + 30 = 60 by norm_num, c60]; norm_num⟩
example := fresnel_p 1 1 30 30 0 1 o_30.1 o_30.2.1 o_30.2.2
/-- pomozno -/ theorem pow_pos_of_ne {a : ℝ} (h : a ≠ 0) : 0 < a ^ 2 := by positivity
/-- Razlaga: odbojnost s-komponente je za različni snovi vedno strogo večja od odbojnosti p-komponente.
trditev: UNI-ULFMF-OPTIKA/polarizacija#s-mocneje
besedilo: »Pri odboju razstavimo $\vec{E}$ na dve komponenti: **s** (pravokotno na vpadno ravnino, vzporedno z gladino) in **p** (v vpadni ravnini). Ti dve komponenti se odbijata različno močno.« -/
theorem s_mocneje (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) : rp ^ 2 < rs ^ 2 := by
  have k := fr_p o hp; have q := fresnel_s _ _ _ _ _ _ o hs; obtain ⟨a, b⟩ := o.vs; obtain ⟨s1, c1, s2, c2⟩ := o.poz
  have d : sin (st (x - y)) ≠ 0 := fun e => x_ne_y o hn (sin_raz o.x0.le o.x9 o.y0 o.y9 e)
  have e : rp * cos (st (x - y)) = -rs * cos (st (x + y)) := by
    rw [q, neg_neg, div_mul_eq_mul_div, eq_div_iff a.ne']; linear_combination k
  have m : cos (st (x + y)) ^ 2 < cos (st (x - y)) ^ 2 := by
    rw [st_a, st_s, cos_add, cos_sub]; have : 0 < cos (st x) * cos (st y) * (sin (st x) * sin (st y)) := by positivity
    nlinarith
  have rs0 : 0 < rs ^ 2 := by rw [q, neg_sq]; exact pow_pos_of_ne (div_ne_zero d a.ne')
  have e2 : rp ^ 2 * cos (st (x - y)) ^ 2 = rs ^ 2 * cos (st (x + y)) ^ 2 := by rw [← mul_pow, e]; ring
  refine lt_of_mul_lt_mul_right (a := cos (st (x - y)) ^ 2) ?_ (by positivity)
  rw [e2]; exact mul_lt_mul_of_pos_left m rs0
example := s_mocneje 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num)
/-- Kviz: s-komponenta se odbije močneje; pri Brewstrovem kotu se odbije samo ona in navpični (p) polarizator jo zaduši.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-ribic
besedilo: »Pri odboju se s-komponenta (vzporedna z gladino) odbije močneje« -/
theorem ribic (n₁ n₂ x y rs ts rp tp A B : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) :
    rp ^ 2 < rs ^ 2 ∧ (tan (st x) = n₂ / n₁ → (rs * A, rp * B) = lin (rs * A) (st 0) ∧ Pol 1 90 (rs * A, rp * B) = 0) := by
  refine ⟨s_mocneje _ _ _ _ _ _ _ _ o hs hp hn, fun h => ?_⟩
  have := (brewster _ _ _ _ _ _ o hp hn).1.2 h; subst this
  simp [lin, c0, s0, Pol, c90]
example := ribic 1 1.5 _ _ _ _ _ _ 1 1 o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num)
/-- Razlaga: odbojnost je r² ne glede na predznak; kar se ne odbije, gre naprej: 1 − r² = n₂cos θ₂·t²/(n₁cos θ₁) (tok skozi enoto meje je sorazmeren z n·cos θ·E²).
trditev: UNI-ULFMF-OPTIKA/polarizacija#odbojnost
besedilo: »odbojnost (delež odbite gostote toka) je $R_s = r_s^2$ oziroma $R_p = r_p^2$.« -/
theorem odbojnost (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (k A : ℝ) (hk : 0 < k) (hA : 0 < A) (φ : ℝ) :
    Ja k (lin (rs * A) φ) / Ja k (lin A φ) = rs ^ 2 ∧ Ja k (lin (rp * A) φ) / Ja k (lin A φ) = rp ^ 2 ∧ (-rs) ^ 2 = rs ^ 2 ∧
      1 - rs ^ 2 = n₂ * cos (st y) * ts ^ 2 / (n₁ * cos (st x)) ∧ 1 - rp ^ 2 = n₂ * cos (st y) * tp ^ 2 / (n₁ * cos (st x)) := by
  have h1 := o.h1; obtain ⟨-, a, -, b⟩ := o.poz; obtain ⟨e, f⟩ := hs; obtain ⟨g, h⟩ := hp
  simp only [ja_lin]
  refine ⟨by field_simp, by field_simp, by ring, ?_, ?_⟩
  · rw [eq_div_iff (by positivity)]; subst e; linear_combination (1 + rs) * f
  · rw [eq_div_iff (by positivity)]; linear_combination cos (st x) * (1 - rp) * g + n₂ * tp * h
example := odbojnost 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz 1 1 one_pos one_pos 0
/-- Brewstrov izrek, drugi del: p-komponente v odbiti svetlobi ni, s-komponenta je, kota sta komplementarna.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-s-polarizirana
besedilo: »se p-komponenta sploh ne odbije; odbita svetloba je v celoti s-polarizirana. Pri tem kotu sta odbiti in lomljeni žarek pravokotna: $\theta_B + \theta_2 = 90^\circ$.« -/
theorem brewster_s (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) (h : tan (st x) = n₂ / n₁) :
    rp = 0 ∧ rs ≠ 0 ∧ x + y = 90 ∧ ∀ A B, (rs * A, rp * B) = lin (rs * A) (st 0) := by
  have b := brewster _ _ _ _ _ _ o hp hn; have r0 := b.1.2 h
  exact ⟨r0, fun e => by have := s_mocneje _ _ _ _ _ _ _ _ o hs hp hn; rw [e, r0] at this; exact lt_irrefl _ this, b.2.1 r0, fun A B => ((ribic _ _ _ _ _ _ _ _ A B o hs hp hn).2 h).1⟩
/-- pomozno -/ theorem tan_vz : tan (st (kt (1.5 / 1))) = 1.5 / 1 := (kt_p (by norm_num)).2.2
example := brewster_s 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num) tan_vz
/-- Dokaz v lekciji: θ₂ = 90° − θ₁ da r_p = 0 (števec ni nič), sin θ₂ = cos θ₁ in lomni zakon tan θ₁ = n₂/n₁; |tan(θ₁ + δ)| raste čez vse meje, ko gre vsota proti 90°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-dokaz
besedilo: »**Dokaz.** Imenovalec $\tan(\theta_1 + \theta_2)$ v $r_p$ postane neskončen, ko je $\theta_1 + \theta_2 = 90^\circ$; tedaj je $r_p = 0$, števec pa ni nič, ker je $\theta_1 \ne \theta_2$. Iz $\theta_2 = 90^\circ - \theta_1$ je $\sin\theta_2 = \cos\theta_1$, zato lomni zakon da $n_1\sin\theta_1 = n_2\cos\theta_1$ oziroma $\tan\theta_1 = n_2/n_1$.« -/
theorem brewster_dokaz (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (hn : n₁ ≠ n₂) (e : x + y = 90) :
    Tendsto (fun z => |tan z|) (𝓝[≠] (st 90)) atTop ∧ r = 0 ∧ tan (st (x - y)) ≠ 0 ∧ x ≠ y ∧ sin (st y) = cos (st x) ∧ n₁ * sin (st x) = n₂ * cos (st x) ∧ tan (st x) = n₂ / n₁ := by
  have b := brewster _ _ _ _ _ _ o h hn; have ey : y = 90 - x := by linarith
  have l := o.lom; unfold Lom at l
  have sy : sin (st y) = cos (st x) := by rw [ey, s_k]
  refine ⟨?_, b.2.2 e, ?_, x_ne_y o hn, sy, by rw [← sy]; exact l, b.1.1 (b.2.2 e)⟩
  · have := tendsto_abs_tan_atTop 0; simpa [st, show (90 : ℝ) * π / 180 = π / 2 by ring] using this
  · rw [tan_eq_sin_div_cos]; exact div_ne_zero (fun e => x_ne_y o hn (sin_raz o.x0.le o.x9 o.y0 o.y9 e)) o.vs.2.ne'
/-- pomozno -/ theorem v90 : kt (1.5 / 1) + (90 - kt (1.5 / 1)) = 90 := by ring
example := brewster_dokaz 1 1.5 _ _ _ _ o_vz p_vz (by norm_num) v90
/-- Za izpit: pogoj θ₁ + θ₂ = 90° in lomni zakon data Brewstrov zakon.
trditev: UNI-ULFMF-OPTIKA/polarizacija#izpit-brewster
besedilo: »Brewstrov zakon, dokaz iz pogoja $\theta_1 + \theta_2 = 90^\circ$ in lomnega zakona« -/
theorem izpit_brewster (n₁ n₂ x y : ℝ) (o : Odboj n₁ n₂ x y) (e : x + y = 90) : tan (st x) = n₂ / n₁ := by
  have l := o.lom; unfold Lom at l; rw [show y = 90 - x by linarith, s_k] at l
  have := o.h1; rw [tan_eq_sin_div_cos, div_eq_div_iff o.poz.2.1.ne' (by positivity)]; linarith
example := izpit_brewster 1 1.5 _ _ o_vz v90
/-- Za izpit: r_p = 0 (za različni snovi) natanko pri θ₁ + θ₂ = 90°, sicer sta razmerji kvocienta sinusov in tangensov.
trditev: UNI-ULFMF-OPTIKA/polarizacija#izpit-fresnel
besedilo: »Fresnelovi razmerji $r_s$ in $r_p$ ter kdaj je $r_p = 0$.« -/
theorem izpit_fresnel (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) :
    rs = -(sin (st (x - y)) / sin (st (x + y))) ∧ (cos (st (x + y)) ≠ 0 → tan (st (x + y)) ≠ 0 ∧ rp = tan (st (x - y)) / tan (st (x + y))) ∧ (rp = 0 ↔ x + y = 90) :=
  ⟨fresnel_s _ _ _ _ _ _ o hs, fresnel_p _ _ _ _ _ _ o hp, (brewster _ _ _ _ _ _ o hp hn).2⟩
example := izpit_fresnel 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num)
/-- Naloga 2, korak 2: števec je različen od nič natanko za različni snovi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-dva-brewster
besedilo: »Brewster: $r_p = \tan(\theta_1 - \theta_2)/\tan(\theta_1 + \theta_2)$ je nič, ko je $\theta_1 + \theta_2 = 90^\circ$ (in $\theta_1 \ne \theta_2$, torej $n_1 \ne n_2$).« -/
theorem naloga2_brewster (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) : (x + y = 90 → r = 0) ∧ (x ≠ y ↔ n₁ ≠ n₂) := by
  refine ⟨fun e => ?_, fun a b => a ?_, x_ne_y o⟩
  · have k := fr_p o h; obtain ⟨a, b⟩ := o.vs; rw [e, c90, mul_zero] at k; rw [← e] at k; exact (mul_eq_zero.1 k).resolve_right (by positivity)
  · have l := o.lom; unfold Lom at l; rw [b] at l
    exact kot_eq o.x0.le o.x9.le o.y0 o.y9.le (mul_left_cancel₀ o.h2.ne' l)
example := naloga2_brewster 1 1.5 _ _ _ _ o_vz p_vz
/-- Naloga 2, korak 3.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-dva-lomni
besedilo: »Lomni zakon s $\sin\theta_2 = \sin(90^\circ - \theta_1) = \cos\theta_1$ da $n_1\sin\theta_B = n_2\cos\theta_B$, torej $\tan\theta_B = n_2/n_1$.« -/
theorem naloga2_lomni (n₁ n₂ x y : ℝ) (o : Odboj n₁ n₂ x y) (e : y = 90 - x) : sin (st y) = cos (st x) ∧ n₁ * sin (st x) = n₂ * cos (st x) ∧ tan (st x) = n₂ / n₁ := by
  have l := o.lom; unfold Lom at l
  have sy : sin (st y) = cos (st x) := by rw [e, s_k]
  exact ⟨sy, by rw [← sy]; exact l, izpit_brewster _ _ _ _ o (by linarith)⟩
example := naloga2_lomni 1 1.5 _ _ o_vz rfl
/-- Smer žarka, ki z ravnino meje (vodoravnico) oklepa kot a. -/
noncomputable def smer (a : ℝ) : ℝ × ℝ := (cos (st a), sin (st a))
/-- Naloga 2, korak 4: odbiti žarek ima smer 90° − θ_B nad mejo, lomljeni 90° − θ₂ pod njo; kot med njima je 180° − (θ_B + θ₂) in je pravi natanko pri vsoti 90°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#pravokotna-zarka
besedilo: »Pravokotnost: odbiti žarek oklepa z mejno ploskvijo kot $90^\circ - \theta_B$, lomljeni (na drugi strani pravokotnice) kot $90^\circ - \theta_2$. Kot med žarkoma je zato $(90^\circ - \theta_B) + (90^\circ - \theta_2) = 180^\circ - (\theta_B + \theta_2) = 90^\circ$.« -/
theorem pravokotna (x y : ℝ) (x0 : 0 ≤ x) (x9 : x < 90) (y0 : 0 ≤ y) (y9 : y < 90) : (90 - x) - -(90 - y) = 180 - (x + y) ∧
    (smer (90 - x)).1 * (smer (-(90 - y))).1 + (smer (90 - x)).2 * (smer (-(90 - y))).2 = cos (st (180 - (x + y))) ∧
      ((smer (90 - x)).1 * (smer (-(90 - y))).1 + (smer (90 - x)).2 * (smer (-(90 - y))).2 = 0 ↔ x + y = 90) ∧ (x + y = 90 → 180 - (x + y) = 90) := by
  have e : (smer (90 - x)).1 * (smer (-(90 - y))).1 + (smer (90 - x)).2 * (smer (-(90 - y))).2 = cos (st (180 - (x + y))) := by
    simp only [smer]; rw [← cos_sub, ← st_s]; congr 2; ring
  refine ⟨by ring, e, ?_, fun h => by linarith⟩
  rw [e, ← cos_vs x0 x9 y0 y9, show st (180 - (x + y)) = π - st (x + y) by unfold st; ring, cos_pi_sub, neg_eq_zero]
example := pravokotna 50 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Risba odboja: pri prehodu v gostejšo snov je lomljeni žarek bližje pravokotnici; pri Brewstrovem kotu je θ₂ = 90° − θ_B.
trditev: UNI-ULFMF-OPTIKA/polarizacija#risba-brewster
besedilo: »Lomljeni žarek je bližje pravokotnici ($\theta_2 = 90^\circ - \theta_B$).« -/
theorem risba (n₁ n₂ x y r t : ℝ) (o : Odboj n₁ n₂ x y) (h : MejaP n₁ n₂ x y r t) (hn : n₁ < n₂) (hr : r = 0) : y < x ∧ y = 90 - x := by
  refine ⟨?_, by linarith [(brewster _ _ _ _ _ _ o h hn.ne).2.1 hr]⟩
  rw [← sin_raste_iff o.y0 o.y9.le o.x0.le o.x9.le]
  have l := o.lom; unfold Lom at l; have := o.poz.1; have := o.h2
  refine lt_of_mul_lt_mul_left (a := n₂) ?_ o.h2.le
  rw [← l]; exact mul_lt_mul_of_pos_right hn (by assumption)
example := risba 1 1.5 _ _ _ _ o_vz p_vz (by norm_num) rfl
/-- Kot x je Brewstrov kot za prehod iz n₁ v n₂: pri njem je odboj p-komponente nič. -/
def Bk (n₁ n₂ x : ℝ) : Prop := ∃ y t, Odboj n₁ n₂ x y ∧ MejaP n₁ n₂ x y 0 t
/-- Brewstrov kot obstaja in je en sam: x = arctan(n₂/n₁), lomni kot je 90° − x.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-dva-formuli
besedilo: »$\tan\theta_B = \dfrac{n_2}{n_1}$, $\theta_2 = 90^\circ - \theta_B$« -/
theorem bk (n₁ n₂ x : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hn : n₁ ≠ n₂) : (Bk n₁ n₂ x ↔ x = kt (n₂ / n₁)) ∧ ∀ y, Odboj n₁ n₂ (kt (n₂ / n₁)) y → y = 90 - kt (n₂ / n₁) := by
  refine ⟨⟨?_, ?_⟩, fun y o => ?_⟩
  · rintro ⟨y, t, o, h⟩; exact kt_en o.x0.le o.x9 ((brewster _ _ _ _ _ _ o h hn).1.1 rfl)
  · rintro rfl; exact ⟨_, _, brew_obst n₁ n₂ h1 h2⟩
  · have o' := (brew_obst n₁ n₂ h1 h2).1; have a := o.lom; have b := o'.lom; unfold Lom at a b
    exact kot_eq o.y0 o.y9.le o'.y0 o'.y9.le (mul_left_cancel₀ h2.ne' (a.symm.trans b))
example := bk 1 1.5 60 one_pos (by norm_num) (by norm_num)
/-- pomozno -/ theorem bk1 (n x : ℝ) (h : 0 < n) (hn : 1 ≠ n) : Bk 1 n x ↔ x = kt n := by rw [(bk 1 n x one_pos h hn).1, div_one]
/-- pomozno -/ theorem kv : 53.055 < kt 1.33 ∧ kt 1.33 < 53.07 := by
  have a := sin_meja 53.055 0.799212 0.799214 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 53.055 0.601047 0.601049 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 53.07 0.799369 0.799371 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 53.07 0.600838 0.600840 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])
/-- pomozno -/ theorem ks52 : 56.655 < kt 1.52 ∧ kt 1.52 < 56.665 := by
  have a := sin_meja 56.655 0.835375 0.835377 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 56.655 0.549678 0.549680 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 56.665 0.835471 0.835473 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 56.665 0.549532 0.549534 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])
/-- pomozno -/ theorem k150 : 56.305 < kt 1.5 ∧ kt 1.5 < 56.315 := by
  have a := sin_meja 56.305 0.832002 0.832003 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 56.305 0.554771 0.554773 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 56.315 0.832098 0.832100 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 56.315 0.554626 0.554628 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])
/-- pomozno -/ theorem k150o : 56.3075 < kt 1.5 ∧ kt 1.5 < 56.3125 := by
  have a := sin_meja 56.3075 0.832026 0.832028 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 56.3075 0.554735 0.554737 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 56.3125 0.832074 0.832076 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 56.3125 0.554662 0.554664 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])
/-- pomozno -/ theorem kobr {n : ℝ} (h : 0 < n) : kt (1 / n) = 90 - kt n := by
  obtain ⟨a, b, c⟩ := kt_p h.le
  have a' : kt n ≠ 0 := fun e => by rw [e] at c; simp [st] at c; exact absurd c h.ne
  refine (kt_en (by linarith) (by have := lt_of_le_of_ne a (Ne.symm a'); linarith) ?_).symm
  generalize kt n = z at *
  rw [tan_eq_sin_div_cos, s_k, c_k, ← c, tan_eq_sin_div_cos, one_div_div]
/-- pomozno -/ theorem ks15 : 41.75 < ks (1 / 1.5) ∧ ks (1 / 1.5) < 41.85 := by
  obtain ⟨a, b, c⟩ := ks_p (u := 1 / 1.5) (by norm_num) (by norm_num)
  exact kot 41.75 41.85 a b c (by norm_num) (by norm_num) (by norm_num) (lt_trans (sin_meja 41.75 0.6 0.6659 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
    (lt_trans (by norm_num) (sin_meja 41.85 0.6671 0.7 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
/-- Preizkus: tudi pri izhodu iz snovi v zrak Brewstrov kot obstaja in je manjši od mejnega kota arcsin(1/n); za n = 1,5 je okoli 33,7°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#izhod-iz-stekla
besedilo: »Da: $\tan\theta_B = 1/n$, kar je manj od mejnega kota totalnega odboja, zato kot obstaja (za $n = 1{,}5$ okoli $33{,}7^\circ$).« -/
theorem izhod (n : ℝ) (hn : 1 < n) : Bk n 1 (kt (1 / n)) ∧ tan (st (kt (1 / n))) = 1 / n ∧ kt (1 / n) < ks (1 / n) ∧ |kt (1 / 1.5) - 33.7| < 0.05 := by
  have p : 0 < n := by linarith
  have q : 0 < 1 / n := by positivity
  have q1 : 1 / n < 1 := by rw [div_lt_one p]; exact hn
  obtain ⟨a, b, c⟩ := kt_p q.le; obtain ⟨d, e, f⟩ := ks_p q.le q1.le
  refine ⟨((bk n 1 _ p one_pos hn.ne').1).2 rfl, c, ?_, ?_⟩
  · rw [← sin_raste_iff a b.le d e, f]
    have cp := cos_poz a b; have o := (brew_obst n 1 p one_pos).1
    have s : cos (st (kt (1 / n))) < 1 := by
      have := o.poz.1; have := sin_sq_add_cos_sq (st (kt (1 / n))); nlinarith
    have : sin (st (kt (1 / n))) = 1 / n * cos (st (kt (1 / n))) := by
      rw [tan_eq_sin_div_cos, div_eq_iff cp.ne'] at c; exact c
    rw [this]; nlinarith
  · rw [kobr (by norm_num)]; have := k150; exact bl 33.68 33.7 (by constructor <;> linarith) (by norm_num) (by norm_num)
example := izhod 1.5 (by norm_num)
/-- Primer 2, korak 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-voda
besedilo: »Voda: $\tan\theta_B = 1{,}33$, zato $\theta_B \approx 53{,}1^\circ$.« -/
theorem brew_voda (x : ℝ) (h : Bk 1 1.33 x) : tan (st x) = 1.33 ∧ |x - 53.1| < 0.05 := by
  rw [bk1 _ _ (by norm_num) (by norm_num)] at h; subst h; exact ⟨(kt_p (by norm_num)).2.2, bl _ _ kv (by norm_num) (by norm_num)⟩
/-- pomozno -/ theorem bv (n : ℝ) (h : 0 < n) (hn : 1 ≠ n) : Bk 1 n (kt n) := (bk1 n _ h hn).2 rfl
example := brew_voda _ (bv 1.33 (by norm_num) (by norm_num))
/-- pomozno -/ theorem s531 : 0.79965 < sin (st 53.1) ∧ sin (st 53.1) < 0.79975 := sin_meja 53.1 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem s369 : 0.60035 < sin (st 36.9) ∧ sin (st 36.9) < 0.60045 := sin_meja 36.9 _ _ _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2, korak 2: lomni kot in preizkus z lomnim zakonom.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-voda-lomni
besedilo: »Odbiti in lomljeni žarek sta pri Brewstrovem kotu pravokotna, zato $\theta_2 = 90^\circ - 53{,}1^\circ = 36{,}9^\circ$. Preizkus z lomnim zakonom: $\sin 53{,}1^\circ/\sin 36{,}9^\circ \approx 0{,}800/0{,}600 \approx 1{,}33$. ✓« -/
theorem brew_voda_lom (y : ℝ) (o : Odboj 1 1.33 (kt 1.33) y) : y = 90 - kt 1.33 ∧ |y - 36.9| < 0.05 ∧ (90 - 53.1 : ℝ) = 36.9 ∧ |sin (st 53.1) - 0.800| < 0.0005 ∧ |sin (st 36.9) - 0.600| < 0.0005 ∧
    |sin (st 53.1) / sin (st 36.9) - 1.33| < 0.005 := by
  have e := (bk 1 1.33 0 one_pos (by norm_num) (by norm_num)).2 y (by rw [div_one]; exact o)
  rw [div_one] at e; have := kv; have a := s531; have b := s369
  refine ⟨e, by rw [e]; exact bl 36.93 36.945 (by constructor <;> linarith) (by norm_num) (by norm_num), by norm_num, bl _ _ a (by norm_num) (by norm_num), bl _ _ b (by norm_num) (by norm_num), ?_⟩
  have p : 0 < sin (st 36.9) := by linarith [b.1]
  refine bl 1.33 1.334 ⟨?_, ?_⟩ (by norm_num) (by norm_num)
  · rw [lt_div_iff₀ p]; linarith [a.1, b.2]
  · rw [div_lt_iff₀ p]; linarith [a.2, b.1]
/-- pomozno -/ theorem o1 (n : ℝ) (h : 0 < n) : Odboj 1 n (kt n) (90 - kt n) := by have := (brew_obst 1 n one_pos h).1; rwa [div_one] at this
example := brew_voda_lom _ (o1 1.33 (by norm_num))
/-- pomozno -/ theorem kt_raste {a b : ℝ} (h : a < b) : kt a < kt b := by have hp := pi_pos; have := arctan_strictMono h; unfold kt; gcongr
/-- Primer 2, korak 3; večji lomni količnik da večji Brewstrov kot.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-steklo
besedilo: »Steklo: $\tan\theta_B = 1{,}52$, zato $\theta_B \approx 56{,}7^\circ$ in $\theta_2 \approx 33{,}3^\circ$. Večji lomni količnik da večji Brewstrov kot.« -/
theorem brew_steklo (x y : ℝ) (h : Bk 1 1.52 x) (o : Odboj 1 1.52 x y) : tan (st x) = 1.52 ∧ |x - 56.7| < 0.05 ∧ |y - 33.3| < 0.05 ∧ ∀ n n' z z' : ℝ, 1 < n → n < n' → Bk 1 n z → Bk 1 n' z' → z < z' := by
  rw [bk1 _ _ (by norm_num) (by norm_num)] at h; subst h; have := ks52
  have e := (bk 1 1.52 0 one_pos (by norm_num) (by norm_num)).2 y (by rw [div_one]; exact o)
  rw [div_one] at e
  refine ⟨(kt_p (by norm_num)).2.2, bl _ _ this (by norm_num) (by norm_num), by rw [e]; exact bl 33.33 33.35 (by constructor <;> linarith) (by norm_num) (by norm_num), fun n n' z z' h1 h2 hz hz' => ?_⟩
  rw [bk1 _ _ (by linarith) h1.ne] at hz; rw [bk1 _ _ (by linarith) (by linarith)] at hz'
  rw [hz, hz']; exact kt_raste h2
example := brew_steklo _ _ (bv 1.52 (by norm_num) (by norm_num)) (o1 1.52 (by norm_num))
/-- Primer 2, korak 4: s-komponenta je na osi 0° (vzporedno z gladino), p v smeri 90°. Filter z osjo a odbito svetlobo zaduši le pri a = 90°, v vpadni ravnini.
trditev: UNI-ULFMF-OPTIKA/polarizacija#filter-v-vpadni-ravnini
besedilo: »prepustna os filtra pravokotna nanjo, torej v vpadni ravnini.« -/
theorem filter (A a : ℝ) (hA : A ≠ 0) (h0 : 0 ≤ a) (h1 : a ≤ 90) : Pol 1 a (lin A (st 0)) = 0 ↔ a = 90 := by
  constructor
  · intro h
    have : Ja 1 (Pol 1 a (lin A (st 0))) = 0 := by rw [h]; simp [Ja]
    rw [pol_lin, ja_lin, ← st_s, sub_zero, sqrt_one] at this
    have c : cos (st a) = 0 := by simpa [hA] using this
    by_contra k; exact (cos_poz h0 (lt_of_le_of_ne h1 k)).ne' c
  · rintro rfl; simp [Pol, lin, c0, s0, c90]
example := filter 1 90 one_ne_zero (by norm_num) le_rfl
/-- Primer 2, odgovor.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-odgovor
besedilo: »voda $\theta_B \approx 53{,}1^\circ$ ($\theta_2 \approx 36{,}9^\circ$), steklo $\theta_B \approx 56{,}7^\circ$ ($\theta_2 \approx 33{,}3^\circ$)« -/
theorem brew_odgovor : |kt 1.33 - 53.1| < 0.05 ∧ |(90 - kt 1.33) - 36.9| < 0.05 ∧ |kt 1.52 - 56.7| < 0.05 ∧ |(90 - kt 1.52) - 33.3| < 0.05 :=
  ⟨(brew_voda _ (bv 1.33 (by norm_num) (by norm_num))).2, (brew_voda_lom _ (o1 1.33 (by norm_num))).2.1, (brew_steklo _ _ (bv 1.52 (by norm_num) (by norm_num)) (o1 1.52 (by norm_num))).2.1,
    (brew_steklo _ _ (bv 1.52 (by norm_num) (by norm_num)) (o1 1.52 (by norm_num))).2.2.1⟩
/-- Pogosta napaka: sin θ = n₂/n₁ pri vodi nima rešitve, pri izhodu iz vode pa je mejni kot, ne Brewstrov.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewster-sinus
besedilo: »Ta zveza spominja na mejni kot totalnega odboja. Pravilno je $\tan\theta_B = n_2/n_1$; za vodo $53{,}1^\circ$, ne $\sin^{-1}$ česar koli.« -/
theorem brew_sinus : (∀ x : ℝ, sin (st x) ≠ 1.33) ∧ tan (st (kt 1.33)) = 1.33 / 1 ∧ |kt 1.33 - 53.1| < 0.05 ∧ (∀ y, Lom 1.33 1 (ks (1 / 1.33)) y → sin (st y) = 1) := by
  refine ⟨fun x h => by have := sin_le_one (st x); rw [h] at this; norm_num at this, by rw [(kt_p (by norm_num)).2.2, div_one], brew_odgovor.1, fun y h => ?_⟩
  unfold Lom at h; rw [(ks_p (by norm_num) (by norm_num)).2.2, one_mul] at h; rw [← h]; norm_num
example := brew_sinus.2.2.2 90 (by unfold Lom; rw [(ks_p (by norm_num) (by norm_num)).2.2, s90]; norm_num)
/-- pomozno -/ theorem kvs : 48.8 < kt (1.52 / 1.33) ∧ kt (1.52 / 1.33) < 48.83 := by
  have a := sin_meja 48.8 0.752414 0.752416 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := cos_meja 48.8 0.658689 0.658690 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := sin_meja 48.83 0.752759 0.752761 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := cos_meja 48.83 0.658295 0.658296 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ktm (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by linarith [a.2, b.1]) (by linarith [c.1, d.2])
/-- Naloga 2, korak 5: voda–steklo; kot obstaja za vsak par različnih snovi, pri n₂ > n₁ se vsak žarek lomi (ni totalnega odboja).
trditev: UNI-ULFMF-OPTIKA/polarizacija#voda-steklo
besedilo: »Voda–steklo: $\tan\theta_B = 1{,}52/1{,}33 \approx 1{,}143$, zato $\theta_B \approx 48{,}8^\circ$. Kot obstaja za vsak par $n_1 \ne n_2$, saj $\tan$ zavzame vse pozitivne vrednosti; ker je $n_2 > n_1$, totalnega odboja ni.« -/
theorem voda_steklo : |(1.52 / 1.33 : ℝ) - 1.143| < 0.0005 ∧ |kt (1.52 / 1.33) - 48.8| < 0.05 ∧ (∀ n₁ n₂ : ℝ, 0 < n₁ → 0 < n₂ → n₁ ≠ n₂ → ∃ x, Bk n₁ n₂ x) ∧
    (∀ n₁ n₂ x : ℝ, 0 < n₁ → n₁ < n₂ → 0 ≤ x → x < 90 → ∃ y, 0 ≤ y ∧ y < 90 ∧ Lom n₁ n₂ x y) := by
  refine ⟨by norm_num [abs_lt], ?_, fun a b h1 h2 h => ⟨_, (bk a b _ h1 h2 h).1.2 rfl⟩, fun a b x h1 h h0 h9 => ?_⟩
  · exact bl _ _ kvs (by norm_num) (by norm_num)
  · have h2 : 0 < b := h1.trans h
    have s := sin_nn h0 h9.le; have s1 := sin_le_one (st x)
    have u : a / b * sin (st x) < 1 := by
      have : a / b < 1 := by rw [div_lt_one h2]; exact h
      have : 0 < a / b := by positivity
      nlinarith
    have u0 : 0 ≤ a / b * sin (st x) := by positivity
    obtain ⟨p, -, q⟩ := ks_p u0 u.le
    exact ⟨_, p, ks_o u0 u, by unfold Lom; rw [q]; field_simp⟩
example := voda_steklo.2.2.2 1.33 1.52 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-OPTIKA/polarizacija#voda-steklo-odgovor
besedilo: »Odgovor: $\theta_B \approx 48{,}8^\circ$; pri tem kotu je od vode na steklo odbita svetloba povsem s-polarizirana.« -/
theorem voda_steklo_odg (x y rs ts rp tp : ℝ) (o : Odboj 1.33 1.52 x y) (hs : MejaS 1.33 1.52 x y rs ts) (hp : MejaP 1.33 1.52 x y rp tp) (h : tan (st x) = 1.52 / 1.33) :
    |x - 48.8| < 0.05 ∧ rp = 0 ∧ rs ≠ 0 := by
  have b := brewster_s _ _ _ _ _ _ _ _ o hs hp (by norm_num) h
  rw [kt_en o.x0.le o.x9 h]; exact ⟨voda_steklo.2.1, b.1, b.2.1⟩
/-- pomozno -/ theorem ovs : Odboj 1.33 1.52 (kt (1.52 / 1.33)) (90 - kt (1.52 / 1.33)) := (brew_obst 1.33 1.52 (by norm_num) (by norm_num)).1
/-- pomozno -/ theorem pvs : MejaP 1.33 1.52 (kt (1.52 / 1.33)) (90 - kt (1.52 / 1.33)) 0 (1.33 / 1.52) := (brew_obst 1.33 1.52 (by norm_num) (by norm_num)).2
example := voda_steklo_odg _ _ _ _ _ _ ovs (s_vz _ _ _ _ ovs) pvs (kt_p (by norm_num)).2.2
/-- Povzetek.
trditev: UNI-ULFMF-OPTIKA/polarizacija#povzetek-brewster
besedilo: »Pri odboju pod Brewstrovim kotom, $\tan\theta_B = n_2/n_1$, je odbita svetloba povsem s-polarizirana, odbiti in lomljeni žarek sta pravokotna.« -/
theorem povzetek_brew (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) (h : tan (st x) = n₂ / n₁) :
    rp = 0 ∧ rs ≠ 0 ∧ (smer (90 - x)).1 * (smer (-(90 - y))).1 + (smer (90 - x)).2 * (smer (-(90 - y))).2 = 0 := by
  have b := brewster_s _ _ _ _ _ _ _ _ o hs hp hn h
  exact ⟨b.1, b.2.1, (pravokotna x y o.x0.le o.x9 o.y0 o.y9).2.2.1.2 b.2.2.1⟩
example := povzetek_brew 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num) tan_vz
/-- Kviz: arcsin 0,667 ≈ 41,8°, a zveza s sinusom ne da Brewstrovega kota.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-arkus-sinus
besedilo: »$\arcsin 0{,}667$ je res $41{,}8^\circ$; računanje je pravilno, napačna je že zveza.« -/
theorem kviz_arcsin : |ks 0.667 - 41.8| < 0.05 ∧ ¬Bk 1 1.5 (ks 0.667) := by
  obtain ⟨a, b, c⟩ := ks_p (u := 0.667) (by norm_num) (by norm_num)
  have k := kot 41.75 41.845 a b c (by norm_num) (by norm_num) (by norm_num) (lt_trans (sin_meja 41.75 0.6 0.6659 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))
    (lt_trans (by norm_num) (sin_meja 41.845 0.6671 0.7 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1)
  refine ⟨bl _ _ k (by norm_num) (by norm_num), fun h => ?_⟩
  rw [bk1 _ _ (by norm_num) (by norm_num)] at h; linarith [k150.1, k.2]
/-- Kviz: 41,8° je mejni kot pri izhodu iz stekla, Brewstrov kot za izhod je okoli 33,7°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-mejni-kot
besedilo: »$41{,}8^\circ$ je mejni kot totalnega odboja pri izhodu iz stekla. Brewstrov kot za izhod je $\arctan(1/1{,}5) \approx 33{,}7^\circ$.« -/
theorem kviz_mejni : |ks (1 / 1.5) - 41.8| < 0.05 ∧ (∀ x y : ℝ, ks (1 / 1.5) < x → x ≤ 90 → ¬Lom 1.5 1 x y) ∧ Bk 1.5 1 (kt (1 / 1.5)) ∧ |kt (1 / 1.5) - 33.7| < 0.05 ∧ kt (1 / 1.5) ≠ ks (1 / 1.5) := by
  have h := izhod 1.5 (by norm_num); obtain ⟨a, b, c⟩ := ks_p (u := 1 / 1.5) (by norm_num) (by norm_num)
  refine ⟨bl _ _ ks15 (by norm_num) (by norm_num), fun x y hx h9 l => ?_, h.1, h.2.2.2, h.2.2.1.ne⟩
  have := sin_raste a hx h9; rw [c] at this; have := sin_le_one (st y); unfold Lom at l; linarith
example := kviz_mejni.2.1 50 0 (by linarith [ks15.2]) (by norm_num)
/-- Kviz: Brewstrov kot stekla v zraku je okoli 56,3°, zveza s sinusom je mejni kot.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-brewster-steklo
besedilo: »Pri Brewstrovem kotu sta odbiti in lomljeni žarek pravokotna, kar z lomnim zakonom da $\tan\theta_B = n_2/n_1 = 1{,}50$ in $\theta_B \approx 56{,}3^\circ$. Zveza s sinusom je mejni kot totalnega odboja.« -/
theorem kviz_steklo (x y r t : ℝ) (o : Odboj 1 1.5 x y) (h : MejaP 1 1.5 x y r t) (hr : r = 0) : x + y = 90 ∧ tan (st x) = 1.5 / 1 ∧ |x - 56.3| < 0.05 ∧ (∀ z, Lom 1.5 1 (ks (1 / 1.5)) z → sin (st z) = 1) := by
  have b := brewster _ _ _ _ _ _ o h (by norm_num); have e := b.1.1 hr
  refine ⟨b.2.1 hr, e, ?_, fun z l => ?_⟩
  · rw [kt_en o.x0.le o.x9 e, div_one]; exact bl _ _ k150 (by norm_num) (by norm_num)
  · unfold Lom at l; rw [(ks_p (by norm_num) (by norm_num)).2.2, one_mul] at l; rw [← l]; norm_num
example := kviz_steklo _ _ _ _ o_vz p_vz rfl

/-! ## En vmesni polarizator in veriga enakih zasukov -/

/-- Osi, ki nastanejo z zaporednimi zasuki iz seznama, začenši pri a. -/
noncomputable def osi (a : ℝ) : List ℝ → List ℝ
  | [] => []
  | d :: l => (a + d) :: osi (a + d) l
/-- Prvi polarizator pri 0° in N enakih zasukov po 90°/N. -/
noncomputable def Vn (N : ℕ) : List ℝ := 0 :: osi 0 (List.replicate N (90 / N))
/-- Delež cos^{2N}(90°/N). -/
noncomputable def cN (N : ℕ) : ℝ := cos (st (90 / N)) ^ (2 * N)
/-- pomozno -/ theorem osi_len (l : List ℝ) : ∀ a, (osi a l).length = l.length := by induction l with
  | nil => intro a; rfl
  | cons d l ih => intro a; simp [osi, ih]
/-- pomozno -/ theorem fk_osi (l : List ℝ) : ∀ a, fk a (osi a l) = (l.map fun d => cos (st d) ^ 2).prod := by induction l with
  | nil => intro a; rfl
  | cons d l ih => intro a; rw [osi, fk, ih, List.map_cons, List.prod_cons, add_sub_cancel_left]
/-- pomozno -/ theorem osi_zadnja (l : List ℝ) : ∀ a, (osi a l).getLastD a = a + l.sum := by induction l with
  | nil => intro a; simp [osi]
  | cons d l ih => intro a; rw [osi, List.getLastD_cons, ih, List.sum_cons]; ring
/-- pomozno -/ theorem vn_l (N : ℕ) (hN : N ≠ 0) : (osi 0 (List.replicate N (90 / N : ℝ))).getLastD 0 = 90 ∧ (Vn N).length = N + 1 := by
  have : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  constructor
  · rw [osi_zadnja, List.sum_replicate, nsmul_eq_mul]; field_simp; ring
  · simp [Vn, osi_len]
/-- pomozno -/ theorem vn_f (N : ℕ) (η I₀ : ℝ) (hη : 0 ≤ η) (hI : 0 ≤ I₀) : In η I₀ (Vn N) = I₀ / 2 * η ^ (N + 1) * cN N := by
  rw [Vn, veriga_nepol η I₀ 0 _ hη hI, fk_osi, osi_len, List.length_replicate, List.map_replicate, List.prod_replicate, ← pow_mul, cN]
/-- pomozno -/ theorem vn_1 (N : ℕ) (I₀ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ (Vn N) = I₀ / 2 * cN N := by rw [vn_f N 1 I₀ zero_le_one hI, one_pow, mul_one]
/-- pomozno -/ theorem en_v (I₀ θ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [0, θ, 90] = I₀ / 2 * cos (st θ) ^ 2 * sin (st θ) ^ 2 := by rw [in1 hI]; simp only [fk, sub_zero, c_k]; ring
/-- pomozno -/ theorem s2 (θ : ℝ) : sin (st (2 * θ)) = 2 * sin (st θ) * cos (st θ) := by rw [show st (2 * θ) = 2 * st θ by unfold st; ring, sin_two_mul]
/-- Primer 3, formuli: osi 0°, θ, 90° oziroma N korakov po 90°/N (zadnja os je pri 90°).
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-formuli
besedilo: »En vmesni: $I(\theta) = \dfrac{I_0}{2}\cos^2\theta\,\sin^2\theta = \dfrac{I_0}{8}\sin^2 2\theta$. $N$ korakov po $90^\circ/N$: $I_N = \dfrac{I_0}{2}\cos^{2N}\dfrac{90^\circ}{N}$.« -/
theorem primer3_formuli (I₀ θ : ℝ) (N : ℕ) (hI : 0 ≤ I₀) (hN : N ≠ 0) : In 1 I₀ [0, θ, 90] = I₀ / 2 * cos (st θ) ^ 2 * sin (st θ) ^ 2 ∧ In 1 I₀ [0, θ, 90] = I₀ / 8 * sin (st (2 * θ)) ^ 2 ∧
    In 1 I₀ (Vn N) = I₀ / 2 * cos (st (90 / N)) ^ (2 * N) ∧ (osi 0 (List.replicate N (90 / N : ℝ))).getLastD 0 = 90 :=
  ⟨en_v I₀ θ hI, by rw [en_v I₀ θ hI, s2]; ring, vn_1 N I₀ hI, (vn_l N hN).1⟩
example := primer3_formuli 600 30 3 (by norm_num) (by norm_num)
/-- Primer 3, korak 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-vmesni
besedilo: »Za prvim polarizatorjem je $I_0/2 = 300\,\mathrm{W/m^2}$. Vmesni je zasukan za $\theta$, zadnji je glede nanj zasukan za $90^\circ - \theta$, zato $I(\theta) = \tfrac{I_0}{2}\cos^2\theta\cos^2(90^\circ - \theta) = \tfrac{I_0}{2}\cos^2\theta\sin^2\theta$.« -/
theorem primer3_vmesni (θ : ℝ) : In 1 600 [0] = 600 / 2 ∧ In 1 600 [0] = 300 ∧ In 1 600 [0, θ, 90] = 600 / 2 * cos (st θ) ^ 2 * cos (st (90 - θ)) ^ 2 ∧ In 1 600 [0, θ, 90] = 600 / 2 * cos (st θ) ^ 2 * sin (st θ) ^ 2 := by
  have h := en_v 600 θ (by norm_num); refine ⟨?_, ?_, by rw [c_k]; exact h, h⟩ <;> rw [(nepol_polovica 600 0 (by norm_num)).2.1]
  norm_num
/-- pomozno -/ theorem s90' : sin (st (2 * 45)) = 1 := by rw [show (2 : ℝ) * 45 = 90 by norm_num, s90]
/-- pomozno -/ theorem sq_eq_one_iff_x {a : ℝ} : a ^ 2 = 1 ↔ a = 1 ∨ a = -1 := ⟨fun h => (mul_eq_zero.1 (show (a - 1) * (a + 1) = 0 by linear_combination h)).imp (fun h => by linarith) fun h => by linarith, fun h => by rcases h with rfl | rfl <;> norm_num⟩
/-- Primer 3, korak 2: največja vrednost pri sin 2θ = ±1, dosežena pri 45° in 135°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-najvec
besedilo: »S $\sin\theta\cos\theta = \tfrac12\sin 2\theta$ dobimo $I(\theta) = \tfrac{I_0}{8}\sin^2 2\theta$. Ta izraz je največji pri $\sin 2\theta = \pm 1$, torej pri $\theta = 45^\circ$ (ali $135^\circ$): $I_{max} = 600/8\,\mathrm{W/m^2} = 75\,\mathrm{W/m^2}$.« -/
theorem primer3_najvec : (∀ θ, sin (st θ) * cos (st θ) = 1 / 2 * sin (st (2 * θ))) ∧ (∀ θ, In 1 600 [0, θ, 90] = 600 / 8 * sin (st (2 * θ)) ^ 2) ∧ IsGreatest (Set.range fun θ => In 1 600 [0, θ, 90]) 75 ∧
    (∀ θ, In 1 600 [0, θ, 90] = 75 ↔ sin (st (2 * θ)) = 1 ∨ sin (st (2 * θ)) = -1) ∧ In 1 600 [0, 45, 90] = 75 ∧ In 1 600 [0, 135, 90] = 75 ∧ (600 / 8 : ℝ) = 75 := by
  have f : ∀ θ, In 1 600 [0, θ, 90] = 600 / 8 * sin (st (2 * θ)) ^ 2 := fun θ => (primer3_formuli 600 θ 1 (by norm_num) one_ne_zero).2.1
  have g : In 1 600 [0, 45, 90] = 75 := by rw [f, s90']; norm_num
  have e : ∀ θ, In 1 600 [0, θ, 90] = 75 ↔ sin (st (2 * θ)) = 1 ∨ sin (st (2 * θ)) = -1 := fun θ => by
    rw [f, ← sq_eq_one_iff_x]; constructor <;> intro h <;> linarith
  refine ⟨fun θ => by rw [s2]; ring, f, ⟨⟨45, g⟩, ?_⟩, e, g, (e 135).2 (Or.inr ?_), by norm_num⟩
  · rintro _ ⟨θ, rfl⟩; simp only [f]; have := sin_sq_le_one (st (2 * θ)); linarith
  · rw [show st (2 * 135) = st (2 * 45) + π by unfold st; ring, sin_add_pi, s90']
/-- Primer 3, korak 3: 75·0,75 = 56,25, kar lekcija zaokroži na 56,3.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-trideset
besedilo: »Pri $\theta = 30^\circ$: $\sin^2 60^\circ = 0{,}75$, zato $I = 75 \cdot 0{,}75\,\mathrm{W/m^2} \approx 56{,}3\,\mathrm{W/m^2}$, kar je opazno manj od optimuma.« -/
theorem primer3_trideset : sin (st 60) ^ 2 = 0.75 ∧ In 1 600 [0, 30, 90] = 75 * 0.75 ∧ |In 1 600 [0, 30, 90] - 56.3| ≤ 0.05 ∧ In 1 600 [0, 30, 90] < In 1 600 [0, 45, 90] := by
  have a : sin (st 60) ^ 2 = 0.75 := by rw [sin_kompl, show (90 : ℝ) - 60 = 30 by norm_num, c30]; norm_num
  have b := primer3_najvec; have c := b.2.1 30; rw [show (2 : ℝ) * 30 = 60 by norm_num, a] at c
  rw [b.2.2.2.2.1, c]; exact ⟨a, by norm_num, by rw [abs_le]; norm_num, by norm_num⟩
/-- Pogosta napaka: dodatni polarizator med prekrižanima poveča svetlobo z nič na največ I₀/8.
trditev: UNI-ULFMF-OPTIKA/polarizacija#dodatni-filter-pomaga
besedilo: »Med prekrižanima polarizatorjema dodatni poševni polarizator poveča prepuščeno svetlobo z nič na do $I_0/8$, ker spremeni smer polarizacije.« -/
theorem dodatni (I₀ θ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [0, 90] = 0 ∧ 0 ≤ In 1 I₀ [0, θ, 90] ∧ In 1 I₀ [0, θ, 90] ≤ I₀ / 8 ∧ In 1 I₀ [0, 45, 90] = I₀ / 8 := by
  refine ⟨(trije I₀ hI).2.2.2.2, by rw [en_v I₀ θ hI]; positivity, ?_, (trije I₀ hI).2.2.2.1⟩
  rw [(primer3_formuli I₀ θ 1 hI one_ne_zero).2.1]; have := sin_sq_le_one (st (2 * θ)); nlinarith
example := dodatni 600 30 (by norm_num)
/-- pomozno -/ theorem h_cos {h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ π / 2) : h * cos h ≤ sin h := by
  rcases lt_or_eq_of_le h1 with a | a
  · have := le_tan h0 a; have c := cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], a⟩
    rwa [tan_eq_sin_div_cos, le_div_iff₀ c] at this
  · rw [a, cos_pi_div_two, sin_pi_div_two]; simp
/-- Tangenta na kosinus v m leži nad kosinusom na [0, π/2].
pomozno -/
theorem cos_tang {x m : ℝ} (x0 : 0 ≤ x) (x1 : x ≤ π / 2) (m0 : 0 ≤ m) (m1 : m ≤ π / 2) : cos x ≤ cos m - sin m * (x - m) := by
  obtain ⟨h, rfl⟩ : ∃ h, x = m + h := ⟨x - m, by ring⟩
  have cm := cos_nonneg_of_mem_Icc ⟨by linarith, m1⟩; have sm := sin_nonneg_of_nonneg_of_le_pi m0 (by linarith)
  have c1 := cos_le_one h
  rw [cos_add, add_sub_cancel_left]
  rcases le_total 0 h with a | a
  · have e1 : sin m ≤ cos h := by rw [← cos_pi_div_two_sub]; exact cos_le_cos_of_nonneg_of_le_pi a (by linarith) (by linarith)
    have e2 : sin h ≤ cos m := by rw [← cos_pi_div_two_sub]; exact cos_le_cos_of_nonneg_of_le_pi m0 (by linarith) (by linarith)
    have e3 := h_cos a (by linarith); have e4 := sin_le a
    have k1 := mul_le_mul_of_nonneg_right e1 (sub_nonneg.2 e4); have k2 := mul_le_mul_of_nonneg_right e2 (sub_nonneg.2 c1)
    linarith
  · have e4 := le_sin a; have k1 := mul_nonneg sm (sub_nonneg.2 e4); have k2 := mul_nonneg cm (sub_nonneg.2 c1); linarith
/-- Produkt cos² zasukov, omejen s tangento v m.
pomozno -/
theorem prod_meja (m : ℝ) (m0 : 0 ≤ m) (m1 : m < 90) (l : List ℝ) : (∀ d ∈ l, 0 ≤ d ∧ d ≤ 90) →
    (l.map fun d => cos (st d) ^ 2).prod ≤ cos (st m) ^ (2 * l.length) * exp (-(2 * (tan (st m) * (st l.sum - l.length * st m)))) := by
  have hp := pi_pos
  have c := cos_poz m0 m1
  induction l with
  | nil => intro _; simp [st]
  | cons d l ih =>
    intro h
    have i := ih fun x hx => h x (List.mem_cons_of_mem _ hx); obtain ⟨d0, d9⟩ := h d List.mem_cons_self
    have t := cos_tang (x := st d) (m := st m) (by unfold st; positivity) (by unfold st; nlinarith) (by unfold st; positivity) (by unfold st; nlinarith)
    have k : cos (st d) ≤ cos (st m) * exp (-(tan (st m) * (st d - st m))) := by
      have := add_one_le_exp (-(tan (st m) * (st d - st m)))
      refine t.trans (le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left this c.le))
      rw [tan_eq_sin_div_cos]; field_simp; ring
    have cd : 0 ≤ cos (st d) := by rw [← s_k]; exact sin_nn (by linarith) (by linarith)
    rw [List.map_cons, List.prod_cons, List.sum_cons, List.length_cons]
    refine le_trans (mul_le_mul (pow_le_pow_left₀ cd k 2) i ?_ (by positivity)) (le_of_eq ?_)
    · refine List.prod_nonneg fun x hx => ?_
      obtain ⟨y, -, rfl⟩ := List.mem_map.1 hx; positivity
    · rw [mul_pow, ← exp_nat_mul, st_a]; push_cast
      rw [show 2 * (l.length + 1) = 2 + 2 * l.length by ring, pow_add]
      rw [mul_mul_mul_comm, ← exp_add]; congr 2; ring
/-- Enaki zasuki so najboljši: za N zasukov z vsoto 90° je prepuščeni delež največ cos^{2N}(90°/N).
pomozno -/
theorem enaki_najboljsi (l : List ℝ) (h : ∀ d ∈ l, 0 ≤ d ∧ d ≤ 90) (hs : l.sum = 90) : (l.map fun d => cos (st d) ^ 2).prod ≤ cN l.length := by
  rcases l with _ | ⟨a, _ | ⟨b, l⟩⟩
  · simp at hs
  · simp at hs; subst hs; simp [cN, c90]
  · set L := a :: b :: l with hL
    have n2 : (2 : ℝ) ≤ L.length := by rw [hL]; push_cast [List.length_cons]; have : (0 : ℝ) ≤ l.length := by positivity
                                       linarith
    have := prod_meja (90 / L.length) (by positivity) (by rw [div_lt_iff₀ (by linarith)]; linarith) L h
    rw [hs, show st 90 - L.length * st (90 / L.length) = 0 by unfold st; field_simp; ring, mul_zero, mul_zero, neg_zero, exp_zero, mul_one] at this
    exact this
example := enaki_najboljsi [30, 60] (by simp; norm_num) (by norm_num)
/-- pomozno -/ theorem cn_mono1 (N : ℕ) (hN : N ≠ 0) : cN N ≤ cN (N + 1) := by
  have q : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have q1 : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have := enaki_najboljsi (0 :: List.replicate N (90 / N : ℝ)) (fun d hd => by
    rcases List.mem_cons.1 hd with rfl | hd
    · norm_num
    · rw [List.eq_of_mem_replicate hd]; exact ⟨by positivity, by rw [div_le_iff₀ q]; linarith⟩) (by rw [List.sum_cons, List.sum_replicate, nsmul_eq_mul]; field_simp; ring)
  rw [List.map_cons, List.prod_cons, List.map_replicate, List.prod_replicate, c0, one_pow, one_mul, ← pow_mul, List.length_cons, List.length_replicate] at this
  exact this
/-- pomozno -/ theorem cn_mono {M N : ℕ} (hM : M ≠ 0) (h : M ≤ N) : cN M ≤ cN N := by
  induction N, h using Nat.le_induction with
  | base => exact le_rfl
  | succ n hn ih => exact ih.trans (cn_mono1 n (by omega))
/-- En korak več prepusti strogo več: ničelni in en zasuk 90°/N nadomestita dva po 45°/N, nato velja `enaki_najboljsi`.
pomozno -/
theorem cn_strogo1 (n : ℕ) : cN (n + 1) < cN (n + 1 + 1) := by
  have q : (1 : ℝ) ≤ (n + 1 : ℕ) := by push_cast; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  set a : ℝ := 90 / (n + 1 : ℕ) with ha
  have q0 : (0 : ℝ) < (n + 1 : ℕ) := by linarith
  have a0 : 0 < a := by positivity
  have a9 : a ≤ 90 := by rw [ha, div_le_iff₀ q0]; linarith
  have k := enaki_najboljsi (a / 2 :: a / 2 :: List.replicate n a) (fun d hd => by
    rcases List.mem_cons.1 hd with rfl | hd
    · constructor <;> linarith
    rcases List.mem_cons.1 hd with rfl | hd
    · constructor <;> linarith
    · rw [List.eq_of_mem_replicate hd]; exact ⟨a0.le, a9⟩) (by
      rw [List.sum_cons, List.sum_cons, List.sum_replicate, nsmul_eq_mul]
      have : a * (n + 1 : ℕ) = 90 := by rw [ha]; field_simp
      push_cast at this; linarith)
  rw [List.map_cons, List.map_cons, List.prod_cons, List.prod_cons, List.map_replicate, List.prod_replicate, List.length_cons, List.length_cons, List.length_replicate, ← pow_mul] at k
  refine lt_of_lt_of_le ?_ k
  have e : cos (st a) = 2 * cos (st (a / 2)) ^ 2 - 1 := by rw [← cos_two_mul]; congr 1; unfold st; ring
  have s1 : cos (st a) < 1 := by
    have := sin_raste (x := 90 - a) (y := 90) (by linarith) (by linarith) le_rfl; rwa [s_k, s90] at this
  have c' : 0 ≤ cos (st a) := by rw [← s_k]; exact sin_nn (by linarith) (by linarith)
  have g : cos (st a) ^ 2 < cos (st (a / 2)) ^ 2 * cos (st (a / 2)) ^ 2 := by nlinarith
  have p : 0 < cos (st a) ^ (2 * n) := by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      exact pow_pos (cos_poz a0.le (by rw [ha, div_lt_iff₀ q0]; push_cast; linarith)) _
  rw [cN, ← ha, show 2 * (n + 1) = 2 + 2 * n by ring, pow_add, ← mul_assoc]
  exact mul_lt_mul_of_pos_right g p
/-- pomozno -/ theorem cn_strogo {M N : ℕ} (hM : M ≠ 0) (h : M < N) : cN M < cN N := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hM
  exact (cn_strogo1 m).trans_le (cn_mono (by omega) h)
/-- Primer 3, korak 4; enaki koraki so najboljši med vsemi izbirami N zasukov med 0° in 90° z vsoto 90°.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-koraki
besedilo: »Pri $N$ enakih korakih je vsak zasuk $90^\circ/N$; vsak od $N$ polarizatorjev za prvim prepusti delež $\cos^2(90^\circ/N)$, zato $I_N = \tfrac{I_0}{2}\cos^{2N}(90^\circ/N)$. Enaki koraki so optimalni, kar posplošuje rezultat iz (a).« -/
theorem primer3_koraki (N : ℕ) (I₀ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ (Vn N) = I₀ / 2 * (cos (st (90 / N)) ^ 2) ^ N ∧ In 1 I₀ (Vn N) = I₀ / 2 * cos (st (90 / N)) ^ (2 * N) ∧
    ∀ l : List ℝ, l.length = N → (∀ d ∈ l, 0 ≤ d ∧ d ≤ 90) → l.sum = 90 → In 1 I₀ (0 :: osi 0 l) ≤ In 1 I₀ (Vn N) := by
  refine ⟨by rw [vn_1 N I₀ hI, cN, pow_mul], vn_1 N I₀ hI, fun l hl h hs => ?_⟩
  rw [vn_1 N I₀ hI, in1 hI, fk_osi, ← hl]; exact mul_le_mul_of_nonneg_left (enaki_najboljsi l h hs) (by positivity)
example := (primer3_koraki 2 600 (by norm_num)).2.2 [30, 60] rfl (by simp; norm_num) (by norm_num)
/-- pomozno -/ theorem cn_m (N : ℕ) (lo hi L H : ℝ) (h : lo < cos (st (90 / N)) ∧ cos (st (90 / N)) < hi) (l0 : 0 ≤ lo) (a : L < lo ^ (2 * N)) (b : hi ^ (2 * N) < H) : L < cN N ∧ cN N < H :=
  ⟨a.trans_le (pow_le_pow_left₀ l0 h.1.le _), (pow_le_pow_left₀ (l0.trans h.1.le) h.2.le _).trans_lt b⟩
/-- pomozno -/ theorem cn4 : 0.530789 < cN 4 ∧ cN 4 < 0.530791 := by
  have h := cos_meja (90 / 4) 0.9238795 0.9238796 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 4 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn5 : 0.605428 < cN 5 ∧ cN 5 < 0.605430 := by
  have h := cos_meja (90 / 5) 0.9510564 0.9510566 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 5 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn6 : 0.659666 < cN 6 ∧ cN 6 < 0.659669 := by
  have h := cos_meja (90 / 6) 0.9659257 0.9659259 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 6 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn7 : 0.700832 < cN 7 ∧ cN 7 < 0.700835 := by
  have h := cos_meja (90 / 7) 0.9749278 0.9749280 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 7 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn8 : 0.733132 < cN 8 ∧ cN 8 < 0.733136 := by
  have h := cos_meja (90 / 8) 0.9807852 0.9807854 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 8 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn9 : 0.759146 < cN 9 ∧ cN 9 < 0.759149 := by
  have h := cos_meja (90 / 9) 0.9848077 0.9848078 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 9 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn10 : 0.780545 < cN 10 ∧ cN 10 < 0.780548 := by
  have h := cos_meja (90 / 10) 0.9876883 0.9876884 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 10 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn11 : 0.798454 < cN 11 ∧ cN 11 < 0.798458 := by
  have h := cos_meja (90 / 11) 0.9898214 0.9898215 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 11 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn12 : 0.813663 < cN 12 ∧ cN 12 < 0.813666 := by
  have h := cos_meja (90 / 12) 0.9914448 0.9914449 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact cn_m 12 _ _ _ _ h (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/ theorem cn3 : cN 3 = 27 / 64 := by
  rw [cN, pow_mul, show (90 : ℝ) / (3 : ℕ) = 30 by norm_num, c30]; norm_num
/-- Primer 3, korak 5: pogoj in N = 11.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-enajst
besedilo: »Pogoj $I_N \ge 0{,}40\,I_0$ je $\cos^{2N}(90^\circ/N) \ge 0{,}80$. Za $N = 11$: $\cos^2(8{,}18^\circ) \approx 0{,}97975$ in $0{,}97975^{11} \approx 0{,}7985$, torej $I_{11} \approx 239{,}5\,\mathrm{W/m^2}$, malo premalo.« -/
theorem primer3_enajst : (∀ N, 0.40 * 600 ≤ In 1 600 (Vn N) ↔ 0.80 ≤ cN N) ∧ |(90 / 11 : ℝ) - 8.18| < 0.005 ∧ |cos (st (90 / 11)) ^ 2 - 0.97975| < 0.00001 ∧ |(0.97975 : ℝ) ^ 11 - 0.7985| < 0.00005 ∧
    |In 1 600 (Vn 11) - 239.5| < 0.05 ∧ In 1 600 (Vn 11) < 240 := by
  have h := cn11; have e := vn_1 11 600 (by norm_num)
  refine ⟨fun N => by rw [vn_1 N 600 (by norm_num)]; constructor <;> intro h <;> linarith, by norm_num [abs_lt], ?_, by norm_num [abs_lt], ?_, by rw [e]; linarith [h.2]⟩
  · have q := cos_meja (90 / 11) 0.989821 0.989823 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    exact bl (0.989821 ^ 2) (0.989823 ^ 2) ⟨by have := q.1; gcongr, by have := q.2; have := q.1; gcongr⟩ (by norm_num) (by norm_num)
  · rw [e]; exact bl 239.5 239.55 (by constructor <;> linarith [h.1, h.2]) (by norm_num) (by norm_num)
/-- Primer 3, korak 6.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-dvanajst
besedilo: »Za $N = 12$: $\cos^2 7{,}5^\circ \approx 0{,}98296$ in $0{,}98296^{12} \approx 0{,}8137$, torej $I_{12} \approx 244{,}1\,\mathrm{W/m^2}$. ✓« -/
theorem primer3_dvanajst : (90 / 12 : ℝ) = 7.5 ∧ |cos (st 7.5) ^ 2 - 0.98296| < 0.000005 ∧ |(cos (st 7.5) ^ 2) ^ 12 - 0.8137| < 0.00005 ∧ |(0.98296 : ℝ) ^ 12 - 0.8137| < 0.0001 ∧ |In 1 600 (Vn 12) - 244.1| < 0.05 ∧ 240 ≤ In 1 600 (Vn 12) := by
  have h := cn12; have e := vn_1 12 600 (by norm_num)
  refine ⟨by norm_num, ?_, ?_, by norm_num [abs_lt], ?_, by rw [e]; linarith [h.1]⟩
  · have q := cos_meja 7.5 0.9914445 0.9914455 _ rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    exact bl (0.9914445 ^ 2) (0.9914455 ^ 2) ⟨by have := q.1; gcongr, by have := q.2; have := q.1; gcongr⟩ (by norm_num) (by norm_num)
  · rw [cN, pow_mul, show (90 : ℝ) / (12 : ℕ) = 7.5 by norm_num] at h; exact bl _ _ h (by norm_num) (by norm_num)
  · rw [e]; exact bl 244.09 244.12 (by constructor <;> linarith [h.1, h.2]) (by norm_num) (by norm_num)
/-- pomozno -/ theorem cn_sp (N : ℕ) (hN : N ≠ 0) : 1 - π ^ 2 / (4 * N) ≤ cN N := by
  have q : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hp := pi_pos
  set x := st (90 / N) with hx
  have ex : x = π / (2 * N) := by rw [hx]; unfold st; field_simp; ring
  have e : 1 - π ^ 2 / (4 * N) = 1 + N * (-x ^ 2) := by rw [ex]; field_simp; ring
  have x0 : 0 ≤ x := by rw [ex]; positivity
  have c : 1 - x ^ 2 ≤ cos x ^ 2 := by have := sin_sq_add_cos_sq x; have a := sin_le x0; have b : sin x ^ 2 ≤ x ^ 2 := by rw [sq_le_sq, abs_of_nonneg x0]; exact abs_sin_le_abs.trans (abs_of_nonneg x0).le
                                       linarith
  rw [e, cN, pow_mul]
  rcases le_total 0 (1 - x ^ 2) with a | a
  · exact (one_add_mul_le_pow (by linarith) N).trans (pow_le_pow_left₀ (by linarith) (by linarith) N)
  · have : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
    have : N * (-x ^ 2) ≤ -1 := by nlinarith
    linarith [show 0 ≤ (cos x ^ 2) ^ N by positivity]
/-- pomozno -/ theorem cn_zg (N : ℕ) (hN : N ≠ 0) : cN N ≤ 1 / (1 + π ^ 2 / (4 * N)) := by
  have q : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hN
  have hp := pi_pos
  set x := st (90 / N) with hx
  have ex : x = π / (2 * N) := by rw [hx]; unfold st; field_simp; ring
  have e : 1 + π ^ 2 / (4 * N) = 1 + N * (x ^ 2) := by rw [ex]; field_simp; ring
  have x0 : 0 ≤ x := by rw [ex]; positivity
  have x1 : x ≤ π / 2 := by rw [ex, div_le_div_iff₀ (by positivity) two_pos]; nlinarith
  have c := cos_le_one_div_sqrt_sq_add_one (x := x) (by linarith) (by linarith)
  have cp := cos_nonneg_of_mem_Icc (x := x) ⟨by linarith, x1⟩
  have c2 : cos x ^ 2 ≤ 1 / (1 + x ^ 2) := by
    refine (pow_le_pow_left₀ cp c 2).trans (le_of_eq ?_); rw [div_pow, one_pow, sq_sqrt (by positivity), add_comm]
  rw [e, cN, pow_mul]
  refine (pow_le_pow_left₀ (by positivity) c2 N).trans ?_
  rw [div_pow, one_pow]; exact one_div_le_one_div_of_le (by positivity) (one_add_mul_le_pow (by linarith [sq_nonneg x]) N)
/-- pomozno -/ theorem cn_1 (N : ℕ) : 0 ≤ cN N ∧ cN N ≤ 1 := by unfold cN; rw [pow_mul]; exact ⟨by positivity, pow_le_one₀ (by positivity) (cos_sq_le_one _)⟩
/-- pomozno -/ theorem cn_lim : Tendsto cN atTop (𝓝 1) := by
  have a : Tendsto (fun N : ℕ => 1 - π ^ 2 / (4 * N)) atTop (𝓝 1) := by
    have := (tendsto_const_div_atTop_nhds_zero_nat (π ^ 2 / 4)).const_sub 1
    rw [sub_zero] at this; refine this.congr fun N => ?_
    rw [div_div]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' a tendsto_const_nhds ?_ (Eventually.of_forall fun N => (cn_1 N).2)
  filter_upwards [eventually_ne_atTop 0] with N hN using cn_sp N hN
/-- pomozno -/ theorem in_lim (I₀ : ℝ) (hI : 0 ≤ I₀) : Tendsto (fun N => In 1 I₀ (Vn N)) atTop (𝓝 (I₀ / 2)) := by
  have := cn_lim.const_mul (I₀ / 2); rw [mul_one] at this; exact this.congr fun N => (vn_1 N I₀ hI).symm
/-- Primer 3, korak 7: razlika do 1 je največ π²/(4N), razlika do 1 − π²/(4N) pa največ (π²/(4N))².
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-limita
besedilo: »Za velike $N$ je $\cos^2 x \approx 1 - x^2$ (kot $x$ v radianih), zato $\cos^{2N}\tfrac{\pi}{2N} \approx \left(1 - \tfrac{\pi^2}{4N^2}\right)^N \approx 1 - \tfrac{\pi^2}{4N}$, kar gre proti $1$. Prepuščeni delež gre proti $\tfrac{I_0}{2}$: veriga idealnih polarizatorjev polarizacijo zavrti skoraj brez izgub.« -/
theorem primer3_limita (I₀ : ℝ) (hI : 0 ≤ I₀) : (∀ x : ℝ, |cos x ^ 2 - (1 - x ^ 2)| ≤ x ^ 4 / 3) ∧ (∀ N : ℕ, N ≠ 0 → |cN N - (1 - π ^ 2 / (4 * N))| ≤ (π ^ 2 / (4 * N)) ^ 2) ∧
    Tendsto cN atTop (𝓝 1) ∧ Tendsto (fun N => In 1 I₀ (Vn N)) atTop (𝓝 (I₀ / 2)) := by
  refine ⟨fun x => ?_, fun N hN => ?_, cn_lim, in_lim I₀ hI⟩
  · have k : ∀ y : ℝ, 0 ≤ y → |cos y ^ 2 - (1 - y ^ 2)| ≤ y ^ 4 / 3 := fun y hy => by
      have a := sin_le hy
      have s := sin_sq_add_cos_sq y
      have b : sin y ^ 2 ≤ y ^ 2 := by rw [sq_le_sq, abs_of_nonneg hy]; exact abs_sin_le_abs.trans (abs_of_nonneg hy).le
      have c := cos_le_one_sub_mul_cos_sq (x := y)
      have d : y ^ 2 - y ^ 4 / 3 ≤ sin y ^ 2 := by
        rcases le_total (y ^ 2) 3 with u | u
        · have g : y - y ^ 3 / 6 ≤ sin y := sin_ge_sub_cube hy
          have g0 : 0 ≤ y - y ^ 3 / 6 := by nlinarith
          have := pow_le_pow_left₀ g0 g 2
          nlinarith [sq_nonneg (y ^ 3)]
        · have : y ^ 2 - y ^ 4 / 3 ≤ 0 := by nlinarith [sq_nonneg y]
          linarith [sq_nonneg (sin y)]
      rw [abs_le]; constructor <;> linarith
    have := k |x| (abs_nonneg x); rwa [cos_abs, sq_abs, show |x| ^ 4 = x ^ 4 by rw [show 4 = 2 * 2 by rfl, pow_mul, sq_abs, ← pow_mul]] at this
  · have a := cn_sp N hN; have b := cn_zg N hN
    have p : 0 ≤ π ^ 2 / (4 * N) := by positivity
    generalize π ^ 2 / (4 * N) = u at *
    rw [abs_of_nonneg (by linarith)]
    have : 1 / (1 + u) ≤ 1 - u + u ^ 2 := by rw [div_le_iff₀ (by linarith)]; nlinarith [pow_nonneg p 3]
    linarith
example := primer3_limita 600 (by norm_num)
/-- Primer 3, odgovor: 40 % dosežejo natanko verige z N ≥ 12.
trditev: UNI-ULFMF-OPTIKA/polarizacija#primer-tri-odgovor
besedilo: »Odgovor: en vmesni polarizator je najboljši pri $45^\circ$ in prepusti $75\,\mathrm{W/m^2}$ (pri $30^\circ$ le $56{,}3\,\mathrm{W/m^2}$); za vsaj $40\,\%$ potrebuješ $N = 12$ korakov, torej $11$ vmesnih polarizatorjev; pri $N \to \infty$ gre prepuščeno proti $300\,\mathrm{W/m^2}$.« -/
theorem primer3_odgovor : IsGreatest (Set.range fun θ => In 1 600 [0, θ, 90]) 75 ∧ In 1 600 [0, 45, 90] = 75 ∧ |In 1 600 [0, 30, 90] - 56.3| ≤ 0.05 ∧ IsLeast {N : ℕ | N ≠ 0 ∧ 0.40 * 600 ≤ In 1 600 (Vn N)} 12 ∧
    (Vn 12).length = 11 + 2 ∧ Tendsto (fun N => In 1 600 (Vn N)) atTop (𝓝 300) := by
  have b := primer3_najvec; refine ⟨b.2.2.1, b.2.2.2.2.1, primer3_trideset.2.2.1, ⟨⟨by norm_num, by linarith [primer3_dvanajst.2.2.2.2.2]⟩, fun N ⟨h0, h⟩ => ?_⟩, (vn_l 12 (by norm_num)).2, ?_⟩
  · by_contra k
    have := cn_mono h0 (show N ≤ 11 by omega); have := (primer3_enajst.1 N).1 h; linarith [cn11.2]
  · have := in_lim 600 (by norm_num); norm_num at this; exact this
/-- Povzetek: vmesni pod 45°, veriga in limita.
trditev: UNI-ULFMF-OPTIKA/polarizacija#povzetek-veriga
besedilo: »Med prekrižanima polarizatorjema vmesni pod $45^\circ$ prepusti $I_0/8$; $N$ enakih korakov da $\tfrac{I_0}{2}\cos^{2N}(90^\circ/N) \to I_0/2$.« -/
theorem povzetek_veriga (I₀ : ℝ) (hI : 0 ≤ I₀) : In 1 I₀ [0, 45, 90] = I₀ / 8 ∧ (∀ N, In 1 I₀ (Vn N) = I₀ / 2 * cN N) ∧ Tendsto (fun N => In 1 I₀ (Vn N)) atTop (𝓝 (I₀ / 2)) :=
  ⟨(trije I₀ hI).2.2.2.1, fun N => vn_1 N I₀ hI, in_lim I₀ hI⟩
example := povzetek_veriga 600 (by norm_num)
/-- pomozno – vrednosti obeh ureditev, ki ju uporabljajo izreki s citati razlag -/
theorem kviz_ab : In 1 1 [0, 45, 90] = 0.125 ∧ In 1 1 [0, 30, 60, 90] = 1 / 2 * 0.75 ^ 3 := by
  refine ⟨by rw [(trije 1 zero_le_one).2.2.2.1]; norm_num, ?_⟩
  rw [in1 zero_le_one]; simp only [fk, sub_zero]; rw [show (60 : ℝ) - 30 = 30 by norm_num, show (90 : ℝ) - 60 = 30 by norm_num, c30]; norm_num
/-- Kviz: trije koraki po 30° proti dvema po 45° (I₀ = 1).
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-trije-koraki
besedilo: »Trije koraki po $30^\circ$: $\tfrac12(\cos^2 30^\circ)^3 = \tfrac12 \cdot 0{,}75^3 \approx 0{,}211$; dva koraka po $45^\circ$: $\tfrac12 \cdot 0{,}5^2 = 0{,}125$.« -/
theorem kviz_koraki : In 1 1 [0, 30, 60, 90] = 1 / 2 * (cos (st 30) ^ 2) ^ 3 ∧ In 1 1 [0, 30, 60, 90] = 1 / 2 * 0.75 ^ 3 ∧ |In 1 1 [0, 30, 60, 90] - 0.211| < 0.0005 ∧ In 1 1 [0, 45, 90] = 1 / 2 * 0.5 ^ 2 ∧ In 1 1 [0, 45, 90] = 0.125 := by
  rw [kviz_ab.1, kviz_ab.2, c30]; norm_num [abs_lt]
/-- Kviz: dodan filter brez zasuka ne vzame nič; veriga s štirimi filtri prepusti več kot s tremi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-stevilo-filtrov
besedilo: »Pri idealnih polarizatorjih število filtrov ne prinaša izgub; šteje le velikost zasukov.« -/
theorem kviz_stevilo (I₀ a : ℝ) (l : List ℝ) (hI : 0 ≤ I₀) : In 1 I₀ (a :: a :: l) = In 1 I₀ (a :: l) ∧ (∀ d, In 1 I₀ (a :: osi a d) = I₀ / 2 * (d.map fun d => cos (st d) ^ 2).prod) ∧
    In 1 1 [0, 45, 90] < In 1 1 [0, 30, 60, 90] := by
  refine ⟨by rw [in1 hI, in1 hI, fk, sub_self, c0]; ring, fun d => by rw [in1 hI, fk_osi], by rw [kviz_ab.1, kviz_ab.2]; norm_num⟩
example := kviz_stevilo 1 0 [90] zero_le_one
/-- Kviz: pri enakem skupnem zasuku 90° več enakih korakov prepusti strogo več; cos² majhnega kota se od 1 razlikuje največ za kvadrat kota.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-manjsi-koraki
besedilo: »Prepuščeni delež ni odvisen le od skupnega zasuka: več manjših korakov izgubi manj, ker je $\cos^2$ blizu $1$ pri majhnih kotih.« -/
theorem kviz_manjsi (M N : ℕ) (hM : M ≠ 0) (h : M < N) (I₀ : ℝ) (hI : 0 < I₀) : In 1 I₀ (Vn M) < In 1 I₀ (Vn N) ∧ In 1 1 [0, 45, 90] ≠ In 1 1 [0, 30, 60, 90] ∧ ∀ x : ℝ, 1 - x ^ 2 ≤ cos x ^ 2 := by
  refine ⟨by rw [vn_1 M I₀ hI.le, vn_1 N I₀ hI.le]; exact mul_lt_mul_of_pos_left (cn_strogo hM h) (by positivity), by rw [kviz_ab.1, kviz_ab.2]; norm_num, fun x => ?_⟩
  have := sin_sq_add_cos_sq x; have : sin x ^ 2 ≤ x ^ 2 := sq_le_sq.2 abs_sin_le_abs; linarith
example := kviz_manjsi 2 3 (by norm_num) (by norm_num) 1 one_pos

/-! ## Naloga 1: neidealni polarizatorji -/

/-- Prepuščeni delež verige z η = 0,9. -/
noncomputable def fR (N : ℕ) : ℝ := In 0.9 1 (Vn N)
/-- pomozno -/ theorem fr_f (N : ℕ) : fR N = 1 / 2 * 0.9 ^ (N + 1) * cN N := vn_f N 0.9 1 (by norm_num) zero_le_one
/-- Naloga 1, korak 1: prvi polarizator in vsak naslednji, zasukan za 90°/N.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-faktorji
besedilo: »Prvi polarizator prepusti $0{,}90 \cdot I_0/2$, vsak od preostalih $N$ pa delež $0{,}90\cos^2(90^\circ/N)$.« -/
theorem naloga1_faktorji (I₀ d : ℝ) (l : List ℝ) (hI : 0 ≤ I₀) : In 0.9 I₀ [0] = 0.90 * (I₀ / 2) ∧ In 0.9 I₀ (0 :: osi 0 (d :: l)) = 0.90 * cos (st d) ^ 2 * In 0.9 I₀ (0 :: osi 0 l) := by
  rw [veriga_nepol _ _ _ _ (by norm_num) hI, veriga_nepol _ _ _ _ (by norm_num) hI, veriga_nepol _ _ _ _ (by norm_num) hI, fk_osi, fk_osi, osi_len, osi_len]
  simp only [List.length_nil, List.length_cons, fk, List.map_cons, List.prod_cons]; constructor <;> ring
example := naloga1_faktorji 1 18 [18] zero_le_one
/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-delez
besedilo: »Zato $\dfrac{I}{I_0} = \dfrac12 \cdot 0{,}90^{N+1}\cos^{2N}\dfrac{90^\circ}{N}$.« -/
theorem naloga1_delez (I₀ : ℝ) (N : ℕ) (hI : 0 < I₀) : In 0.9 I₀ (Vn N) / I₀ = 1 / 2 * 0.90 ^ (N + 1) * cos (st (90 / N)) ^ (2 * N) := by rw [vn_f N 0.9 I₀ (by norm_num) hI.le, cN]; field_simp; ring
example := naloga1_delez 600 5 (by norm_num)
/-- pomozno -/ theorem fr1 : fR 1 = 0 := by rw [fr_f]; simp [cN, c90]
/-- pomozno -/ theorem fr_vr : fR 3 = 1 / 2 * 0.9 ^ 4 * (27 / 64) ∧ (0.15671 < fR 4 ∧ fR 4 < 0.15674) ∧ (0.16086 < fR 5 ∧ fR 5 < 0.16089) ∧ (0.15774 < fR 6 ∧ fR 6 < 0.15777) ∧ (0.12246 < fR 10 ∧ fR 10 < 0.12248) := by
  have h4 := cn4; have h5 := cn5; have h6 := cn6; have h10 := cn10
  refine ⟨by rw [fr_f, cn3], ?_, ?_, ?_, ?_⟩ <;> rw [fr_f] <;> norm_num <;> constructor <;> linarith [h4.1, h4.2, h5.1, h5.2, h6.1, h6.2, h10.1, h10.2]
/-- Za N ≥ 6 prepuščeni delež pada: do N = 9 z vrednostmi, od N = 9 iz ocen 1 − A/N ≤ cos^{2N} ≤ 1/(1 + A/N), A = π²/4.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-padanje
besedilo: »Za $N \ge 6$ vrednosti padajo naprej (pri $N = 10$ le še $0{,}122$), ker izgube rastejo hitreje, kot se zmanjšujejo zasuki.« -/
theorem naloga1_pada : (∀ N, 6 ≤ N → fR (N + 1) < fR N) ∧ |fR 10 - 0.122| < 0.0005 := by
  refine ⟨fun N hN => ?_, bl _ _ fr_vr.2.2.2.2 (by norm_num) (by norm_num)⟩
  have k : 0.9 * cN (N + 1) < cN N → fR (N + 1) < fR N := fun h => by
    rw [fr_f, fr_f, pow_succ (0.9 : ℝ) (N + 1)]; have : (0 : ℝ) < 0.9 ^ (N + 1) := by positivity
    nlinarith
  apply k
  rcases lt_or_ge N 9 with h | h
  · have := cn6; have := cn7; have := cn8; have := cn9
    interval_cases N <;> norm_num <;> linarith
  · have q : (9 : ℝ) ≤ N := by exact_mod_cast h
    have hp := pi_lt_d4; have hp0 := pi_pos
    have a := cn_sp N (by omega); have b := cn_zg (N + 1) (by omega); push_cast at b
    obtain ⟨A, hA⟩ : ∃ A, A = π ^ 2 / 4 := ⟨_, rfl⟩
    have A0 : 0 < A := by rw [hA]; positivity
    have A1 : A < 2.468 := by rw [hA]; nlinarith
    rw [show π ^ 2 / (4 * N) = A / N by rw [hA, div_div]] at a; rw [show π ^ 2 / (4 * (N + 1 : ℝ)) = A / (N + 1) by rw [hA, div_div]] at b
    refine lt_of_le_of_lt (mul_le_mul_of_nonneg_left b (by norm_num)) (lt_of_lt_of_le ?_ a)
    generalize (N : ℝ) = n at *
    have e : 1 + A / (n + 1) = (n + 1 + A) / (n + 1) := by field_simp
    have e' : 1 - A / n = (n - A) / n := by field_simp
    rw [e, e', one_div_div, ← mul_div_assoc, div_lt_div_iff₀ (by positivity) (by linarith)]; nlinarith
example := naloga1_pada.1 6 le_rfl
/-- pomozno -/ theorem fr_max (N : ℕ) (hN : N ≠ 0) (h5 : N ≠ 5) : fR N < fR 5 := by
  have h := fr_vr; have p := naloga1_pada.1
  rcases le_or_gt 6 N with a | a
  · refine lt_of_le_of_lt ?_ (h.2.2.2.1.2.trans (by linarith [h.2.2.1.1] : (0.15777 : ℝ) < fR 5))
    induction N, a using Nat.le_induction with
    | base => exact le_rfl
    | succ n hn ih => exact (p n hn).le.trans (ih (by omega) (by omega))
  · have e2 : fR 2 ≤ 0.13 := by rw [fr_f, cN, pow_mul, show (90 : ℝ) / (2 : ℕ) = 45 by norm_num, c45]; norm_num
    have : N = 1 ∨ N = 2 ∨ N = 3 ∨ N = 4 := by omega
    rcases this with rfl | rfl | rfl | rfl
    · rw [fr1]; linarith [h.2.2.1.1]
    · linarith [h.2.2.1.1]
    · rw [h.1]; have := h.2.2.1.1; norm_num; linarith
    · linarith [h.2.1.2, h.2.2.1.1]
/-- Naloga 1, korak 3: prvi faktor pada, drugi narašča proti 1, na obeh koncih je delež 0 (v limiti), največja vrednost je zato dosežena vmes.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-optimum
besedilo: »Faktor $0{,}90^{N+1}$ z $N$ pada (izgube), faktor $\cos^{2N}(90^\circ/N)$ pa narašča proti $1$ (manjši zasuki). Pri $N = 1$ je produkt nič ($\cos 90^\circ = 0$), pri velikih $N$ pa gre zaradi izgub spet proti nič, zato ima vmes največjo vrednost.« -/
theorem naloga1_optimum : (∀ N : ℕ, (0.90 : ℝ) ^ (N + 1 + 1) < 0.90 ^ (N + 1)) ∧ (∀ N : ℕ, N ≠ 0 → cN N ≤ cN (N + 1)) ∧ Tendsto cN atTop (𝓝 1) ∧ fR 1 = 0 ∧ Tendsto fR atTop (𝓝 0) ∧ ∃ N, 1 < N ∧ 0 < fR N ∧ ∀ M : ℕ, M ≠ 0 → fR M ≤ fR N := by
  refine ⟨fun N => pow_lt_pow_right_of_lt_one₀ (by norm_num) (by norm_num) (Nat.lt_succ_self _), cn_mono1, cn_lim, fr1, ?_, 5, by norm_num, by linarith [fr_vr.2.2.1.1], fun M hM => ?_⟩
  · have a : Tendsto (fun N : ℕ => (0.9 : ℝ) ^ (N + 1)) atTop (𝓝 0) := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).comp (tendsto_add_atTop_nat 1)
    have := (a.const_mul (1 / 2)).mul cn_lim; rw [mul_zero, zero_mul] at this; exact this.congr fun N => (fr_f N).symm
  · rcases eq_or_ne M 5 with rfl | h
    · exact le_rfl
    · exact (fr_max M hM h).le
example := naloga1_optimum.2.1 5 (by norm_num)
/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-vrednosti
besedilo: »Vrednosti: $N = 3$: $0{,}5 \cdot 0{,}6561 \cdot 0{,}4219 \approx 0{,}138$; $N = 4$: $0{,}5 \cdot 0{,}5905 \cdot 0{,}5308 \approx 0{,}157$; $N = 5$: $0{,}5 \cdot 0{,}5314 \cdot 0{,}6054 \approx 0{,}161$; $N = 6$: $0{,}5 \cdot 0{,}4783 \cdot 0{,}6597 \approx 0{,}158$.« -/
theorem naloga1_vrednosti : |fR 3 - 0.138| < 0.0005 ∧ |fR 4 - 0.157| < 0.0005 ∧ |fR 5 - 0.161| < 0.0005 ∧ |fR 6 - 0.158| < 0.0005 ∧ |cN 3 - 0.4219| < 0.00005 ∧ |cN 4 - 0.5308| < 0.00005 ∧ |cN 5 - 0.6054| < 0.00005 ∧
    |cN 6 - 0.6597| < 0.00005 ∧ (0.9 : ℝ) ^ 4 = 0.6561 ∧ |(0.9 : ℝ) ^ 5 - 0.5905| < 0.00005 ∧ |(0.9 : ℝ) ^ 6 - 0.5314| < 0.00005 ∧ |(0.9 : ℝ) ^ 7 - 0.4783| < 0.00005 := by
  have h := fr_vr
  refine ⟨by rw [h.1]; norm_num [abs_lt], bl _ _ h.2.1 (by norm_num) (by norm_num), bl _ _ h.2.2.1 (by norm_num) (by norm_num), bl _ _ h.2.2.2.1 (by norm_num) (by norm_num), by rw [cn3]; norm_num [abs_lt],
    bl _ _ cn4 (by norm_num) (by norm_num), bl _ _ cn5 (by norm_num) (by norm_num), bl _ _ cn6 (by norm_num) (by norm_num), by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩
/-- Naloga 1, odgovor: edina največja vrednost je pri N = 5 (šest polarizatorjev, štirje vmesni).
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-ena-odgovor
besedilo: »Odgovor: $I/I_0 = \tfrac12 \cdot 0{,}9^{N+1}\cos^{2N}(90^\circ/N)$; največ, okoli $16{,}1\,\%$, prepusti veriga z $N = 5$ koraki po $18^\circ$, torej s štirimi vmesnimi polarizatorji. Z idealnimi bi bilo $30{,}3\,\%$.« -/
theorem naloga1_odgovor : (∀ N : ℕ, N ≠ 0 → N ≠ 5 → fR N < fR 5) ∧ |fR 5 - 0.161| < 0.0005 ∧ (90 / 5 : ℝ) = 18 ∧ (Vn 5).length = 4 + 2 ∧ |In 1 1 (Vn 5) - 0.303| < 0.0005 := by
  refine ⟨fr_max, naloga1_vrednosti.2.2.1, by norm_num, (vn_l 5 (by norm_num)).2, ?_⟩
  rw [vn_1 5 1 zero_le_one]; have := cn5; exact bl 0.3026 0.3028 (by constructor <;> linarith) (by norm_num) (by norm_num)
example := naloga1_odgovor.1 4 (by norm_num) (by norm_num)

/-! ## Naloga 3: kup ploščic pod Brewstrovim kotom -/

/-- Jakost za k ploščicami: vsaka ima dve površini, ki prepustita deleža T₁ in T₂ (brez absorpcije in večkratnih odbojev). -/
noncomputable def Kup (T₁ T₂ : ℝ) : ℕ → ℝ → ℝ
  | 0, I => I
  | k + 1, I => Kup T₁ T₂ k (I * T₁ * T₂)
/-- pomozno -/ theorem kup_f (T : ℝ) (k : ℕ) : ∀ I, Kup T T k I = I * T ^ (2 * k) := by induction k with
  | zero => intro I; simp [Kup]
  | succ k ih => intro I; rw [Kup, ih, show 2 * (k + 1) = 2 * k + 2 by ring, pow_add]; ring
/-- Pri Brewstrovem kotu je r_s = −(m² − 1)/(m² + 1), m = n₂/n₁.
pomozno -/
theorem rs_brew (n₁ n₂ y r t : ℝ) (o : Odboj n₁ n₂ (kt (n₂ / n₁)) y) (h : MejaS n₁ n₂ (kt (n₂ / n₁)) y r t) :
    y = 90 - kt (n₂ / n₁) ∧ r = -sin (st (kt (n₂ / n₁) - y)) ∧ r = -(((n₂ / n₁) ^ 2 - 1) / ((n₂ / n₁) ^ 2 + 1)) := by
  have h1 := o.h1; have h2 := o.h2
  have q : 0 < n₂ / n₁ := by positivity
  have ey : y = 90 - kt (n₂ / n₁) := by
    have o' := (brew_obst n₁ n₂ h1 h2).1; have a := o.lom; have b := o'.lom; unfold Lom at a b
    exact kot_eq o.y0 o.y9.le o'.y0 o'.y9.le (mul_left_cancel₀ h2.ne' (a.symm.trans b))
  have f := fresnel_s _ _ _ _ _ _ o h
  have c := (kt_p q.le).2.2; have cp := o.poz.2.1
  generalize n₂ / n₁ = m at *
  subst ey
  rw [show kt m + (90 - kt m) = 90 by ring, s90, div_one] at f
  refine ⟨rfl, f, ?_⟩
  rw [f, st_s, sin_sub, s_k, c_k]; congr 1
  rw [tan_eq_sin_div_cos, div_eq_iff cp.ne'] at c
  have e := sin_sq_add_cos_sq (st (kt m)); rw [c] at e
  rw [c, eq_div_iff (by positivity)]; linear_combination (m ^ 2 - 1) * e
/-- Naloga 3, korak 1.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-kota
besedilo: »$\theta_B = \arctan 1{,}50 \approx 56{,}31^\circ$, $\theta_2 = 90^\circ - \theta_B \approx 33{,}69^\circ$, zato $\theta_B - \theta_2 \approx 22{,}62^\circ$ in $\theta_B + \theta_2 = 90^\circ$.« -/
theorem naloga3_kota (x y : ℝ) (hx : Bk 1 1.50 x) (o : Odboj 1 1.50 x y) : tan (st x) = 1.50 ∧ |x - 56.31| < 0.005 ∧ y = 90 - x ∧ |y - 33.69| < 0.005 ∧ |(x - y) - 22.62| < 0.005 ∧ x + y = 90 := by
  rw [bk1 _ _ (by norm_num) (by norm_num)] at hx; subst hx
  have e := (bk 1 1.50 0 one_pos (by norm_num) (by norm_num)).2 y (by rw [div_one]; exact o)
  rw [div_one] at e; have k : 56.3075 < kt 1.50 ∧ kt 1.50 < 56.3125 := by have := k150o; norm_num at this ⊢; exact this
  refine ⟨(kt_p (by norm_num)).2.2, bl _ _ k (by norm_num) (by norm_num), e, ?_, ?_, by rw [e]; ring⟩ <;> rw [e, abs_lt] <;> constructor <;> linarith [k.1, k.2]
example := naloga3_kota _ _ (bv 1.50 (by norm_num) (by norm_num)) (o1 1.50 (by norm_num))
/-- Naloga 3, korak 2: r_s = −5/13, R_s = 25/169; p-komponenta gre v celoti skozi.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-odbojnost
besedilo: »$r_s = -\sin 22{,}62^\circ/\sin 90^\circ \approx -0{,}3846$, $R_s = r_s^2 \approx 0{,}148$. Prepušča se $T_s = 1 - R_s \approx 0{,}852$ s-komponente, p-komponenta pa v celoti.« -/
theorem naloga3_odbojnost (y rs ts rp tp : ℝ) (o : Odboj 1 1.5 (kt (1.5 / 1)) y) (hs : MejaS 1 1.5 (kt (1.5 / 1)) y rs ts) (hp : MejaP 1 1.5 (kt (1.5 / 1)) y rp tp) :
    rs = -sin (st (kt (1.5 / 1) - y)) / sin (st 90) ∧ |rs - -0.3846| < 0.00005 ∧ rs ^ 2 = 25 / 169 ∧ |rs ^ 2 - 0.148| < 0.0005 ∧ |(1 - rs ^ 2) - 0.852| < 0.0005 ∧ 1 - rp ^ 2 = 1 := by
  obtain ⟨a, b, c⟩ := rs_brew _ _ _ _ _ o hs
  have e : rs = -(5 / 13) := by rw [c]; norm_num
  have r0 := (brewster _ _ _ _ _ _ o hp (by norm_num)).2.2 (by rw [a]; ring)
  refine ⟨by rw [s90, div_one]; exact b, ?_, ?_, ?_, ?_, by rw [r0]; norm_num⟩ <;> rw [e] <;> norm_num [abs_lt]
example := naloga3_odbojnost _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz
/-- Naloga 3, korak 3: pri izstopu je vpadni kot θ₂, Brewstrov kot za steklo–zrak; R_p = 0 in R_s je enak kot pri vstopu.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-druga-povrsina
besedilo: »V steklu žarek zadene drugo površino pod kotom $\theta_2$, ki je Brewstrov kot za mejo steklo–zrak ($\tan\theta_2 = 1/n$), zato tam spet velja $R_p = 0$ in enak $R_s$. Ena ploščica ima dve površini.« -/
theorem naloga3_druga (n y z rs ts rs' ts' rp tp : ℝ) (hn : 1 < n) (o : Odboj 1 n (kt (n / 1)) y) (o' : Odboj n 1 y z) (hs : MejaS 1 n (kt (n / 1)) y rs ts) (hs' : MejaS n 1 y z rs' ts') (hp : MejaP n 1 y z rp tp) :
    y = kt (1 / n) ∧ tan (st y) = 1 / n ∧ rp ^ 2 = 0 ∧ rs' ^ 2 = rs ^ 2 := by
  have p : 0 < n := by linarith
  obtain ⟨a, -, c⟩ := rs_brew _ _ _ _ _ o hs
  have e : y = kt (1 / n) := by rw [a, kobr p, div_one]
  subst e
  obtain ⟨-, -, c'⟩ := rs_brew _ _ _ _ _ o' hs'
  have t := (kt_p (t := 1 / n) (by positivity)).2.2
  refine ⟨rfl, t, by rw [(brewster _ _ _ _ _ _ o' hp hn.ne').1.2 t]; norm_num, ?_⟩
  rw [c, c']; field_simp; ring
/-- pomozno -/ theorem o_iz : Odboj 1 1.5 (kt (1.5 / 1)) (kt (1 / 1.5)) ∧ Odboj 1.5 1 (kt (1 / 1.5)) (90 - kt (1 / 1.5)) ∧ MejaP 1.5 1 (kt (1 / 1.5)) (90 - kt (1 / 1.5)) 0 (1.5 / 1) := by
  have a := brew_obst 1.5 1 (by norm_num) one_pos; refine ⟨?_, a.1, a.2⟩
  rw [kobr (by norm_num)]; have := o_vz; rw [div_one] at this ⊢; exact this
example := naloga3_druga 1.5 _ _ _ _ _ _ _ _ (by norm_num) o_iz.1 o_iz.2.1 (s_vz _ _ _ _ o_iz.1) (s_vz _ _ _ _ o_iz.2.1) o_iz.2.2
/-- Jakost za analizatorjem pri kotu a, ko sta s- in p-del (vzdolž 0° in 90°) nekoherentna. -/
noncomputable def Zsp (Iₛ Iₚ a : ℝ) : ℝ := Ja 1 (Pol 1 a (lin (√Iₛ) (st 0))) + Ja 1 (Pol 1 a (lin (√Iₚ) (st 90)))
/-- pomozno -/ theorem zsp (Iₛ Iₚ : ℝ) (h0 : 0 ≤ Iₛ) (h : Iₛ ≤ Iₚ) : IsGreatest (Set.range (Zsp Iₛ Iₚ)) Iₚ ∧ IsLeast (Set.range (Zsp Iₛ Iₚ)) Iₛ := by
  have f : ∀ a, Zsp Iₛ Iₚ a = Iₛ * cos (st a) ^ 2 + Iₚ * sin (st a) ^ 2 := fun a => by
    rw [Zsp, pol_lin, pol_lin, ja_lin, ja_lin, ← st_s, ← st_s, sub_zero, show a - 90 = -(90 - a) by ring, show st (-(90 - a)) = -st (90 - a) by unfold st; ring, cos_neg, c_k, sqrt_one, one_mul, one_mul, one_mul, one_mul,
      mul_pow, mul_pow, sq_sqrt h0, sq_sqrt (h0.trans h)]
  refine ⟨⟨⟨90, by rw [f, c90, s90]; ring⟩, ?_⟩, ⟨⟨0, by rw [f, c0, s0]; ring⟩, ?_⟩⟩ <;> rintro _ ⟨a, rfl⟩ <;> rw [f] <;> have e := sin_sq_add_cos_sq (st a)
  · nlinarith [sq_nonneg (cos (st a))]
  · nlinarith [sq_nonneg (sin (st a))]
/-- Stopnja polarizacije za k ploščicami, vsaka površina prepusti delež T s-komponente. -/
noncomputable def Pk (T : ℝ) (k : ℕ) : ℝ := (1 - T ^ (2 * k)) / (1 + T ^ (2 * k))
/-- Naloga 3, korak 4: s- in p-del vpadne svetlobe sta po I₀/2; P je iz skrajnih jakosti za analizatorjem.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-stopnja
besedilo: »Vpadna svetloba ima pol s in pol p. Za $k$ ploščicami: $I_p = \tfrac12 I_0$, $I_s = \tfrac12 I_0 T_s^{2k}$, zato $P = \dfrac{1 - T_s^{2k}}{1 + T_s^{2k}}$.« -/
theorem naloga3_stopnja (I₀ T : ℝ) (k : ℕ) (hI : 0 < I₀) (T0 : 0 ≤ T) (T1 : T ≤ 1) : In 1 I₀ [0] = 1 / 2 * I₀ ∧ In 1 I₀ [90] = 1 / 2 * I₀ ∧ Kup 1 1 k (In 1 I₀ [90]) = 1 / 2 * I₀ ∧ Kup T T k (In 1 I₀ [0]) = 1 / 2 * I₀ * T ^ (2 * k) ∧
    IsGreatest (Set.range (Zsp (1 / 2 * I₀ * T ^ (2 * k)) (1 / 2 * I₀))) (1 / 2 * I₀) ∧ IsLeast (Set.range (Zsp (1 / 2 * I₀ * T ^ (2 * k)) (1 / 2 * I₀))) (1 / 2 * I₀ * T ^ (2 * k)) ∧
      Sp (1 / 2 * I₀) (1 / 2 * I₀ * T ^ (2 * k)) = (1 - T ^ (2 * k)) / (1 + T ^ (2 * k)) := by
  have e : ∀ a, In 1 I₀ [a] = 1 / 2 * I₀ := fun a => by rw [(nepol_polovica I₀ a hI.le).2.1]; ring
  have q : 0 ≤ T ^ (2 * k) := by positivity
  have q1 : T ^ (2 * k) ≤ 1 := pow_le_one₀ T0 T1
  have z := zsp (1 / 2 * I₀ * T ^ (2 * k)) (1 / 2 * I₀) (by positivity) (by nlinarith)
  refine ⟨e 0, e 90, by rw [e, kup_f, one_pow, mul_one], by rw [e, kup_f], z.1, z.2, ?_⟩
  unfold Sp; field_simp
example := naloga3_stopnja 1 (144 / 169) 4 one_pos (by norm_num) (by norm_num)
/-- Naloga 3, korak 5; T = 144/169 iz koraka 2.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-ena
besedilo: »(b) $k = 1$: $T_s^2 \approx 0{,}726$, $P \approx 0{,}274/1{,}726 \approx 0{,}159$.« -/
theorem naloga3_ena : |((144 / 169) ^ 2 : ℝ) - 0.726| < 0.0005 ∧ |(1 - (144 / 169) ^ 2 : ℝ) - 0.274| < 0.0005 ∧ |Pk (144 / 169) 1 - 0.159| < 0.0005 := by unfold Pk; norm_num [abs_lt]
/-- pomozno -/ theorem pk_pog (T : ℝ) (k : ℕ) (h : 0 < T) : 0.50 ≤ Pk T k ↔ T ^ (2 * k) ≤ 1 / 3 := by
  have : 0 < T ^ (2 * k) := by positivity
  rw [Pk, le_div_iff₀ (by positivity)]; constructor <;> intro h <;> linarith
/-- pomozno -/ theorem ln_om : 48 / 7 < log 3 / -log (144 / 169) ∧ log 3 / -log (144 / 169) < 151 / 22 := by
  have e : -log (144 / 169 : ℝ) = log (169 / 144) := by rw [← log_inv]; norm_num
  have p : 0 < log (169 / 144 : ℝ) := log_pos (by norm_num)
  have a := log_lt_log (by positivity) (show (169 / 144 : ℝ) ^ 48 < 3 ^ 7 by norm_num)
  have b := log_lt_log (by positivity) (show (3 : ℝ) ^ 22 < (169 / 144) ^ 151 by norm_num)
  rw [log_pow, log_pow] at a b; push_cast at a b
  rw [e, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith
/-- Naloga 3, korak 6: pogoj z logaritmom in preizkus pri k = 3 in k = 4.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-pogoj
besedilo: »(c) $P \ge 0{,}50$ pomeni $T_s^{2k} \le \tfrac13$, torej $2k \ge \dfrac{\ln 3}{-\ln 0{,}852} \approx 6{,}86$, $k \ge 3{,}43$. Preizkus: $k = 3$ da $P \approx 0{,}446$, $k = 4$ pa $P \approx 0{,}565$.« -/
theorem naloga3_pogoj : (∀ k : ℕ, 0.50 ≤ Pk (144 / 169) k ↔ (144 / 169 : ℝ) ^ (2 * k) ≤ 1 / 3) ∧ (∀ k : ℕ, 0.50 ≤ Pk (144 / 169) k ↔ log 3 / -log (144 / 169) ≤ 2 * k) ∧ |log 3 / -log (144 / 169) - 6.86| < 0.005 ∧
    |log 3 / -log (144 / 169) / 2 - 3.43| < 0.005 ∧ |Pk (144 / 169) 3 - 0.446| < 0.0005 ∧ |Pk (144 / 169) 4 - 0.565| < 0.0005 := by
  have l := ln_om
  refine ⟨fun k => pk_pog _ k (by norm_num), fun k => ?_, bl _ _ l (by norm_num) (by norm_num), ?_, by unfold Pk; norm_num [abs_lt], by unfold Pk; norm_num [abs_lt]⟩
  · have p : 0 < -log (144 / 169 : ℝ) := by rw [neg_pos]; exact log_neg (by norm_num) (by norm_num)
    rw [pk_pog _ k (by norm_num), ← log_le_log_iff (by positivity) (by norm_num), log_pow, one_div, log_inv, div_le_iff₀ p]; push_cast; constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor <;> linarith [l.1, l.2]
/-- Naloga 3, odgovor: najmanjše število ploščic je 4.
trditev: UNI-ULFMF-OPTIKA/polarizacija#naloga-tri-odgovor
besedilo: »Odgovor: na eni površini se odbije $14{,}8\,\%$ s-komponente; ena ploščica da $P \approx 0{,}16$; za $P \ge 0{,}50$ potrebuješ $4$ ploščice.« -/
theorem naloga3_odgovor : |(25 / 169 : ℝ) - 0.148| < 0.0005 ∧ |Pk (144 / 169) 1 - 0.16| < 0.005 ∧ IsLeast {k : ℕ | 0.50 ≤ Pk (144 / 169) k} 4 := by
  refine ⟨by norm_num [abs_lt], by unfold Pk; norm_num [abs_lt], ?_, fun k hk => ?_⟩
  · change 0.50 ≤ Pk (144 / 169) 4; unfold Pk; norm_num
  · have h := (naloga3_pogoj.2.1 k).1 hk; have l := ln_om.1
    have : (3 : ℝ) < k := by linarith
    exact_mod_cast this
/-- Pogosta napaka: s-komponenta se pri Brewstrovem kotu odbije, pri steklu z n = 1,5 ali 1,52 okoli 15 % njenega toka.
trditev: UNI-ULFMF-OPTIKA/polarizacija#s-petnajst-odstotkov
besedilo: »Ne odbije se le p-komponenta; s-komponenta se odbije (pri steklu okoli $15\,\%$ njene gostote toka).« -/
theorem s_petnajst (n y rs ts rp tp : ℝ) (hn : n = 1.5 ∨ n = 1.52) (o : Odboj 1 n (kt (n / 1)) y) (hs : MejaS 1 n (kt (n / 1)) y rs ts) (hp : MejaP 1 n (kt (n / 1)) y rp tp) : rp = 0 ∧ |rs ^ 2 - 0.15| < 0.01 := by
  obtain ⟨a, -, c⟩ := rs_brew _ _ _ _ _ o hs
  refine ⟨(brewster _ _ _ _ _ _ o hp (by rcases hn with rfl | rfl <;> norm_num)).2.2 (by rw [a]; ring), ?_⟩
  rw [c]; rcases hn with rfl | rfl <;> norm_num [abs_lt]
example := s_petnajst 1.5 _ _ _ _ _ (Or.inl rfl) o_vz (s_vz _ _ _ _ o_vz) p_vz
/-- Kviz: p-komponenta se ne odbije, s-komponenta se, zato je odbita svetloba vzdolž s.
trditev: UNI-ULFMF-OPTIKA/polarizacija#kviz-le-p
besedilo: »Ne odbije se le p-komponenta; s-komponenta se odbije, zato je odbita svetloba polarizirana.« -/
theorem kviz_le_p (n₁ n₂ x y rs ts rp tp : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) (h : tan (st x) = n₂ / n₁) :
    rp = 0 ∧ rs ≠ 0 ∧ ∀ A B, (rs * A, rp * B) = lin (rs * A) (st 0) := by have b := brewster_s _ _ _ _ _ _ _ _ o hs hp hn h; exact ⟨b.1, b.2.1, b.2.2.2⟩
example := kviz_le_p 1 1.5 _ _ _ _ _ _ o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num) tan_vz
/-- Brewstrova okna: p-svetloba gre skozi brez izgub, od s-svetlobe po vsakem oknu ostane manj, po mnogih prehodih nič.
trditev: UNI-ULFMF-OPTIKA/polarizacija#brewstrova-okna
besedilo: »p-svetloba gre skozi brez odbojnih izgub, s-svetloba se na vsakem prehodu delno odbije iz resonatorja.« -/
theorem okna (n₁ n₂ x y rs ts rp tp I : ℝ) (o : Odboj n₁ n₂ x y) (hs : MejaS n₁ n₂ x y rs ts) (hp : MejaP n₁ n₂ x y rp tp) (hn : n₁ ≠ n₂) (h : tan (st x) = n₂ / n₁) (hI : 0 < I) :
    (∀ k, Kup (1 - rp ^ 2) (1 - rp ^ 2) k I = I) ∧ (∀ k, Kup (1 - rs ^ 2) (1 - rs ^ 2) (k + 1) I < Kup (1 - rs ^ 2) (1 - rs ^ 2) k I) ∧ Tendsto (fun k => Kup (1 - rs ^ 2) (1 - rs ^ 2) k I) atTop (𝓝 0) := by
  have b := brewster_s _ _ _ _ _ _ _ _ o hs hp hn h
  have h2 := o.h2; have h1 := o.h1; obtain ⟨-, c1, -, c2⟩ := o.poz
  have t : 0 < 1 - rs ^ 2 := by
    have e := (odbojnost _ _ _ _ _ _ _ _ o hs hp 1 1 one_pos one_pos 0).2.2.2.1
    have t0 : ts ≠ 0 := fun e' => by
      obtain ⟨u, v⟩ := hs; rw [e'] at u v; rw [mul_zero, show rs = -1 by linarith] at v
      exact absurd v (by positivity)
    rw [e]; positivity
  have s : 1 - rs ^ 2 < 1 := by have := pow_pos_of_ne b.2.1; linarith
  generalize 1 - rs ^ 2 = T at *
  have T2 : T ^ 2 < 1 := by nlinarith
  refine ⟨fun k => by rw [b.1, kup_f]; norm_num, fun k => ?_, ?_⟩
  · rw [kup_f, kup_f, show 2 * (k + 1) = 2 * k + 2 by ring, pow_add]; have : 0 < I * T ^ (2 * k) := by positivity
    nlinarith
  · simp only [kup_f, pow_mul]
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) T2).const_mul I; rwa [mul_zero] at this
example := okna 1 1.5 _ _ _ _ _ _ 1 o_vz (s_vz _ _ _ _ o_vz) p_vz (by norm_num) tan_vz one_pos

/-! ## Eliptična polarizacija in valovna ploščica -/

/-- Polje ob faznem kotu τ = ωt − kz. -/
noncomputable def El (Ex Ey δ τ : ℝ) : ℝ × ℝ := (Ex * cos τ, Ey * cos (τ + δ))
/-- pomozno -/ theorem cpp (τ : ℝ) : cos (τ + π / 2) = -sin τ ∧ cos (τ + -(π / 2)) = sin τ := ⟨cos_add_pi_div_two τ, by rw [← sub_eq_add_neg, cos_sub_pi_div_two]⟩
/-- pomozno -/ theorem krozna_pov (A δ a : ℝ) (h : δ = π / 2 ∨ δ = -(π / 2)) : (2 * π)⁻¹ * ∫ τ in (0 : ℝ)..2 * π, Ja 1 (Pol 1 a (El A A δ τ)) = A ^ 2 / 2 := by
  have e : ∃ b : ℝ, ∀ τ, Ja 1 (Pol 1 a (El A A δ τ)) = A ^ 2 * cos (b - τ) ^ 2 := by
    rcases h with rfl | rfl
    · refine ⟨-st a, fun τ => ?_⟩; rw [Pol, ja_lin, El]; simp only [(cpp τ).1]; rw [show -st a - τ = -(st a + τ) by ring, cos_neg, cos_add, sqrt_one]; ring
    · refine ⟨st a, fun τ => ?_⟩; rw [Pol, ja_lin, El]; simp only [(cpp τ).2]; rw [cos_sub, sqrt_one]; ring
  obtain ⟨b, e⟩ := e
  simp only [e]; rw [intervalIntegral.integral_const_mul]; linear_combination A ^ 2 * povp_cos b
/-- Splošna polarizacija: konica polja je na elipsi; pri δ = 0 in π na premici, pri enakih amplitudah in δ = ±π/2 na krogu. Krožna svetloba (jakost A²) da za vsakim polarizatorjem v povprečju po času polovico,
enako kot nepolarizirana z isto jakostjo.
trditev: UNI-ULFMF-OPTIKA/polarizacija#elipticna
besedilo: »Za val, ki se širi v smeri $z$, je $\vec{E} = (E_x\cos(\omega t - kz), E_y\cos(\omega t - kz + \delta))$. Pri $\delta = 0$ ali $\pi$ je svetloba linearno polarizirana, pri $E_x = E_y$ in $\delta = \pm\pi/2$ krožno, sicer eliptično. Krožno polarizirana svetloba za katerim koli linearnim polarizatorjem da $I_0/2$, tako kot nepolarizirana« -/
theorem elipticna (Ex Ey δ : ℝ) : (∀ τ, Ey * (El Ex Ey 0 τ).1 = Ex * (El Ex Ey 0 τ).2) ∧ (∀ τ, Ey * (El Ex Ey π τ).1 = -Ex * (El Ex Ey π τ).2) ∧
    (∀ A τ, (δ = π / 2 ∨ δ = -(π / 2)) → (El A A δ τ).1 ^ 2 + (El A A δ τ).2 ^ 2 = A ^ 2) ∧
      (∀ τ, (Ey * (El Ex Ey δ τ).1) ^ 2 - 2 * cos δ * (Ey * (El Ex Ey δ τ).1) * (Ex * (El Ex Ey δ τ).2) + (Ex * (El Ex Ey δ τ).2) ^ 2 = (Ex * Ey * sin δ) ^ 2) ∧
        (∀ A a, (δ = π / 2 ∨ δ = -(π / 2)) → (2 * π)⁻¹ * ∫ τ in (0 : ℝ)..2 * π, Ja 1 (Pol 1 a (El A A δ τ)) = A ^ 2 / 2 ∧ In 1 (A ^ 2) [a] = A ^ 2 / 2) := by
  refine ⟨fun τ => by simp only [El, add_zero]; ring, fun τ => by simp only [El, cos_add_pi]; ring, fun A τ h => ?_, fun τ => ?_, fun A a h => ⟨krozna_pov A δ a h, (nepol_polovica _ a (sq_nonneg A)).2.1⟩⟩
  · have s := sin_sq_add_cos_sq τ
    rcases h with rfl | rfl
    · simp only [El, (cpp τ).1]; linear_combination A ^ 2 * s
    · simp only [El, (cpp τ).2]; linear_combination A ^ 2 * s
  · simp only [El, cos_add]; have s := sin_sq_add_cos_sq τ; have d := sin_sq_add_cos_sq δ
    linear_combination Ex ^ 2 * Ey ^ 2 * sin δ ^ 2 * s - Ex ^ 2 * Ey ^ 2 * cos τ ^ 2 * d
example := (elipticna 1 1 (π / 2)).2.2.1 1 0 (Or.inl rfl)
/-- Valovna ploščica debeline d: fazi komponent po poti d sta zaostali za 2πn d/λ. Pri fazni razliki π/2 in vpadu pod 45° je polje za ploščico po velikosti stalno (krožna polarizacija).
trditev: UNI-ULFMF-OPTIKA/polarizacija#valovna-ploscica
besedilo: »**Valovne ploščice.** Dvolomna ploščica debeline $d$ ima za polarizaciji vzdolž hitre in počasne osi lomna količnika $n_o$ in $n_e$, zato med njima nastane fazna razlika $\delta = \tfrac{2\pi}{\lambda}|n_e - n_o|d$. Četrtvalna ploščica ($\delta = \pi/2$), na katero pade linearno polarizirana svetloba pod $45^\circ$ glede na os, da krožno polarizirano svetlobo.« -/
theorem ploscica (l d nₒ nₑ A φ : ℝ) (hl : 0 < l) (hd : 0 ≤ d) : |(φ - 2 * π * nₒ * d / l) - (φ - 2 * π * nₑ * d / l)| = 2 * π / l * |nₑ - nₒ| * d ∧
    (2 * π / l * |nₑ - nₒ| * d = π / 2 → ((lin A (st 45)).1 * cos (φ - 2 * π * nₒ * d / l)) ^ 2 + ((lin A (st 45)).2 * cos (φ - 2 * π * nₑ * d / l)) ^ 2 = A ^ 2 / 2) := by
  have hp := pi_pos
  have e : (φ - 2 * π * nₒ * d / l) - (φ - 2 * π * nₑ * d / l) = 2 * π / l * (nₑ - nₒ) * d := by ring
  have k : |(φ - 2 * π * nₒ * d / l) - (φ - 2 * π * nₑ * d / l)| = 2 * π / l * |nₑ - nₒ| * d := by rw [e, abs_mul, abs_mul, abs_of_pos (by positivity : 0 < 2 * π / l), abs_of_nonneg hd]
  refine ⟨k, fun h => ?_⟩
  rw [h] at k; generalize φ - 2 * π * nₒ * d / l = u at *; generalize φ - 2 * π * nₑ * d / l = v at *
  have q : sin (st 45) ^ 2 = 1 / 2 := by have := sin_sq_add_cos_sq (st 45); rw [c45] at this; linarith
  have w : cos u ^ 2 + cos v ^ 2 = 1 := by
    have s := sin_sq_add_cos_sq v
    rcases abs_cases (u - v) with ⟨a, -⟩ | ⟨a, -⟩
    · rw [show u = v + π / 2 by linarith, (cpp v).1]; linarith
    · rw [show u = v + -(π / 2) by linarith, (cpp v).2]; linarith
  simp only [lin]; rw [mul_pow, mul_pow, mul_pow, mul_pow, c45, q]; linear_combination A ^ 2 / 2 * w
example := (ploscica 4 1 1 2 1 0 (by norm_num) zero_le_one).2 (by norm_num; ring)

end Evklid.Lekcije.UNI_ULFMF_OPTIKA.Polarizacija
