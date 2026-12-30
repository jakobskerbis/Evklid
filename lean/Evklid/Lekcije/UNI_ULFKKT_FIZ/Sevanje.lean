/-
vir: content/lessons/UNI-ULFKKT-FIZ/sevanje.md
sha256: cf61044c04de1d8de1426e0df766031cf4d17043228a8d564c58fcdfe5052b29
Model: količine so realna števila v osnovnih enotah SI (Wienov račun v lekciji v μm in K: λ_m T = 2898). Naravni zakon je Planckov (`planck`); iz njega so izpeljani Stefanov zakon s konstanto `sig`, Wienov zakon in klasična limita,
sam Planckov zakon pa iz obrokov hν in Boltzmannovih uteži pri znani klasični gostoti 2πckT/λ⁴ (`povprecje`). Konstanti σ in k_W sta potrjeni s točnimi vrednostmi h, c, k iz SI (`hS`, `cS`, `kS`). V računskih primerih je σ = `sigK` = 5,67·10⁻⁸,
Stefanov, Wienov in energijski zakon so tam predpostavke. `Vrh f x`: f ima v x > 0 največjo vrednost med vsemi pozitivnimi. Srednje infrardeče območje je 3 do 50 μm, vidno 0,4 do 0,7 μm. »≈« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: da Planckov in Kirchhoffov zakon opisujeta naravo, tabela izmerjenega spektra kože (stolpec »koža«), definicije (gostota toka, črno telo, emisivnost), tabela emisivnosti, zaznavanje barv, votlina in zenica, Lambertov zakon,
vidni faktor, termokamera (1,3 % na kelvin), višina vrha (T⁵), odgovora pri Primerih 1 in 2 (v ponovljenih zaokrožitvah), uporaba v stroki, risbe, skica, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.Sevanje

open Real Set Filter Topology MeasureTheory

/-! ## Orodje -/
/-- pomozno -/
theorem meja4 {T a e : ℝ} (hT : 0 ≤ T) (he : 0 < a + e) (h1 : (a - e) ^ 4 < T ^ 4) (h2 : T ^ 4 < (a + e) ^ 4) : |T - a| < e := by
  rw [abs_lt]
  constructor
  · linarith [lt_of_pow_lt_pow_left₀ 4 hT h1]
  · linarith [lt_of_pow_lt_pow_left₀ 4 he.le h2]
/-- pomozno -/
theorem koren4 {T y : ℝ} (hT : 0 ≤ T) (hy : 0 ≤ y) : T ^ 4 = y ↔ T = y ^ (1 / 4 : ℝ) := by
  have a : (y ^ (1 / 4 : ℝ)) ^ 4 = y := by rw [← Real.rpow_natCast, ← Real.rpow_mul hy]; norm_num
  constructor
  · intro h; rw [← h, ← Real.rpow_natCast, ← Real.rpow_mul hT]; norm_num
  · rintro rfl; exact a
/-- pomozno -/
theorem exp_spodaj (y : ℝ) (hy : 0 ≤ y) : 1 + y + y ^ 2 / 2 + y ^ 3 / 6 ≤ rexp y := by
  have := Real.sum_le_exp_of_nonneg hy 4
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at this
  norm_num at this; linarith
/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem exp5 : 148.41 < rexp 5 ∧ rexp 5 < 148.42 := by
  rw [show rexp 5 = rexp 1 ^ 5 by rw [← Real.exp_nat_mul]; norm_num]
  exact ⟨lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 5), lt_of_le_of_lt (pow_le_pow_left₀ (by positivity) Real.exp_one_lt_d9.le 5) (by norm_num)⟩
/-- `f` ima v `x > 0` največjo vrednost med vsemi pozitivnimi argumenti. -/
def Vrh (f : ℝ → ℝ) (x : ℝ) : Prop := 0 < x ∧ ∀ y, 0 < y → f y ≤ f x
/-- Planckov zakon: spektralna gostota toka črnega telesa. -/
noncomputable def planck (h c k T lam : ℝ) : ℝ := 2 * π * h * c ^ 2 / lam ^ 5 * (1 / (rexp (h * c / (lam * k * T)) - 1))
/-- Klasična napoved. -/
noncomputable def klas (c k T lam : ℝ) : ℝ := 2 * π * c * k * T / lam ^ 4
/-- Konstanta v Stefanovem zakonu, kot sledi iz Planckovega. -/
noncomputable def sig (h c k : ℝ) : ℝ := 2 * π ^ 5 * k ^ 4 / (15 * h ^ 3 * c ^ 2)
/-- Povprečna energija nihanja, ki prejema energijo v obrokih W₀, z Boltzmannovimi utežmi e^(−nW₀/kT). -/
noncomputable def povprecje (W₀ kT : ℝ) : ℝ := (∑' n : ℕ, (n * W₀) * rexp (-(n * W₀ / kT))) / ∑' n : ℕ, rexp (-(n * W₀ / kT))
/-- Planckova konstanta (SI, točna vrednost). -/
noncomputable def hS : ℝ := 6.62607015 * 10 ^ (-34 : ℤ)
/-- Hitrost svetlobe (SI, točna vrednost). -/
noncomputable def cS : ℝ := 299792458
/-- Boltzmannova konstanta (SI, točna vrednost). -/
noncomputable def kS : ℝ := 1.380649 * 10 ^ (-23 : ℤ)
/-- Stefanova konstanta z zapisanimi mesti lekcije. -/
noncomputable def sigK : ℝ := 5.67 * 10 ^ (-8 : ℤ)
/-- pomozno -/
theorem si : 0 < hS ∧ 0 < cS ∧ 0 < kS ∧ 0 < sigK := by unfold hS cS kS sigK; refine ⟨?_, ?_, ?_, ?_⟩ <;> positivity
/-- pomozno -/
theorem em1 {x : ℝ} (hx : 0 < x) : 0 < rexp x - 1 := by linarith [Real.add_one_lt_exp hx.ne']
/-- Planckov zakon v brezdimenzijski spremenljivki x = hc/(λkT).
pomozno -/
theorem planck_x {h c k T lam : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) :
    planck h c k T lam = 2 * π * (k * T) ^ 5 / (h ^ 4 * c ^ 3) * ((h * c / (lam * k * T)) ^ 5 / (rexp (h * c / (lam * k * T)) - 1)) := by
  have := em1 (show 0 < h * c / (lam * k * T) by positivity)
  unfold planck; field_simp
/-- pomozno -/
theorem planck_poz {h c k T lam : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) : 0 < planck h c k T lam := by
  have := em1 (show 0 < h * c / (lam * k * T) by positivity)
  unfold planck; positivity
/-- Tetiva eksponentne funkcije: (1 − e^(−x))/x strogo pada.
pomozno -/
theorem tetiva {u v : ℝ} (hu : 0 < u) (huv : u < v) : (1 - rexp (-v)) * u < (1 - rexp (-u)) * v := by
  have hv : 0 < v := hu.trans huv
  have a := strictConvexOn_exp.2 (mem_univ 0) (mem_univ (-v)) (by linarith : (0 : ℝ) ≠ -v)
    (show 0 < 1 - u / v by rw [sub_pos, div_lt_one hv]; exact huv) (show 0 < u / v by positivity) (by ring)
  have e : (1 - u / v) • (0 : ℝ) + (u / v) • (-v) = -u := by simp only [smul_eq_mul]; field_simp; ring
  rw [e] at a
  simp only [smul_eq_mul, Real.exp_zero] at a
  have b := mul_lt_mul_of_pos_right a hv
  have d : ((1 - u / v) * 1 + u / v * rexp (-v)) * v = v - u + u * rexp (-v) := by field_simp
  rw [d] at b; linarith
/-- pomozno -/
theorem odvod_g (n : ℕ) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun x => x ^ (n + 1) / (rexp x - 1)) (x ^ n * rexp x * ((n + 1) * (1 - rexp (-x)) - x) / (rexp x - 1) ^ 2) x := by
  have p := em1 hx
  refine ((hasDerivAt_pow (n + 1) x).div ((Real.hasDerivAt_exp x).sub_const 1) p.ne').congr_deriv ?_
  congr 1
  have : rexp x * rexp (-x) = 1 := by rw [← Real.exp_add]; simp
  simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
  linear_combination (x ^ n * (n + 1)) * this
/-- Krivulja x^(n+1)/(eˣ − 1) ima vrh natanko v rešitvi enačbe x = (n+1)(1 − e^(−x)).
pomozno -/
theorem vrh_g (n : ℕ) {m : ℝ} (hm : 0 < m) (e : m = (n + 1) * (1 - rexp (-m))) {x : ℝ} (hx : 0 < x) (hne : x ≠ m) :
    x ^ (n + 1) / (rexp x - 1) < m ^ (n + 1) / (rexp m - 1) := by
  have c : ∀ y : ℝ, 0 < y → ContinuousAt (fun x => x ^ (n + 1) / (rexp x - 1)) y := fun y hy => (odvod_g n hy).continuousAt
  rcases lt_or_gt_of_ne hne with h | h
  · refine (strictMonoOn_of_deriv_pos (convex_Ioc 0 m) (fun y hy => (c y hy.1).continuousWithinAt) ?_) ⟨hx, h.le⟩ ⟨hm, le_rfl⟩ h
    intro y hy
    rw [interior_Ioc] at hy
    rw [(odvod_g n hy.1).deriv]
    have t := tetiva hy.1 hy.2
    have p := em1 hy.1
    have q : y < (n + 1) * (1 - rexp (-y)) := by
      have : m * y < m * ((n + 1) * (1 - rexp (-y))) := by
        calc m * y = (n + 1) * ((1 - rexp (-m)) * y) := by rw [← mul_assoc, ← e]
          _ < (n + 1) * ((1 - rexp (-y)) * m) := by gcongr
          _ = _ := by ring
      exact lt_of_mul_lt_mul_left this hm.le
    have := hy.1
    have : 0 < (n + 1) * (1 - rexp (-y)) - y := by linarith
    positivity
  · refine (strictAntiOn_of_deriv_neg (convex_Ici m) (fun y hy => (c y (hm.trans_le hy)).continuousWithinAt) ?_) (mem_Ici.2 le_rfl) (mem_Ici.2 h.le) h
    intro y hy
    rw [interior_Ici, mem_Ioi] at hy
    have hy0 : 0 < y := hm.trans hy
    rw [(odvod_g n hy0).deriv]
    have t := tetiva hm hy
    have p := em1 hy0
    have q : (n + 1) * (1 - rexp (-y)) < y := by
      have : ((n + 1) * (1 - rexp (-y))) * m < y * m := by
        calc ((n + 1) * (1 - rexp (-y))) * m = (n + 1) * ((1 - rexp (-y)) * m) := by ring
          _ < (n + 1) * ((1 - rexp (-m)) * y) := by gcongr
          _ = y * m := by rw [← mul_assoc, ← e]; ring
      exact lt_of_mul_lt_mul_right this hm.le
    have a : 0 < y ^ n * rexp y := by positivity
    exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg a (by linarith)) (by positivity)
/-- pomozno -/
theorem vrh_g_iff (n : ℕ) {m : ℝ} (hm : 0 < m) (e : m = (n + 1) * (1 - rexp (-m))) (x : ℝ) : Vrh (fun x => x ^ (n + 1) / (rexp x - 1)) x ↔ x = m := by
  constructor
  · rintro ⟨h0, h⟩
    by_contra q
    exact absurd (vrh_g n hm e h0 q) (not_lt.2 (h m hm))
  · rintro rfl
    refine ⟨hm, fun y hy => ?_⟩
    rcases eq_or_ne y x with rfl | q
    · exact le_rfl
    · exact (vrh_g n hm e hy q).le
/-- pomozno -/
theorem koren_en (n : ℕ) {u v : ℝ} (hu : 0 < u) (hv : 0 < v) (e : u = (n + 1) * (1 - rexp (-u))) (f : v = (n + 1) * (1 - rexp (-v))) : u = v :=
  (vrh_g_iff n hv f u).1 ((vrh_g_iff n hu e u).2 rfl)
/-- Enačba za vrh ima natanko eno pozitivno rešitev (n + 1 = 5), na tri do štiri mesta.
pomozno -/
theorem x5_obst : ∃ x : ℝ, 0 < x ∧ x = 5 * (1 - rexp (-x)) ∧ 4.9649 < x ∧ x < 4.9654 := by
  obtain ⟨l1, l2⟩ := exp5
  have a1 : rexp (-4.9649) < 0.00702 := by
    rw [show (-4.9649 : ℝ) = 0.0351 - 5 by norm_num, Real.exp_sub, div_lt_iff₀ (by positivity)]
    have := exp_spodaj 0.0351 (by norm_num)
    have q : rexp 0.0351 < 1.037 := by
      have := Real.add_one_le_exp (-0.0351 : ℝ)
      rw [Real.exp_neg] at this
      have p := Real.exp_pos 0.0351
      rw [← one_div, le_div_iff₀ p] at this
      norm_num at this ⊢; linarith
    nlinarith
  have a2 : 0.00692 < rexp (-4.9654) := by
    rw [show (-4.9654 : ℝ) = 0.0346 - 5 by norm_num, Real.exp_sub, lt_div_iff₀ (by positivity)]
    have := exp_spodaj 0.0346 (by norm_num)
    norm_num at this ⊢; linarith
  obtain ⟨x, hx, e⟩ := intermediate_value_Ioo' (show (4.9649 : ℝ) ≤ 4.9654 by norm_num) (f := fun x => 5 * (1 - rexp (-x)) - x) (by fun_prop)
    (show (0 : ℝ) ∈ Ioo _ _ from ⟨by norm_num at a2 ⊢; linarith, by norm_num at a1 ⊢; linarith⟩)
  refine ⟨x, by linarith [hx.1], ?_, hx.1, hx.2⟩
  simp only at e; linarith
/-- Lega vrha v spremenljivki x = hc/(λkT): pozitivna rešitev enačbe x = 5(1 − e^(−x)). -/
noncomputable def xm : ℝ := Classical.choose x5_obst
/-- pomozno -/
theorem xm_l : 0 < xm ∧ xm = 5 * (1 - rexp (-xm)) ∧ 4.9649 < xm ∧ xm < 4.9654 := Classical.choose_spec x5_obst
/-- pomozno -/
theorem xm_g : xm = ((4 : ℕ) + 1) * (1 - rexp (-xm)) := by have := xm_l.2.1; norm_num; linarith
/-- Wienov zakon iz Planckovega: natančna lega vrha.
pomozno -/
theorem wien {h c k T lam : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    Vrh (planck h c k T) lam ↔ 0 < lam ∧ lam * T = h * c / (xm * k) := by
  have hx := xm_l.1
  have A : 0 < 2 * π * (k * T) ^ 5 / (h ^ 4 * c ^ 3) := by positivity
  have key : 0 < lam → (Vrh (planck h c k T) lam ↔ h * c / (lam * k * T) = xm) := by
    intro hl
    rw [← vrh_g_iff 4 hx xm_g]
    constructor
    · rintro ⟨-, q⟩
      refine ⟨by positivity, fun y hy => ?_⟩
      have := q (h * c / (y * k * T)) (by positivity)
      rw [planck_x hh hc hk hT (by positivity), planck_x hh hc hk hT hl, show h * c / (h * c / (y * k * T) * k * T) = y by field_simp] at this
      exact le_of_mul_le_mul_left this A
    · rintro ⟨-, q⟩
      refine ⟨hl, fun y hy => ?_⟩
      rw [planck_x hh hc hk hT hy, planck_x hh hc hk hT hl]
      exact mul_le_mul_of_nonneg_left (q _ (by positivity)) A.le
  constructor
  · intro q
    have e := (key q.1).1 q
    have := q.1
    refine ⟨q.1, ?_⟩
    rw [← e]; field_simp
  · rintro ⟨hl, e⟩
    refine (key hl).2 ?_
    rw [show lam * k * T = lam * T * k by ring, e]; field_simp

/-! ## Integral -/
/-- pomozno -/
theorem bose : ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) = π ^ 4 / 15 := by
  have H := hasSum_mellin (a := fun _ : ℕ => (1 : ℂ)) (p := fun i : ℕ => (i : ℝ) + 1) (F := fun t : ℝ => ((1 / (rexp t - 1) : ℝ) : ℂ)) (s := 4)
    (fun i => Or.inr (by positivity)) (by norm_num) (by
      intro t ht
      have ht : 0 < t := ht
      have p := em1 ht
      have g := (hasSum_geometric_of_lt_one (Real.exp_pos (-t)).le (by rw [Real.exp_lt_one_iff]; linarith)).mul_left (rexp (-t))
      have e : rexp (-t) * (1 - rexp (-t))⁻¹ = 1 / (rexp t - 1) := by
        have q : 1 - rexp (-t) = (rexp t - 1) * rexp (-t) := by rw [sub_mul, ← Real.exp_add]; simp
        rw [q]; field_simp
      rw [e] at g
      have g' := Complex.hasSum_ofReal.2 g
      refine g'.congr_fun ?_ |> fun z => z
      intro i
      rw [one_mul, ← Real.exp_nat_mul, ← Real.exp_add]
      congr 2; ring) (by
      have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow (p := 4) |>.2 (by norm_num))
      refine this.congr fun i => ?_
      have : (4 : ℂ).re = ((4 : ℕ) : ℝ) := by norm_num
      rw [this, Real.rpow_natCast]; simp)
  have Z : HasSum (fun i : ℕ => ((6 * (1 / ((i : ℝ) + 1) ^ 4) : ℝ) : ℂ)) ((6 * (π ^ 4 / 90) : ℝ) : ℂ) := by
    rw [Complex.hasSum_ofReal]
    refine HasSum.mul_left 6 ?_
    have := (hasSum_nat_add_iff' 1).2 hasSum_zeta_four
    simpa using this
  have G : Complex.Gamma 4 = 6 := by
    have := Complex.Gamma_nat_eq_factorial 3
    rw [show (4 : ℂ) = ((3 : ℕ) : ℂ) + 1 by norm_num, this]; norm_num [Nat.factorial]
  have E : mellin (fun t : ℝ => ((1 / (rexp t - 1) : ℝ) : ℂ)) 4 = ((6 * (π ^ 4 / 90) : ℝ) : ℂ) := by
    refine H.unique (Z.congr_fun ?_)
    intro i
    rw [G, show (4 : ℂ) = ((4 : ℕ) : ℂ) by norm_num, Complex.cpow_natCast]
    push_cast; ring
  have I : mellin (fun t : ℝ => ((1 / (rexp t - 1) : ℝ) : ℂ)) 4 = ((∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) : ℝ) : ℂ) := by
    rw [mellin, ← integral_complex_ofReal]
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    simp only [smul_eq_mul]
    rw [show (4 : ℂ) - 1 = ((3 : ℕ) : ℂ) by norm_num, Complex.cpow_natCast]
    push_cast; ring
  have := Complex.ofReal_injective (I.symm.trans E)
  rw [this]; ring
/-- pomozno -/
theorem zamenjava {h c k T : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    ∫ lam in Ioi (0 : ℝ), planck h c k T lam = 2 * π * h * c ^ 2 * (k * T / (h * c)) ^ 4 * ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) := by
  set A := h * c / (k * T) with hA
  have A0 : 0 < A := by positivity
  have s1 := integral_comp_rpow_Ioi (fun y : ℝ => 2 * π * h * c ^ 2 * (y ^ 3 / (rexp (A * y) - 1))) (show (-1 : ℝ) ≠ 0 by norm_num)
  have s2 := integral_comp_mul_left_Ioi (fun y : ℝ => y ^ 3 / (rexp y - 1)) 0 A0
  have e1 : ∫ lam in Ioi (0 : ℝ), planck h c k T lam = ∫ y in Ioi (0 : ℝ), 2 * π * h * c ^ 2 * (y ^ 3 / (rexp (A * y) - 1)) := by
    rw [← s1]
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have ht : 0 < t := ht
    have r : t ^ (-1 - 1 : ℝ) = 1 / t ^ 2 := by
      rw [show (-1 - 1 : ℝ) = -((2 : ℕ) : ℝ) by norm_num, Real.rpow_neg ht.le, Real.rpow_natCast, one_div]
    have q : A * t⁻¹ = h * c / (t * k * T) := by rw [hA]; field_simp
    simp only [smul_eq_mul, r, Real.rpow_neg_one, q, abs_neg, abs_one, one_mul, planck]
    have := em1 (show 0 < h * c / (t * k * T) by positivity)
    field_simp
  have e2 : ∫ y in Ioi (0 : ℝ), y ^ 3 / (rexp (A * y) - 1) = (1 / A) ^ 3 * (A⁻¹ * ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1)) := by
    rw [mul_zero, smul_eq_mul] at s2
    rw [← s2, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    field_simp
  rw [e1, integral_const_mul, e2, show k * T / (h * c) = 1 / A by rw [hA]; field_simp]
  ring
/-- Stefanov zakon iz Planckovega.
pomozno -/
theorem stefan {h c k T : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : ∫ lam in Ioi (0 : ℝ), planck h c k T lam = sig h c k * T ^ 4 := by
  rw [zamenjava hh hc hk hT, bose, sig]; field_simp
/-- pomozno -/
theorem ena_lim : Tendsto (fun x : ℝ => x / (rexp x - 1)) (𝓝[≠] 0) (𝓝 1) := by
  have := (hasDerivAt_iff_tendsto_slope.1 (Real.hasDerivAt_exp 0)).inv₀ (by simp)
  simp only [Real.exp_zero, inv_one] at this
  refine this.congr fun x => ?_
  simp [slope_def_field]
/-- pomozno -/
theorem ena_lim' : Tendsto (fun x : ℝ => x / (rexp x - 1)) (𝓝[>] 0) (𝓝 1) := ena_lim.mono_left (nhdsWithin_mono _ fun _ hx => ne_of_gt (mem_Ioi.1 hx))
/-- pomozno -/
theorem g5_inf : Tendsto (fun x : ℝ => x ^ 5 / (rexp x - 1)) atTop (𝓝 0) := by
  have q := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 5).const_mul 2
  rw [mul_zero] at q
  refine squeeze_zero' ?_ ?_ q <;> filter_upwards [eventually_gt_atTop 1] with x hx <;> have := em1 (by linarith : 0 < x)
  · positivity
  · have w := Real.add_one_le_exp x
    rw [div_le_iff₀ this, Real.exp_neg]
    have : 0 < x ^ 5 := by positivity
    have := Real.exp_pos x
    have z : 1 ≤ 2 * (rexp x)⁻¹ * (rexp x - 1) := by field_simp; linarith
    nlinarith
/-- pomozno -/
theorem razmerje {h c k T lam : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) :
    planck h c k T lam = klas c k T lam * ((h * c / (lam * k * T)) / (rexp (h * c / (lam * k * T)) - 1)) := by
  have := em1 (show 0 < h * c / (lam * k * T) by positivity)
  unfold planck klas; field_simp
/-- pomozno -/
theorem x_lim {h c k T : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    Tendsto (fun lam => h * c / (lam * k * T)) (𝓝[>] 0) atTop ∧ Tendsto (fun lam => h * c / (lam * k * T)) atTop (𝓝[>] 0) := by
  have e : (fun lam : ℝ => h * c / (lam * k * T)) = fun lam => h * c / (k * T) * lam⁻¹ := by
    funext l; rw [mul_assoc, mul_comm l, ← div_div, div_eq_mul_inv _ l]
  have p : 0 < h * c / (k * T) := by positivity
  rw [e]
  refine ⟨tendsto_inv_nhdsGT_zero.const_mul_atTop p, tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩⟩
  · simpa using tendsto_inv_atTop_zero.const_mul (h * c / (k * T))
  · filter_upwards [eventually_gt_atTop 0] with l hl
    exact mul_pos p (inv_pos.2 hl)
/-- Gostota toka črnega telesa po vseh valovnih dolžinah: ploščina pod Planckovo krivuljo. -/
noncomputable def tok (h c k T : ℝ) : ℝ := ∫ lam in Ioi (0 : ℝ), planck h c k T lam
/-- Absolutna temperatura iz stopinj Celzija. -/
noncomputable def kelvin (t : ℝ) : ℝ := t + 273
/-- pomozno -/
theorem wien_je {h c k T : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : Vrh (planck h c k T) (h * c / (xm * k) / T) := by
  have := xm_l.1
  exact (wien hh hc hk hT).2 ⟨by positivity, by field_simp⟩
/-- pomozno -/
theorem sig_poz {h c k : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) : 0 < sig h c k := by unfold sig; positivity
/-- pomozno -/
theorem sig_si : |sig hS cS kS - 5.67 * 10 ^ (-8 : ℤ)| < 0.001 * 10 ^ (-8 : ℤ) := by
  have p := pi_meji
  have a : 306.0193 < π ^ 5 := lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) p.1.le 5)
  have b : π ^ 5 < 306.0200 := lt_of_le_of_lt (pow_le_pow_left₀ pi_pos.le p.2.le 5) (by norm_num)
  have e : sig hS cS kS = π ^ 5 * (2 * kS ^ 4 / (15 * hS ^ 3 * cS ^ 2)) := by unfold sig; ring
  have q1 : 1.8529 * 10 ^ (-10 : ℤ) < 2 * kS ^ 4 / (15 * hS ^ 3 * cS ^ 2) := by unfold hS cS kS; norm_num
  have q2 : 2 * kS ^ 4 / (15 * hS ^ 3 * cS ^ 2) < 1.85296 * 10 ^ (-10 : ℤ) := by unfold hS cS kS; norm_num
  rw [e, abs_lt]
  constructor
  · have := mul_lt_mul'' a q1 (by norm_num) (by positivity)
    norm_num at this ⊢; linarith
  · have := mul_lt_mul'' b q2 (by positivity) (lt_trans (by positivity) q1).le
    norm_num at this ⊢; linarith
/-- pomozno -/
theorem kw_si : |hS * cS / (xm * kS) - 2.898 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ) := by
  obtain ⟨h0, -, h1, h2⟩ := xm_l
  have e : hS * cS / (xm * kS) = hS * cS / kS / xm := by rw [div_div, mul_comm kS]
  have q1 : 0.0143877 < hS * cS / kS := by unfold hS cS kS; norm_num
  have q2 : hS * cS / kS < 0.0143878 := by unfold hS cS kS; norm_num
  rw [e, abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h0]; norm_num at *; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h0]; norm_num at *; linarith

/-! ## Uvod in Korak 1 -/
/-- Razmerje obeh krivulj gre pri dolgih valovih proti 1, pri kratkih klasična preseže Planckovo za poljuben faktor; Planckova ima vrh in pri kratkih valovih pade proti 0, klasična preseže vsako mejo.
trditev: UNI-ULFKKT-FIZ/sevanje#zlom
besedilo: »Pri dolgih valovih se stolpca približujeta, pri kratkih se napoved popolnoma zlomi. Izmerjeni spekter ima vrh in nato pade, klasični raste brez meje.« -/
theorem zlom (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    Tendsto (fun lam => planck h c k T lam / klas c k T lam) atTop (𝓝 1) ∧ Tendsto (fun lam => klas c k T lam / planck h c k T lam) (𝓝[>] 0) atTop ∧
      (∃ lam, Vrh (planck h c k T) lam) ∧ Tendsto (planck h c k T) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (klas c k T) (𝓝[>] 0) atTop := by
  obtain ⟨a, b⟩ := x_lim hh hc hk hT
  have kp : ∀ lam : ℝ, 0 < lam → 0 < klas c k T lam := fun l hl => by unfold klas; positivity
  refine ⟨?_, ?_, ⟨_, wien_je hh hc hk hT⟩, ?_, ?_⟩
  · refine (ena_lim'.comp b).congr' ?_
    filter_upwards [eventually_gt_atTop 0] with l hl
    rw [razmerje hh hc hk hT hl, mul_div_cancel_left₀ _ (kp l hl).ne']; rfl
  · have e1 : Tendsto (fun x : ℝ => (rexp x - 1) / x) atTop atTop := by
      have q : Tendsto (fun x : ℝ => x / 2) atTop atTop := tendsto_id.atTop_div_const (by norm_num)
      refine tendsto_atTop_mono' _ ?_ q
      filter_upwards [eventually_gt_atTop 0] with x hx
      rw [le_div_iff₀ hx]
      have := Real.quadratic_le_exp_of_nonneg hx.le
      nlinarith
    refine (e1.comp a).congr' ?_
    filter_upwards [self_mem_nhdsWithin] with l hl
    have hl : 0 < l := hl
    have := kp l hl
    have p := em1 (show 0 < h * c / (l * k * T) by positivity)
    rw [razmerje hh hc hk hT hl]
    simp only [Function.comp]
    generalize klas c k T l = K at *
    generalize rexp (h * c / (l * k * T)) - 1 = E at *
    field_simp
  · have q := (g5_inf.comp a).const_mul (2 * π * (k * T) ^ 5 / (h ^ 4 * c ^ 3))
    rw [mul_zero] at q
    refine q.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with l hl
    rw [planck_x hh hc hk hT hl]; rfl
  · have q : Tendsto (fun x : ℝ => 2 * π * c * k * T * (x⁻¹) ^ 4) (𝓝[>] 0) atTop :=
      ((tendsto_pow_atTop (by norm_num)).comp tendsto_inv_nhdsGT_zero).const_mul_atTop (by positivity)
    refine q.congr fun x => ?_
    simp [klas, div_eq_mul_inv]
example := zlom 1 1 1 1 one_pos one_pos one_pos one_pos
/-- Če je J(λ) tok do valovne dolžine λ (brez začetnega skoka, v meji j), je ploščina pod njegovim odvodom j.
trditev: UNI-ULFKKT-FIZ/sevanje#spektralna-ploscina
besedilo: »ploščina pod grafom $j_\lambda(\lambda)$ je ves $j$.« -/
theorem spektralna_ploscina (J jl : ℝ → ℝ) (j : ℝ) (h0 : J 0 = 0) (hc : ContinuousWithinAt J (Ici 0) 0) (hd : ∀ l ∈ Ioi (0 : ℝ), HasDerivAt J (jl l) l) (hp : ∀ l ∈ Ioi (0 : ℝ), 0 ≤ jl l)
    (hj : Tendsto J atTop (𝓝 j)) : ∫ l in Ioi (0 : ℝ), jl l = j := by
  rw [integral_Ioi_of_hasDerivAt_of_nonneg hc hd hp hj, h0, sub_zero]
/-- pomozno -/
theorem spektralna_je : (∀ l ∈ Ioi (0 : ℝ), HasDerivAt (fun x : ℝ => 1 - rexp (-x)) (rexp (-l)) l) ∧ Tendsto (fun x : ℝ => 1 - rexp (-x)) atTop (𝓝 1) := by
  constructor
  · intro l _
    exact (((hasDerivAt_neg l).exp).const_sub 1).congr_deriv (by ring)
  · simpa using (Real.tendsto_exp_neg_atTop_nhds_zero).const_sub 1
example := spektralna_ploscina (fun x => 1 - rexp (-x)) (fun x => rexp (-x)) 1 (by simp) (by fun_prop) spektralna_je.1 (fun l _ => (Real.exp_pos _).le) spektralna_je.2

/-! ## Korak 3: Kirchhoff -/
/-- Kirchhoffov zakon za vsako valovno dolžino: filter prepušča poljuben pas [p, q]; drugi zakon termodinamike prepove, da bi se telo v enako topli votlini zaradi razlike vpitega in izsevanega toka segrevalo ali hladilo.
trditev: UNI-ULFKKT-FIZ/sevanje#kirchhoff
besedilo: »$$\varepsilon_\lambda = a_\lambda$$« -/
theorem kirchhoff (ε a j : ℝ → ℝ) (cε : ContinuousOn ε (Ioi 0)) (ca : ContinuousOn a (Ioi 0)) (cj : ContinuousOn j (Ioi 0)) (hj : ∀ l, 0 < l → 0 < j l)
    (drugi : ∀ p q, 0 < p → p < q → ¬ (∫ l in p..q, ε l * j l) < (∫ l in p..q, a l * j l) ∧ ¬ (∫ l in p..q, a l * j l) < (∫ l in p..q, ε l * j l)) :
    ∀ l, 0 < l → ε l = a l := by
  intro l hl
  have key : ∀ f : ℝ → ℝ, ContinuousOn f (Ioi 0) → HasDerivAt (fun q => ∫ x in (l / 2)..q, f x) (f l) l := by
    intro f cf
    have o : Ioi (0 : ℝ) ∈ 𝓝 l := Ioi_mem_nhds hl
    refine intervalIntegral.integral_hasDerivAt_right ?_ (cf.stronglyMeasurableAtFilter isOpen_Ioi l hl) (cf.continuousAt o)
    refine (cf.mono ?_).intervalIntegrable
    intro x hx
    rw [uIcc_of_le (by linarith)] at hx
    exact lt_of_lt_of_le (by linarith) hx.1
  have d1 := key _ (cε.mul cj)
  have d2 := key _ (ca.mul cj)
  have e : (fun q => ∫ x in (l / 2)..q, ε x * j x) =ᶠ[𝓝 l] fun q => ∫ x in (l / 2)..q, a x * j x := by
    filter_upwards [Ioi_mem_nhds (show l / 2 < l by linarith)] with q hq
    have := drugi (l / 2) q (by linarith) hq
    exact le_antisymm (not_lt.1 this.2) (not_lt.1 this.1)
  exact mul_right_cancel₀ (hj l hl).ne' ((d2.congr_of_eventuallyEq e).unique d1).symm
example := kirchhoff (fun l => 1 / (1 + l ^ 2)) (fun l => 1 / (1 + l ^ 2)) (fun _ => 2) (by fun_prop (disch := intros; positivity)) (by fun_prop (disch := intros; positivity)) (by fun_prop) (by intros; norm_num)
  (by intro p q _ _; exact ⟨lt_irrefl _, lt_irrefl _⟩)
/-- Predznak presežka vpitega toka: pri ε < a se telo segreva, pri ε > a hladi; drugi zakon prepove oboje, zato ostane natanko ε = a.
trditev: UNI-ULFKKT-FIZ/sevanje#kirchhoff-dokaz
besedilo: »Vpije $a j_\mathrm{č}$, izseva $\varepsilon j_\mathrm{č}$. Če bi bilo $\varepsilon < a$, bi se telo segrevalo na račun enako toplih sten, kar prepoveduje drugi zakon termodinamike; če bi bilo $\varepsilon > a$, bi se samo od sebe hladilo. Zato je $\varepsilon = a$.« -/
theorem kirchhoff_dokaz (ε a jc : ℝ) (hj : 0 < jc) : (ε < a ↔ 0 < a * jc - ε * jc) ∧ (a < ε ↔ a * jc - ε * jc < 0) ∧ (¬ 0 < a * jc - ε * jc ∧ ¬ a * jc - ε * jc < 0 ↔ ε = a) := by
  have p : ε < a ↔ 0 < a * jc - ε * jc := by rw [sub_pos, mul_lt_mul_iff_left₀ hj]
  have q : a < ε ↔ a * jc - ε * jc < 0 := by rw [sub_neg, mul_lt_mul_iff_left₀ hj]
  refine ⟨p, q, ?_⟩
  rw [← p, ← q, not_lt, not_lt]
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩
example := kirchhoff_dokaz 0.3 0.5 2 (by norm_num)
/-- Telo s spektralno absorptivnostjo a ≤ 1 in ε = a pri nobeni valovni dolžini ne seva močneje od črnega; enako velja za celotni tok telesa z emisivnostjo ε.
trditev: UNI-ULFKKT-FIZ/sevanje#najvec-crno
besedilo: »nobeno telo s toplotnim sevanjem ne seva močneje od črnega z enako temperaturo.« -/
theorem najvec_crno (h c k T : ℝ) (ε a : ℝ → ℝ) (ε₀ a₀ : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (ha : ∀ l, a l ≤ 1) (e : ∀ l, 0 < l → ε l = a l) (ha₀ : a₀ ≤ 1) (e₀ : ε₀ = a₀) :
    (∀ l, 0 < l → ε l * planck h c k T l ≤ planck h c k T l) ∧ ε₀ * tok h c k T ≤ tok h c k T := by
  refine ⟨fun l hl => ?_, ?_⟩
  · rw [e l hl]; exact mul_le_of_le_one_left (planck_poz hh hc hk hT hl).le (ha l)
  · rw [e₀, tok, stefan hh hc hk hT]
    exact mul_le_of_le_one_left (mul_nonneg (sig_poz hh hc hk).le (by positivity)) ha₀
example := najvec_crno 1 1 1 2 (fun l => 1 / (1 + l ^ 2)) (fun l => 1 / (1 + l ^ 2)) 0.8 0.8 one_pos one_pos one_pos two_pos (fun l => by rw [div_le_one (by positivity)]; nlinarith [sq_nonneg l]) (fun _ _ => rfl) (by norm_num) rfl

/-! ## Korak 4: Stefanov zakon -/
/-- Obrazec za črno telo.
trditev: UNI-ULFKKT-FIZ/sevanje#stefan-obrazec
besedilo: »$$j = \sigma T^4$$« -/
theorem stefan_obrazec (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : tok h c k T = sig h c k * T ^ 4 := stefan hh hc hk hT
example := stefan_obrazec 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Številska vrednost konstante iz Planckovega zakona s točnimi h, c, k.
trditev: UNI-ULFKKT-FIZ/sevanje#stefanova-konstanta
besedilo: »$\sigma = 5{,}67 \cdot 10^{-8}\,\mathrm{W/(m^2\,K^4)}$ **Stefanova konstanta**« -/
theorem stefanova_konstanta : |sig hS cS kS - 5.67 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) := sig_si.trans (by norm_num)
/-- Telo, ki na vsaki enoti površine in pri vsaki valovni dolžini izseva delež ε toka črnega telesa.
trditev: UNI-ULFKKT-FIZ/sevanje#seva-telo
besedilo: »P = \varepsilon\sigma S T^4« -/
theorem seva_telo (h c k T ε S P : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hP : P = S * ∫ l in Ioi (0 : ℝ), ε * planck h c k T l) : P = ε * sig h c k * S * T ^ 4 := by
  rw [hP, integral_const_mul, stefan hh hc hk hT]; ring
example := seva_telo 1 1 1 2 0.5 3 _ one_pos one_pos one_pos two_pos rfl
/-- Dvojna absolutna temperatura.
trditev: UNI-ULFKKT-FIZ/sevanje#sestnajstkrat
besedilo: »dvojna temperatura v kelvinih da $2^4 = 16$-krat večji tok.« -/
theorem sestnajstkrat (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : tok h c k (2 * T) = 2 ^ 4 * tok h c k T ∧ (2 : ℝ) ^ 4 = 16 := by
  rw [tok, tok, stefan hh hc hk (by positivity), stefan hh hc hk hT]
  exact ⟨by ring, by norm_num⟩
example := sestnajstkrat 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Na telo pada tok črnega telesa s temperaturo sten; vpije delež a = ε. Neto oddana moč je izsevana minus vpita.
trditev: UNI-ULFKKT-FIZ/sevanje#neto-razlika
besedilo: »Nanj pada tok $\sigma T_o^4$, vpije ga delež $a = \varepsilon$. **Neto oddana moč** je razlika:« -/
theorem neto_razlika (h c k T To ε a S P : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hTo : 0 < To) (ha : a = ε) (hP : P = S * (ε * tok h c k T) - S * (a * tok h c k To)) :
    tok h c k To = sig h c k * To ^ 4 ∧ P = ε * sig h c k * S * T ^ 4 - ε * sig h c k * S * To ^ 4 := by
  rw [hP, ha, tok, tok, stefan hh hc hk hT, stefan hh hc hk hTo]
  exact ⟨rfl, by ring⟩
example := neto_razlika 1 1 1 3 2 0.5 0.5 3 _ one_pos one_pos one_pos three_pos two_pos rfl rfl
/-- Obrazec za neto moč; pozitivna je natanko, ko je telo toplejše od sten.
trditev: UNI-ULFKKT-FIZ/sevanje#neto
besedilo: »P_\mathrm{neto} = \varepsilon\sigma S\,(T^4 - T_o^4)« -/
theorem neto (h c k T To ε a S P : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hTo : 0 < To) (hε : 0 < ε) (hS : 0 < S) (ha : a = ε)
    (hP : P = S * (ε * tok h c k T) - S * (a * tok h c k To)) : P = ε * sig h c k * S * (T ^ 4 - To ^ 4) ∧ (0 < P ↔ To < T) := by
  have e : P = ε * sig h c k * S * (T ^ 4 - To ^ 4) := by rw [(neto_razlika h c k T To ε a S P hh hc hk hT hTo ha hP).2]; ring
  have := sig_poz hh hc hk
  refine ⟨e, ?_⟩
  rw [e, mul_pos_iff_of_pos_left (by positivity), sub_pos, pow_lt_pow_iff_left₀ hTo.le hT.le (by norm_num)]
example := neto 1 1 1 3 2 0.5 0.5 3 _ one_pos one_pos one_pos three_pos two_pos (by norm_num) three_pos rfl rfl
/-- Razstavitev.
trditev: UNI-ULFKKT-FIZ/sevanje#razstavitev
besedilo: »$T^4 - T_o^4 = (T^2 + T_o^2)(T + T_o)(T - T_o)$« -/
theorem razstavitev (T To : ℝ) : T ^ 4 - To ^ 4 = (T ^ 2 + To ^ 2) * (T + To) * (T - To) := by ring
/-- Približek s povprečno temperaturo in njegova natančna relativna napaka: ((T − T_o)/(T + T_o))².
trditev: UNI-ULFKKT-FIZ/sevanje#priblizek
besedilo: »$$P_\mathrm{neto} \approx 4\varepsilon\sigma S\bar T^3\,(T - T_o)$$« -/
theorem priblizek (ε σ S T To M : ℝ) (hT : 0 < T) (hTo : 0 < To) (hM : M = (T + To) / 2) :
    ε * σ * S * (T ^ 4 - To ^ 4) = 4 * ε * σ * S * M ^ 3 * (T - To) * (1 + ((T - To) / (T + To)) ^ 2) := by
  rw [hM]; field_simp; ring
example := priblizek 0.98 2 1.5 306 295 300.5 (by norm_num) (by norm_num) (by norm_num)
/-- Telo s temperaturo sten.
trditev: UNI-ULFKKT-FIZ/sevanje#ravnovesje-sten
besedilo: »Še vedno seva, $\varepsilon\sigma ST^4$, a toliko tudi prejme. Neto tok je nič.« -/
theorem ravnovesje_sten (ε σ S T To : ℝ) (hε : 0 < ε) (hσ : 0 < σ) (hS : 0 < S) (hT : 0 < T) (e : T = To) : 0 < ε * σ * S * T ^ 4 ∧ ε * σ * S * T ^ 4 = ε * σ * S * To ^ 4 ∧ ε * σ * S * (T ^ 4 - To ^ 4) = 0 := by
  subst e; exact ⟨by positivity, rfl, by ring⟩
example := ravnovesje_sten 0.9 2 3 300 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Korak 5: Wienov zakon -/
/-- Hladnejše črno telo.
trditev: UNI-ULFKKT-FIZ/sevanje#hladnejse
besedilo: »Hladnejše telo ne seva samo manj, temveč tudi pri daljših valovih.« -/
theorem hladnejse (h c k T T' l l' : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hTT : T < T') (w : Vrh (planck h c k T) l) (w' : Vrh (planck h c k T') l') : tok h c k T < tok h c k T' ∧ l' < l := by
  have hT' := hT.trans hTT
  have := sig_poz hh hc hk
  obtain ⟨a, b⟩ := (wien hh hc hk hT).1 w
  obtain ⟨a', b'⟩ := (wien hh hc hk hT').1 w'
  refine ⟨?_, ?_⟩
  · rw [tok, tok, stefan hh hc hk hT, stefan hh hc hk hT']; gcongr
  · rw [← b'] at b
    by_contra q
    push Not at q
    have : l * T < l' * T' := by nlinarith
    linarith
example := hladnejse 1 1 1 2 3 _ _ one_pos one_pos one_pos two_pos (by norm_num) (wien_je one_pos one_pos one_pos two_pos) (wien_je one_pos one_pos one_pos three_pos)
/-- Wienov zakon: obstaja konstanta K, da je vrh pri temperaturi T natanko pri K/T.
trditev: UNI-ULFKKT-FIZ/sevanje#wienov-zakon
besedilo: »Valovna dolžina $\lambda_\mathrm{m}$, pri kateri je spektralna gostota $j_\lambda$ črnega telesa največja, je obratno sorazmerna z absolutno temperaturo:« -/
theorem wienov_zakon (h c k : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) : ∃ K, 0 < K ∧ ∀ T l, 0 < T → (Vrh (planck h c k T) l ↔ l = K / T) := by
  have := xm_l.1
  refine ⟨h * c / (xm * k), by positivity, fun T l hT => ?_⟩
  rw [wien hh hc hk hT, eq_div_iff hT.ne']
  refine ⟨fun q => q.2, fun q => ⟨?_, q⟩⟩
  have p : 0 < l * T := by rw [q]; positivity
  exact pos_of_mul_pos_left p hT.le
example := wienov_zakon 1 1 1 one_pos one_pos one_pos
/-- Zmnožek je pri vsaki temperaturi isti.
trditev: UNI-ULFKKT-FIZ/sevanje#wien-obrazec
besedilo: »$$\lambda_\mathrm{m} T = k_\mathrm{W}$$« -/
theorem wien_obrazec (h c k T l T' l' : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hT' : 0 < T') (w : Vrh (planck h c k T) l) (w' : Vrh (planck h c k T') l') :
    l * T = h * c / (xm * k) ∧ l * T = l' * T' := by
  have a := ((wien hh hc hk hT).1 w).2
  exact ⟨a, a.trans ((wien hh hc hk hT').1 w').2.symm⟩
example := wien_obrazec 1 1 1 2 _ 3 _ one_pos one_pos one_pos two_pos three_pos (wien_je one_pos one_pos one_pos two_pos) (wien_je one_pos one_pos one_pos three_pos)
/-- Wienova konstanta iz Planckovega zakona s točnimi h, c, k, v m K in μm K.
trditev: UNI-ULFKKT-FIZ/sevanje#wienova-konstanta
besedilo: »**Wienova konstanta** je $k_\mathrm{W} = 2{,}898 \cdot 10^{-3}\,\mathrm{m\,K} = 2898\,\mu\mathrm{m\,K}$.« -/
theorem wienova_konstanta : (∀ T l, 0 < T → Vrh (planck hS cS kS T) l → |l * T - 2.898 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ)) ∧ (2.898 * 10 ^ (-3 : ℤ) : ℝ) / 10 ^ (-6 : ℤ) = 2898 := by
  refine ⟨fun T l hT w => ?_, by norm_num⟩
  rw [((wien si.1 si.2.1 si.2.2.1 hT).1 w).2]; exact kw_si
example := wienova_konstanta.1 300 _ (by norm_num) (wien_je si.1 si.2.1 si.2.2.1 (by norm_num))
/-- Zmnožek v mikrometrih in kelvinih.
trditev: UNI-ULFKKT-FIZ/sevanje#wien-mikrometri
besedilo: »$$\lambda_\mathrm{m}T = 2898\,\mu\mathrm{m\,K}$$« -/
theorem wien_mikrometri (T l : ℝ) (hT : 0 < T) (w : Vrh (planck hS cS kS T) l) : |l / 10 ^ (-6 : ℤ) * T - 2898| < 0.5 := by
  have := wienova_konstanta.1 T l hT w
  rw [abs_lt] at *
  norm_num at this ⊢
  constructor <;> linarith
example := wien_mikrometri 300 _ (by norm_num) (wien_je si.1 si.2.1 si.2.2.1 (by norm_num))
/-- pomozno -/
theorem vrh_l {l T : ℝ} (hT : 0 < T) (w : l * T = 2898) : l = 2898 / T := by rw [← w]; field_simp
/-- Tabela, koža.
trditev: UNI-ULFKKT-FIZ/sevanje#tabela-koza
besedilo: »| koža | $306$ | $9{,}5\,\mu\mathrm{m}$ |« -/
theorem tabela_koza (l T : ℝ) (hT : T = 306) (w : l * T = 2898) : |l - 9.5| < 0.05 := by
  rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := tabela_koza (2898 / 306) 306 rfl (by norm_num)
/-- Tabela, jeklo.
trditev: UNI-ULFKKT-FIZ/sevanje#tabela-jeklo
besedilo: »| žareče jeklo | $1000$ | $2{,}9\,\mu\mathrm{m}$ |« -/
theorem tabela_jeklo (l T : ℝ) (hT : T = 1000) (w : l * T = 2898) : |l - 2.9| < 0.05 := by
  rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := tabela_jeklo (2898 / 1000) 1000 rfl (by norm_num)
/-- Tabela, nitka.
trditev: UNI-ULFKKT-FIZ/sevanje#tabela-nitka
besedilo: »| nitka žarnice | $3000$ | $0{,}97\,\mu\mathrm{m}$ |« -/
theorem tabela_nitka (l T : ℝ) (hT : T = 3000) (w : l * T = 2898) : |l - 0.97| < 0.005 := by
  rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := tabela_nitka (2898 / 3000) 3000 rfl (by norm_num)
/-- Tabela, Sonce.
trditev: UNI-ULFKKT-FIZ/sevanje#tabela-sonce
besedilo: »| površina Sonca | $5770$ | $0{,}50\,\mu\mathrm{m}$ |« -/
theorem tabela_sonce (l T : ℝ) (hT : T = 5770) (w : l * T = 2898) : |l - 0.50| < 0.005 := by
  rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := tabela_sonce (2898 / 5770) 5770 rfl (by norm_num)

/-! ## Korak 6: Planckov zakon -/
/-- Stefanov in Wienov zakon sledita iz Planckove krivulje.
trditev: UNI-ULFKKT-FIZ/sevanje#posledici
besedilo: »Oba zakona sta posledici ene krivulje.« -/
theorem posledici (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    ∫ l in Ioi (0 : ℝ), planck h c k T l = sig h c k * T ^ 4 ∧ ∀ l, Vrh (planck h c k T) l ↔ 0 < l ∧ l * T = h * c / (xm * k) := ⟨stefan hh hc hk hT, fun _ => wien hh hc hk hT⟩
example := posledici 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Planckov zakon iz obrokov: nihanje s frekvenco ν = c/λ prejema energijo le v obrokih hν (uteži e^(−nhν/kT)). Klasična gostota je 2πc/λ⁴ · kT; če kT zamenja povprečna energija v obrokih, nastane Planckova.
trditev: UNI-ULFKKT-FIZ/sevanje#planck-obroki
besedilo: »$$j_\lambda = \frac{2\pi hc^2}{\lambda^5}\cdot\frac{1}{e^{hc/(\lambda kT)} - 1}$$« -/
theorem planck_obroki (h c k T lam : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) :
    klas c k T lam = 2 * π * c / lam ^ 4 * (k * T) ∧ planck h c k T lam = 2 * π * c / lam ^ 4 * povprecje (h * (c / lam)) (k * T) := by
  refine ⟨by unfold klas; ring, ?_⟩
  set W := h * (c / lam) with hW
  have W0 : 0 < W := by positivity
  have x0 : 0 < W / (k * T) := by positivity
  set r := rexp (-(W / (k * T))) with hr
  have r0 : 0 < r := Real.exp_pos _
  have r1 : r < 1 := by rw [hr, Real.exp_lt_one_iff]; linarith
  have e : ∀ n : ℕ, rexp (-(n * W / (k * T))) = r ^ n := fun n => by rw [hr, ← Real.exp_nat_mul]; congr 1; ring
  have s : povprecje W (k * T) = W * (1 / (rexp (W / (k * T)) - 1)) := by
    unfold povprecje
    simp only [e]
    have a : ∑' n : ℕ, (n : ℝ) * W * r ^ n = W * (r / (1 - r) ^ 2) := by
      rw [← tsum_coe_mul_geometric_of_norm_lt_one (r := r) (by rw [Real.norm_of_nonneg r0.le]; exact r1), ← tsum_mul_left]
      exact tsum_congr fun n => by ring
    rw [a, tsum_geometric_of_lt_one r0.le r1]
    have q : rexp (W / (k * T)) = 1 / r := by rw [hr, Real.exp_neg]; simp
    have p : 0 < 1 - r := by linarith
    have p' : 1 / r - 1 = (1 - r) / r := by field_simp
    rw [q, p']; field_simp
  have z : W / (k * T) = h * c / (lam * k * T) := by rw [hW]; field_simp
  rw [s, z, planck, hW]
  have := em1 (show 0 < h * c / (lam * k * T) by positivity)
  field_simp
example := planck_obroki 1 1 1 2 3 one_pos one_pos one_pos two_pos three_pos
/-- Pri višji temperaturi je vrh pri krajši valovni dolžini, krivulja pa višja pri vsaki λ.
trditev: UNI-ULFKKT-FIZ/sevanje#visja-krivulja
besedilo: »vrh se pomika v levo in krivulja se povsod dvigne, tudi pri dolgih valovih.« -/
theorem visja_krivulja (h c k T T' l l' : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hTT : T < T') (w : Vrh (planck h c k T) l) (w' : Vrh (planck h c k T') l') :
    l' < l ∧ ∀ x, 0 < x → planck h c k T x < planck h c k T' x := by
  refine ⟨(hladnejse h c k T T' l l' hh hc hk hT hTT w w').2, fun x hx => ?_⟩
  have hT' := hT.trans hTT
  have := em1 (show 0 < h * c / (x * k * T') by positivity)
  unfold planck
  gcongr
example := visja_krivulja 1 1 1 2 3 _ _ one_pos one_pos one_pos two_pos (by norm_num) (wien_je one_pos one_pos one_pos two_pos) (wien_je one_pos one_pos one_pos three_pos)
/-- Energija fotona je vsaj N-krat kT natanko, ko je λ vsaj N-krat krajša od hc/(kT) (za vsak N).
trditev: UNI-ULFKKT-FIZ/sevanje#drag-foton
besedilo: »Pri $\lambda \ll hc/(kT)$ je en foton veliko dražji od povprečne toplotne energije $kT$.« -/
theorem drag_foton (h c k T lam N : ℝ) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) (hN : 0 < N) : lam ≤ h * c / (k * T) / N ↔ N * (k * T) ≤ h * c / lam := by
  rw [le_div_iff₀ hN, le_div_iff₀ (by positivity), le_div_iff₀ hl]
  constructor <;> intro q <;> linarith
example := drag_foton 6 5 1 2 0.1 100 one_pos two_pos (by norm_num) (by norm_num)
/-- Zamenjava spremenljivke x = hc/(λkT) in njen diferencial (absolutna vrednost odvoda λ po x).
trditev: UNI-ULFKKT-FIZ/sevanje#zamenjava-x
besedilo: »Potem je $\lambda = \dfrac{hc}{xkT}$ in $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$« -/
theorem zamenjava_x (h c k T lam x : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) (hx : 0 < x) :
    (x = h * c / (lam * k * T) ↔ lam = h * c / (x * k * T)) ∧ HasDerivAt (fun x => h * c / (x * k * T)) (-(h * c / (k * T) * (1 / x ^ 2))) x ∧ |-(h * c / (k * T) * (1 / x ^ 2))| = h * c / (k * T) * (1 / x ^ 2) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
    constructor <;> intro q <;> linarith
  · have := (hasDerivAt_inv hx.ne').const_mul (h * c / (k * T))
    refine (this.congr_deriv (by ring)).congr_of_eventuallyEq (Eventually.of_forall fun y => ?_)
    simp only; rw [mul_assoc, mul_comm y, ← div_div, div_eq_mul_inv _ y]
  · rw [abs_neg, abs_of_pos (by positivity)]
example := zamenjava_x 1 1 1 2 3 4 one_pos one_pos one_pos two_pos three_pos (by norm_num)
/-- Ploščina po zamenjavi.
trditev: UNI-ULFKKT-FIZ/sevanje#ploscina-x
besedilo: »$$j = \frac{2\pi k^4T^4}{h^3c^2}\int_0^\infty \frac{x^3}{e^x - 1}\,\mathrm{d}x$$« -/
theorem ploscina_x (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : tok h c k T = 2 * π * k ^ 4 * T ^ 4 / (h ^ 3 * c ^ 2) * ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) := by
  rw [tok, zamenjava hh hc hk hT]; congr 1; field_simp
example := ploscina_x 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Vrednost integrala (dokazana, ne privzeta).
trditev: UNI-ULFKKT-FIZ/sevanje#bosejev-integral
besedilo: »Integral je samo število, $\pi^4/15$« -/
theorem bosejev_integral : ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) = π ^ 4 / 15 := bose
/-- Konstanta Stefanovega zakona je s Planckovim enolično določena.
trditev: UNI-ULFKKT-FIZ/sevanje#sigma-obrazec
besedilo: »$$\sigma = \frac{2\pi^5k^4}{15h^3c^2}$$« -/
theorem sigma_obrazec (h c k σ : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) : (∀ T, 0 < T → tok h c k T = σ * T ^ 4) ↔ σ = 2 * π ^ 5 * k ^ 4 / (15 * h ^ 3 * c ^ 2) := by
  constructor
  · intro q
    have := q 1 one_pos
    rw [tok, stefan hh hc hk one_pos] at this
    simpa [sig] using this.symm
  · rintro rfl T hT; exact stefan hh hc hk hT
example := sigma_obrazec 1 1 1 _ one_pos one_pos one_pos |>.2 rfl
/-- Pri stalni T je razmerje med j_λ in x⁵/(eˣ − 1) isto za vse λ.
trditev: UNI-ULFKKT-FIZ/sevanje#wien-sorazmerje
besedilo: »Z isto spremenljivko je $j_\lambda$ pri stalni $T$ sorazmeren z $\dfrac{x^5}{e^x - 1}$.« -/
theorem wien_sorazmerje (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) : ∃ C, 0 < C ∧ ∀ lam x, 0 < lam → x = h * c / (lam * k * T) → planck h c k T lam = C * (x ^ 5 / (rexp x - 1)) :=
  ⟨2 * π * (k * T) ^ 5 / (h ^ 4 * c ^ 3), by positivity, fun lam x hl e => by rw [e]; exact planck_x hh hc hk hT hl⟩
example := wien_sorazmerje 1 1 1 2 one_pos one_pos one_pos two_pos
/-- pomozno -/
theorem odvod_nic {x : ℝ} (hx : 0 < x) : (deriv (fun x : ℝ => x ^ 5 / (rexp x - 1)) x = 0 ↔ x = 5 * (1 - rexp (-x))) ∧ (5 * (rexp x - 1) = x * rexp x ↔ x = 5 * (1 - rexp (-x))) := by
  have p := em1 hx
  have := (odvod_g 4 hx).deriv
  norm_num at this
  have q : rexp x * rexp (-x) = 1 := by rw [← Real.exp_add]; simp
  constructor
  · rw [this, div_eq_zero_iff, or_iff_left (by positivity), mul_eq_zero, or_iff_right (by positivity)]
    constructor <;> intro z <;> linarith
  · constructor
    · intro z
      have w : rexp x * x = rexp x * (5 * (1 - rexp (-x))) := by linear_combination -z + 5 * q
      exact mul_left_cancel₀ (Real.exp_pos x).ne' w
    · intro z
      linear_combination -(rexp x) * z + 5 * q
/-- Odvod funkcije x⁵/(eˣ − 1) je pri x > 0 nič natanko v rešitvah te enačbe.
trditev: UNI-ULFKKT-FIZ/sevanje#enacba-vrha
besedilo: »$$x = 5\left(1 - e^{-x}\right)$$« -/
theorem enacba_vrha (x : ℝ) (hx : 0 < x) : deriv (fun x : ℝ => x ^ 5 / (rexp x - 1)) x = 0 ↔ x = 5 * (1 - rexp (-x)) := (odvod_nic hx).1
example := enacba_vrha 2 two_pos
/-- Enačba sama: poleg 0 ima natanko eno realno rešitev.
trditev: UNI-ULFKKT-FIZ/sevanje#enacba-resitvi
besedilo: »$$x = 5\left(1 - e^{-x}\right)$$« -/
theorem enacba_resitvi (x : ℝ) : x = 5 * (1 - rexp (-x)) ↔ x = 0 ∨ x = xm := by
  constructor
  · intro e
    rcases lt_trichotomy x 0 with h | h | h
    · have := Real.add_one_lt_exp (show -x ≠ 0 by linarith)
      linarith
    · exact Or.inl h
    · exact Or.inr (koren_en 4 h xm_l.1 (by norm_num; linarith) xm_g)
  · rintro (rfl | rfl)
    · simp
    · exact xm_l.2.1
/-- Neničelna rešitev in stalni zmnožek.
trditev: UNI-ULFKKT-FIZ/sevanje#xm-vrednost
besedilo: »Neničelna rešitev je $x_\mathrm{m} \approx 4{,}965$. Ker je $x_\mathrm{m}$ isto število pri vsaki temperaturi, je $\lambda_\mathrm{m}T = \dfrac{hc}{x_\mathrm{m}k}$ stalen.« -/
theorem xm_vrednost (h c k T lam x : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hx : x ≠ 0) (e : x = 5 * (1 - rexp (-x))) (w : Vrh (planck h c k T) lam) :
    |x - 4.965| < 0.0005 ∧ lam * T = h * c / (x * k) := by
  have z := ((enacba_resitvi x).1 e).resolve_left hx
  obtain ⟨-, -, a, b⟩ := xm_l
  rw [z]
  exact ⟨abs_lt.2 ⟨by linarith, by linarith⟩, ((wien hh hc hk hT).1 w).2⟩
example := xm_vrednost 1 1 1 2 _ xm one_pos one_pos one_pos two_pos xm_l.1.ne' xm_l.2.1 (wien_je one_pos one_pos one_pos two_pos)

/-! ## Primer 1 -/
/-- Obrazca: lega vrha iz Wienovega zakona, moč iz Stefanovega za sivo telo.
trditev: UNI-ULFKKT-FIZ/sevanje#primer1-obrazca
besedilo: »$\lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$, $\quad P = \varepsilon\sigma S T^4$« -/
theorem primer1_obrazca (h c k T l ε S P : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (w : Vrh (planck h c k T) l) (hP : P = S * (ε * tok h c k T)) :
    l = h * c / (xm * k) / T ∧ P = ε * sig h c k * S * T ^ 4 := by
  refine ⟨by rw [eq_div_iff hT.ne']; exact ((wien hh hc hk hT).1 w).2, ?_⟩
  rw [hP, tok, stefan hh hc hk hT]; ring
example := primer1_obrazca 1 1 1 2 _ 0.5 3 _ one_pos one_pos one_pos two_pos (wien_je one_pos one_pos one_pos two_pos) rfl
/-- Pretvorba; s stopinjami Celzija bi bil tok več kot 19-krat premajhen.
trditev: UNI-ULFKKT-FIZ/sevanje#primer1-kelvini
besedilo: »$T = 250 + 273 = 523\,\mathrm{K}$.« -/
theorem primer1_kelvini : kelvin 250 = 523 ∧ 19 * (sigK * 250 ^ 4) < sigK * kelvin 250 ^ 4 := by unfold kelvin sigK; norm_num
/-- Vrh spektra stene.
trditev: UNI-ULFKKT-FIZ/sevanje#primer1-vrh
besedilo: »$\lambda_\mathrm{m} = 2898/523\,\mu\mathrm{m} \approx 5{,}54\,\mu\mathrm{m}$, srednje infrardeče območje« -/
theorem primer1_vrh (l T : ℝ) (hT : T = kelvin 250) (w : l * T = 2898) : l = 2898 / 523 ∧ |l - 5.54| < 0.005 ∧ 3 < l ∧ l < 50 := by
  unfold kelvin at hT; norm_num at hT; rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := primer1_vrh (2898 / 523) (kelvin 250) rfl (by unfold kelvin; norm_num)
/-- Gostota toka črnega telesa pri temperaturi stene.
trditev: UNI-ULFKKT-FIZ/sevanje#primer1-tok
besedilo: »$$\begin{aligned}\sigma T^4 &= 5{,}67 \cdot 10^{-8} \cdot 523^4\,\mathrm{W/m^2} \\ &\approx 4242\,\mathrm{W/m^2}\end{aligned}$$« -/
theorem primer1_tok (T j : ℝ) (hT : T = kelvin 250) (hj : j = sigK * T ^ 4) : j = 5.67 * 10 ^ (-8 : ℤ) * 523 ^ 4 ∧ |j - 4242| < 0.5 := by
  unfold kelvin at hT; norm_num at hT; rw [hj, hT, abs_lt]; unfold sigK; norm_num
example := primer1_tok (kelvin 250) _ rfl rfl
/-- Moč stene, z zaokroženim tokom in brez zaokrožitve.
trditev: UNI-ULFKKT-FIZ/sevanje#primer1-moc
besedilo: »$$\begin{aligned}P &= 0{,}90 \cdot 0{,}50 \cdot 4242\,\mathrm{W} \\ &\approx 1909\,\mathrm{W}\end{aligned}$$« -/
theorem primer1_moc (T P : ℝ) (hT : T = kelvin 250) (hP : P = 0.90 * sigK * 0.50 * T ^ 4) : |P - 1909| < 0.5 ∧ |0.90 * 0.50 * 4242 - (1909 : ℝ)| < 0.5 := by
  unfold kelvin at hT; norm_num at hT; rw [hP, hT, abs_lt, abs_lt]; unfold sigK; norm_num
example := primer1_moc (kelvin 250) _ rfl rfl

/-! ## Primer 2 -/
/-- Pretvorba obeh temperatur.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-kelvini
besedilo: »$T = 306\,\mathrm{K}$, $T_o = 295\,\mathrm{K}$.« -/
theorem primer2_kelvini : kelvin 33 = 306 ∧ kelvin 22 = 295 := by unfold kelvin; norm_num
/-- Izsevana moč.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-izsevana
besedilo: »$$\begin{aligned}P &= 0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 306^4\,\mathrm{W} \\ &\approx 731\,\mathrm{W}\end{aligned}$$« -/
theorem primer2_izsevana (T P : ℝ) (hT : T = kelvin 33) (hP : P = 0.98 * sigK * 1.5 * T ^ 4) : P = 0.98 * (5.67 * 10 ^ (-8 : ℤ)) * 1.5 * 306 ^ 4 ∧ |P - 731| < 0.5 := by
  unfold kelvin at hT; norm_num at hT; rw [hP, hT, abs_lt]; unfold sigK; norm_num
example := primer2_izsevana (kelvin 33) _ rfl rfl
/-- Prejeta moč.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-prejeta
besedilo: »$$\begin{aligned}&0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 295^4\,\mathrm{W} \\ &\quad \approx 631\,\mathrm{W}\end{aligned}$$« -/
theorem primer2_prejeta (To P : ℝ) (hT : To = kelvin 22) (hP : P = 0.98 * sigK * 1.5 * To ^ 4) : P = 0.98 * (5.67 * 10 ^ (-8 : ℤ)) * 1.5 * 295 ^ 4 ∧ |P - 631| < 0.5 := by
  unfold kelvin at hT; norm_num at hT; rw [hP, hT, abs_lt]; unfold sigK; norm_num
example := primer2_prejeta (kelvin 22) _ rfl rfl
/-- Neto moč: razlika zaokroženih moči, natančna razlika se od nje loči za manj kot 0,1 W.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-neto
besedilo: »$P_\mathrm{neto} = 730{,}8 - 631{,}2 = 99{,}6\,\mathrm{W}$, zaokroženo $100\,\mathrm{W}$.« -/
theorem primer2_neto (T To P Po Pn : ℝ) (hT : T = kelvin 33) (hTo : To = kelvin 22) (hP : P = 0.98 * sigK * 1.5 * T ^ 4) (hPo : Po = 0.98 * sigK * 1.5 * To ^ 4) (hn : Pn = 0.98 * sigK * 1.5 * (T ^ 4 - To ^ 4)) :
    |P - 730.8| < 0.05 ∧ |Po - 631.2| < 0.05 ∧ (730.8 : ℝ) - 631.2 = 99.6 ∧ |Pn - 99.6| < 0.1 ∧ |Pn - 100| < 0.5 := by
  unfold kelvin at hT hTo; norm_num at hT hTo; rw [hP, hPo, hn, hT, hTo, abs_lt, abs_lt, abs_lt, abs_lt]; unfold sigK; norm_num
example := primer2_neto (kelvin 33) (kelvin 22) _ _ _ rfl rfl rfl rfl rfl
/-- Kontrola s približkom.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-kontrola
besedilo: »$$\begin{aligned}&4 \cdot 0{,}98 \cdot 5{,}67 \cdot 10^{-8} \cdot 1{,}5 \cdot 300{,}5^3 \cdot 11\,\mathrm{W} \\ &\quad \approx 99{,}5\,\mathrm{W}\end{aligned}$$« -/
theorem primer2_kontrola (T To M : ℝ) (hT : T = kelvin 33) (hTo : To = kelvin 22) (hM : M = (T + To) / 2) : M = 300.5 ∧ T - To = 11 ∧
    4 * 0.98 * sigK * 1.5 * M ^ 3 * (T - To) = 4 * 0.98 * (5.67 * 10 ^ (-8 : ℤ)) * 1.5 * 300.5 ^ 3 * 11 ∧ |4 * 0.98 * sigK * 1.5 * M ^ 3 * (T - To) - 99.5| < 0.05 := by
  unfold kelvin at hT hTo; norm_num at hT hTo; rw [hT, hTo] at hM ⊢; norm_num at hM
  rw [hM, abs_lt]; unfold sigK; norm_num
example := primer2_kontrola (kelvin 33) (kelvin 22) _ rfl rfl rfl
/-- Vrstica kontrole s povprečno temperaturo.
trditev: UNI-ULFKKT-FIZ/sevanje#primer2-povprecje
besedilo: »Kontrola s približkom, kjer je $\bar T = 300{,}5\,\mathrm{K}$:« -/
theorem primer2_povprecje (T To : ℝ) (hT : T = kelvin 33) (hTo : To = kelvin 22) : (T + To) / 2 = 300.5 := by rw [hT, hTo]; unfold kelvin; norm_num
example := primer2_povprecje _ _ rfl rfl

/-! ## Primer 3 -/
/-- Moč P, ki zapusti Sonce, gre skozi kroglo s polmerom r (ohranitev energije); plošča v ravnovesju odda, kar vpije od Sonca in okolice.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-obrazca
besedilo: »$\sigma T_\odot^4 \cdot 4\pi R^2 = j_0 \cdot 4\pi r^2$, $\quad a j_\mathrm{s} = \varepsilon\sigma(T^4 - T_o^4)$« -/
theorem primer3_obrazca (σ Ts R r j₀ P a js ε T To : ℝ) (h1 : P = 4 * π * R ^ 2 * (σ * Ts ^ 4)) (h2 : P = 4 * π * r ^ 2 * j₀) (h3 : ε * (σ * T ^ 4) = a * js + ε * (σ * To ^ 4)) :
    σ * Ts ^ 4 * (4 * π * R ^ 2) = j₀ * (4 * π * r ^ 2) ∧ a * js = ε * σ * (T ^ 4 - To ^ 4) := ⟨by linarith, by linarith⟩
example := primer3_obrazca 2 1 1 1 2 _ 1 2 1 1 0 rfl (by ring) (by norm_num)
/-- Tok na površini Sonca.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-tok
besedilo: »$\sigma T_\odot^4 = j_0\,(r/R)^2$« -/
theorem primer3_tok (σ Ts R r j₀ : ℝ) (hR : 0 < R) : σ * Ts ^ 4 * (4 * π * R ^ 2) = j₀ * (4 * π * r ^ 2) ↔ σ * Ts ^ 4 = j₀ * (r / R) ^ 2 := by
  have := pi_pos
  rw [div_pow, mul_div_assoc', eq_div_iff (by positivity)]
  constructor
  · intro q; have : 4 * π * (σ * Ts ^ 4 * R ^ 2) = 4 * π * (j₀ * r ^ 2) := by linarith
    exact mul_left_cancel₀ (by positivity) this
  · intro q; linear_combination 4 * π * q
example := primer3_tok 1 2 3 4 5 three_pos
/-- Podatki Sonca, tok na površini.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-stevilo
besedilo: »$$\begin{aligned}&1361 \cdot \left(\dfrac{1{,}496 \cdot 10^{11}}{6{,}96 \cdot 10^8}\right)^2\,\mathrm{W/m^2} \\ &\quad \approx 6{,}29 \cdot 10^7\,\mathrm{W/m^2}\end{aligned}$$« -/
theorem primer3_stevilo (j : ℝ) (h : j * (4 * π * (6.96 * 10 ^ (8 : ℕ)) ^ 2) = 1361 * (4 * π * (1.496 * 10 ^ (11 : ℕ)) ^ 2)) :
    j = 1361 * ((1.496 * 10 ^ (11 : ℕ)) / (6.96 * 10 ^ (8 : ℕ))) ^ 2 ∧ |j - 6.29 * 10 ^ (7 : ℕ)| < 0.005 * 10 ^ (7 : ℕ) := by
  have e := (primer3_tok j 1 (6.96 * 10 ^ (8 : ℕ)) (1.496 * 10 ^ (11 : ℕ)) 1361 (by norm_num)).1 (by linarith)
  have e' : j = 1361 * ((1.496 * 10 ^ (11 : ℕ)) / (6.96 * 10 ^ (8 : ℕ))) ^ 2 := by linarith
  refine ⟨e', ?_⟩
  rw [e', abs_lt]; norm_num
example := primer3_stevilo (1361 * ((1.496 * 10 ^ (11 : ℕ)) / (6.96 * 10 ^ (8 : ℕ))) ^ 2) (by field_simp)
/-- Temperatura Sonca, iz natančnega toka in iz zaokroženega.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-temperatura
besedilo: »$$\begin{aligned}T_\odot &= \sqrt[4]{\dfrac{6{,}29 \cdot 10^7}{5{,}67 \cdot 10^{-8}}}\,\mathrm{K} \\ &\approx 5{,}77 \cdot 10^3\,\mathrm{K}\end{aligned}$$« -/
theorem primer3_temperatura (T T' : ℝ) (hT : 0 < T) (hT' : 0 < T') (h : sigK * T ^ 4 = 1361 * ((1.496 * 10 ^ (11 : ℕ)) / (6.96 * 10 ^ (8 : ℕ))) ^ 2) (h' : sigK * T' ^ 4 = 6.29 * 10 ^ (7 : ℕ)) :
    T' = (6.29 * 10 ^ (7 : ℕ) / (5.67 * 10 ^ (-8 : ℤ))) ^ (1 / 4 : ℝ) ∧ |T' - 5.77 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) ∧ |T - 5.77 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) := by
  have s := si.2.2.2
  have e : T ^ 4 = 1361 * ((1.496 * 10 ^ (11 : ℕ)) / (6.96 * 10 ^ (8 : ℕ))) ^ 2 / sigK := by rw [← h]; field_simp
  have e' : T' ^ 4 = 6.29 * 10 ^ (7 : ℕ) / sigK := by rw [← h']; field_simp
  refine ⟨(koren4 hT'.le (by positivity)).1 e', meja4 hT'.le (by norm_num) ?_ ?_, meja4 hT.le (by norm_num) ?_ ?_⟩ <;> first | rw [e'] | rw [e]
  all_goals unfold sigK; norm_num
/-- pomozno -/
theorem koren_je {σ y : ℝ} (hσ : 0 < σ) (hy : 0 < y) : 0 < (y / σ) ^ (1 / 4 : ℝ) ∧ σ * ((y / σ) ^ (1 / 4 : ℝ)) ^ 4 = y := by
  have := (koren4 (Real.rpow_nonneg (show 0 ≤ y / σ by positivity) (1 / 4)) (show 0 ≤ y / σ by positivity)).2 rfl
  exact ⟨by positivity, by rw [this]; field_simp⟩
example := primer3_temperatura _ _ ((koren_je si.2.2.2 (by positivity)).1) ((koren_je si.2.2.2 (by positivity)).1) ((koren_je si.2.2.2 (by positivity)).2) ((koren_je si.2.2.2 (by positivity)).2)
/-- Vrh Sončevega spektra je med 0,4 in 0,7 μm.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-vrh
besedilo: »$\lambda_\mathrm{m} = 2898/5770\,\mu\mathrm{m} \approx 0{,}502\,\mu\mathrm{m}$, sredi vidnega območja.« -/
theorem primer3_vrh (l T : ℝ) (hT : T = 5770) (w : l * T = 2898) : l = 2898 / 5770 ∧ |l - 0.502| < 0.0005 ∧ 0.4 < l ∧ l < 0.7 := by
  rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := primer3_vrh (2898 / 5770) 5770 rfl (by norm_num)
/-- Obrazec za T⁴ (enolična pozitivna temperatura je četrti koren).
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-koren
besedilo: »$$T^4 = T_o^4 + \dfrac{a j_\mathrm{s}}{\varepsilon\sigma}$$« -/
theorem primer3_koren (σ ε a js T To : ℝ) (hσ : 0 < σ) (hε : 0 < ε) (ha : 0 ≤ a) (hj : 0 ≤ js) (hT : 0 < T) (h : a * js = ε * σ * (T ^ 4 - To ^ 4)) :
    T ^ 4 = To ^ 4 + a * js / (ε * σ) ∧ T = (To ^ 4 + a * js / (ε * σ)) ^ (1 / 4 : ℝ) := by
  have e : T ^ 4 = To ^ 4 + a * js / (ε * σ) := by rw [h]; field_simp; ring
  exact ⟨e, (koren4 hT.le (by positivity)).1 e⟩
example := primer3_koren 1 1 1 15 2 1 one_pos one_pos one_pos.le (by norm_num) two_pos (by norm_num)
/-- Prispevek okolice.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-okolica
besedilo: »Pri tem je $T_o^4 = 293^4\,\mathrm{K^4} \approx 7{,}37 \cdot 10^9\,\mathrm{K^4}$.« -/
theorem primer3_okolica (To : ℝ) (h : To = 293) : To ^ 4 = 293 ^ 4 ∧ |To ^ 4 - 7.37 * 10 ^ (9 : ℕ)| < 0.005 * 10 ^ (9 : ℕ) := by rw [h, abs_lt]; norm_num
example := primer3_okolica 293 rfl
/-- pomozno -/
theorem plosca {T ε y : ℝ} (hε : 0 < ε) (hT : 0.95 * 800 = ε * sigK * (T ^ 4 - 293 ^ 4)) (hy : y = 293 ^ 4 + 0.95 * 800 / (ε * sigK)) : T ^ 4 = y := by
  have := si.2.2.2
  rw [hy, hT]; field_simp; ring
/-- pomozno -/
theorem plosca_je {ε : ℝ} (hε : 0 < ε) : 0 < ((293 : ℝ) ^ 4 + 0.95 * 800 / (ε * sigK)) ^ (1 / 4 : ℝ) ∧ 0.95 * 800 = ε * sigK * ((((293 : ℝ) ^ 4 + 0.95 * 800 / (ε * sigK)) ^ (1 / 4 : ℝ)) ^ 4 - 293 ^ 4) := by
  have := si.2.2.2
  have p : (0 : ℝ) < (293 : ℝ) ^ 4 + 0.95 * 800 / (ε * sigK) := by positivity
  have := (koren4 (Real.rpow_nonneg p.le (1 / 4)) p.le).2 rfl
  refine ⟨by positivity, ?_⟩
  rw [this]; field_simp; ring
/-- Obrazec s številkami za črno barvo.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-crna-t4
besedilo: »$$\begin{aligned}T^4 &= 7{,}37 \cdot 10^9 + \dfrac{0{,}95 \cdot 800}{0{,}95 \cdot 5{,}67 \cdot 10^{-8}} \\ &\approx 2{,}15 \cdot 10^{10}\end{aligned}$$« -/
theorem primer3_crna_t4 (T To : ℝ) (hTo : To = 293) (h : 0.95 * 800 = 0.95 * sigK * (T ^ 4 - To ^ 4)) : |T ^ 4 - (7.37 * 10 ^ (9 : ℕ) + 0.95 * 800 / (0.95 * (5.67 * 10 ^ (-8 : ℤ))))| < 0.005 * 10 ^ (9 : ℕ) ∧
    |T ^ 4 - 2.15 * 10 ^ (10 : ℕ)| < 0.005 * 10 ^ (10 : ℕ) := by
  rw [hTo] at h
  rw [plosca (by norm_num) h rfl, abs_lt, abs_lt]; unfold sigK; norm_num
example := primer3_crna_t4 _ _ rfl ((plosca_je (ε := 0.95) (by norm_num)).2)
/-- Temperatura črne plošče v kelvinih in stopinjah Celzija.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-crna-t
besedilo: »$T \approx 383\,\mathrm{K} = 110\,^\circ\mathrm{C}$.« -/
theorem primer3_crna_t (T : ℝ) (hT : 0 < T) (h : 0.95 * 800 = 0.95 * sigK * (T ^ 4 - 293 ^ 4)) : |T - 383| < 0.5 ∧ kelvin 110 = 383 := by
  refine ⟨meja4 hT.le (by norm_num) ?_ ?_, by unfold kelvin; norm_num⟩ <;> rw [plosca (by norm_num) h rfl] <;> unfold sigK <;> norm_num
example := primer3_crna_t _ ((plosca_je (ε := 0.95) (by norm_num)).1) ((plosca_je (ε := 0.95) (by norm_num)).2)
/-- Selektivna prevleka: T⁴.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-selektivna
besedilo: »$$\begin{aligned}T^4 &= 7{,}37 \cdot 10^9 + \dfrac{0{,}95 \cdot 800}{0{,}10 \cdot 5{,}67 \cdot 10^{-8}} \\ &\approx 1{,}41 \cdot 10^{11}\end{aligned}$$« -/
theorem primer3_selektivna (T To : ℝ) (hTo : To = 293) (h : 0.95 * 800 = 0.10 * sigK * (T ^ 4 - To ^ 4)) : |T ^ 4 - (7.37 * 10 ^ (9 : ℕ) + 0.95 * 800 / (0.10 * (5.67 * 10 ^ (-8 : ℤ))))| < 0.005 * 10 ^ (9 : ℕ) ∧
    |T ^ 4 - 1.41 * 10 ^ (11 : ℕ)| < 0.005 * 10 ^ (11 : ℕ) := by
  rw [hTo] at h
  rw [plosca (by norm_num) h rfl, abs_lt, abs_lt]; unfold sigK; norm_num
example := primer3_selektivna _ _ rfl ((plosca_je (ε := 0.10) (by norm_num)).2)
/-- Temperatura selektivne plošče.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-selektivna-t
besedilo: »$T \approx 613\,\mathrm{K} = 340\,^\circ\mathrm{C}$.« -/
theorem primer3_selektivna_t (T : ℝ) (hT : 0 < T) (h : 0.95 * 800 = 0.10 * sigK * (T ^ 4 - 293 ^ 4)) : |T - 613| < 0.5 ∧ kelvin 340 = 613 := by
  refine ⟨meja4 hT.le (by norm_num) ?_ ?_, by unfold kelvin; norm_num⟩ <;> rw [plosca (by norm_num) h rfl] <;> unfold sigK <;> norm_num
example := primer3_selektivna_t _ ((plosca_je (ε := 0.10) (by norm_num)).1) ((plosca_je (ε := 0.10) (by norm_num)).2)
/-- Odgovor za ploščo; temperaturi v stopinjah Celzija.
trditev: UNI-ULFKKT-FIZ/sevanje#primer3-odgovor
besedilo: »Črna plošča doseže okoli $110\,^\circ\mathrm{C}$, selektivna okoli $340\,^\circ\mathrm{C}$« -/
theorem primer3_odgovor (t₁ t₂ : ℝ) (h1 : 0 < kelvin t₁) (h2 : 0 < kelvin t₂) (e1 : 0.95 * 800 = 0.95 * sigK * (kelvin t₁ ^ 4 - 293 ^ 4)) (e2 : 0.95 * 800 = 0.10 * sigK * (kelvin t₂ ^ 4 - 293 ^ 4)) :
    |t₁ - 110| < 0.5 ∧ |t₂ - 340| < 0.5 := by
  have a := (primer3_crna_t _ h1 e1).1
  have b := (primer3_selektivna_t _ h2 e2).1
  unfold kelvin at a b
  simp only [abs_lt] at *
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
/-- pomozno -/
theorem kelvin_nazaj (T : ℝ) : kelvin (T - 273) = T := by unfold kelvin; ring
example := primer3_odgovor (_ - 273) (_ - 273) (by rw [kelvin_nazaj]; exact ((plosca_je (ε := 0.95) (by norm_num)).1)) (by rw [kelvin_nazaj]; exact ((plosca_je (ε := 0.10) (by norm_num)).1))
  (by rw [kelvin_nazaj]; exact (plosca_je (ε := 0.95) (by norm_num)).2) (by rw [kelvin_nazaj]; exact (plosca_je (ε := 0.10) (by norm_num)).2)

/-! ## Primer 4 -/
/-- Stefanov zakon, rešen na T; Wienov na lego vrha.
trditev: UNI-ULFKKT-FIZ/sevanje#primer4-obrazca
besedilo: »$T = \sqrt[4]{\dfrac{P}{\varepsilon\sigma S}}$, $\quad \lambda_\mathrm{m} = \dfrac{k_\mathrm{W}}{T}$« -/
theorem primer4_obrazca (ε σ S P T l K : ℝ) (hε : 0 < ε) (hσ : 0 < σ) (hS : 0 < S) (hP : 0 < P) (hT : 0 < T) :
    (P = ε * σ * S * T ^ 4 ↔ T = (P / (ε * σ * S)) ^ (1 / 4 : ℝ)) ∧ (l * T = K ↔ l = K / T) := by
  refine ⟨?_, (eq_div_iff hT.ne').symm⟩
  rw [← koren4 hT.le (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro q <;> linarith
example := primer4_obrazca 0.9 2 3 4 5 6 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem element {T : ℝ} (h : 1000 = 0.90 * sigK * 0.020 * T ^ 4) : T ^ 4 = 1000 / (0.90 * sigK * 0.020) := by
  have := si.2.2.2
  have q : 0.90 * sigK * 0.020 ≠ 0 := by positivity
  rw [eq_div_iff q]; linarith
/-- pomozno -/
theorem element_je : 0 < (1000 / (0.90 * sigK * 0.020)) ^ (1 / 4 : ℝ) ∧ 1000 = 0.90 * sigK * 0.020 * ((1000 / (0.90 * sigK * 0.020)) ^ (1 / 4 : ℝ)) ^ 4 := by
  have := si.2.2.2
  have p : 0 < 0.90 * sigK * 0.020 := by positivity
  exact ⟨(koren_je p (by norm_num)).1, (koren_je p (by norm_num)).2.symm⟩
/-- Element: T⁴.
trditev: UNI-ULFKKT-FIZ/sevanje#primer4-t4
besedilo: »$$\begin{aligned}T^4 &= \dfrac{1000}{0{,}90 \cdot 5{,}67 \cdot 10^{-8} \cdot 0{,}020}\,\mathrm{K^4} \\ &\approx 9{,}80 \cdot 10^{11}\,\mathrm{K^4}\end{aligned}$$« -/
theorem primer4_t4 (T : ℝ) (h : 1000 = 0.90 * sigK * 0.020 * T ^ 4) : T ^ 4 = 1000 / (0.90 * (5.67 * 10 ^ (-8 : ℤ)) * 0.020) ∧ |T ^ 4 - 9.80 * 10 ^ (11 : ℕ)| < 0.005 * 10 ^ (11 : ℕ) := by
  rw [element h, abs_lt]; unfold sigK; norm_num
example := primer4_t4 _ element_je.2
/-- Temperatura in vrh elementa; delež okolice je manjši od enega odstotka.
trditev: UNI-ULFKKT-FIZ/sevanje#primer4-odgovor
besedilo: »$T \approx 995\,\mathrm{K}$ in $\lambda_\mathrm{m} = 2898/995\,\mu\mathrm{m} \approx 2{,}91\,\mu\mathrm{m}$. Okolica pri $293\,\mathrm{K}$ bi k $T^4$ prispevala $7{,}4 \cdot 10^9\,\mathrm{K^4}$, manj kot odstotek« -/
theorem primer4_odgovor (T l : ℝ) (hT : 0 < T) (h : 1000 = 0.90 * sigK * 0.020 * T ^ 4) (w : l * T = 2898) :
    |T - 995| < 0.5 ∧ |2898 / 995 - (2.91 : ℝ)| < 0.005 ∧ |l - 2.91| < 0.005 ∧ |(293 : ℝ) ^ 4 - 7.4 * 10 ^ (9 : ℕ)| < 0.05 * 10 ^ (9 : ℕ) ∧ 293 ^ 4 < 0.01 * T ^ 4 := by
  have e := element h
  have a : |T - 995| < 0.5 := by
    refine meja4 hT.le (by norm_num) ?_ ?_ <;> rw [e] <;> unfold sigK <;> norm_num
  have b := abs_lt.1 a
  refine ⟨a, by rw [abs_lt]; norm_num, ?_, by rw [abs_lt]; norm_num, by rw [e]; unfold sigK; norm_num⟩
  rw [vrh_l hT w, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hT, div_lt_iff₀ hT]
  constructor <;> norm_num at * <;> linarith
example := primer4_odgovor _ (2898 / (1000 / (0.90 * sigK * 0.020)) ^ (1 / 4 : ℝ)) element_je.1 element_je.2 (by have := element_je.1; field_simp)

/-! ## Pogoste napake -/
/-- Razmerje tokov pri 40 °C in 20 °C.
trditev: UNI-ULFKKT-FIZ/sevanje#napaka-celzij
besedilo: »Telo pri $40\,^\circ\mathrm{C}$ ne seva šestnajstkrat močneje kot pri $20\,^\circ\mathrm{C}$. V kelvinih je razmerje $313/293$, četrta potenca pa le približno $1{,}3$.« -/
theorem napaka_celzij (h c k : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) : kelvin 40 / kelvin 20 = 313 / 293 ∧ tok h c k (kelvin 40) / tok h c k (kelvin 20) = (313 / 293) ^ 4 ∧
    |((313 : ℝ) / 293) ^ 4 - 1.3| < 0.05 ∧ tok h c k (kelvin 40) ≠ 16 * tok h c k (kelvin 20) := by
  have := sig_poz hh hc hk
  rw [tok, tok, stefan hh hc hk (by unfold kelvin; norm_num), stefan hh hc hk (by unfold kelvin; norm_num)]
  have e : sig h c k * kelvin 40 ^ 4 / (sig h c k * kelvin 20 ^ 4) = (313 / 293) ^ 4 := by unfold kelvin; field_simp; norm_num
  refine ⟨by unfold kelvin; norm_num, e, by rw [abs_lt]; norm_num, ?_⟩
  intro q
  rw [q, mul_div_assoc, div_self (by unfold kelvin; positivity)] at e
  norm_num at e
example := napaka_celzij 1 1 1 one_pos one_pos one_pos
/-- Napačni izraz (T − T_o)⁴ v Primeru 2 da okoli 0,001 W namesto okoli 100 W.
trditev: UNI-ULFKKT-FIZ/sevanje#napaka-potenca
besedilo: »V Primeru 2 bi napačni izraz dal približno tisočinko vata.« -/
theorem napaka_potenca (T To : ℝ) (hT : T = kelvin 33) (hTo : To = kelvin 22) : |0.98 * sigK * 1.5 * (T - To) ^ 4 - 0.001| < 0.0005 ∧ 0.98 * sigK * 1.5 * (T - To) ^ 4 ≠ 0.98 * sigK * 1.5 * (T ^ 4 - To ^ 4) := by
  unfold kelvin at hT hTo; norm_num at hT hTo; rw [hT, hTo, abs_lt]; unfold sigK; norm_num
example := napaka_potenca _ _ rfl rfl
/-- Pri isti valovni dolžini: telo z večjo absorptivnostjo ima večjo emisivnost (obe telesi po Kirchhoffu).
trditev: UNI-ULFKKT-FIZ/sevanje#dober-vpijalec
besedilo: »pri isti valovni dolžini je $\varepsilon_\lambda = a_\lambda$, dober vpijalec je dober sevalec.« -/
theorem dober_vpijalec (ε a ε' a' : ℝ → ℝ) (l : ℝ) (hl : 0 < l) (k : ∀ l, 0 < l → ε l = a l) (k' : ∀ l, 0 < l → ε' l = a' l) : ε l = a l ∧ (a l < a' l ↔ ε l < ε' l) := by
  rw [k l hl, k' l hl]; exact ⟨rfl, Iff.rfl⟩
example := dober_vpijalec (fun _ => 0.05) (fun _ => 0.05) (fun _ => 0.95) (fun _ => 0.95) 1 one_pos (fun _ _ => rfl) (fun _ _ => rfl)

/-! ## Naloga 1: ohlajanje kroglice -/
/-- Notranja energija U = mcT se zmanjšuje za izsevano moč.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-energija
besedilo: »$$mc\,\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\varepsilon\sigma S T^4$$« -/
theorem naloga1_energija (U T : ℝ → ℝ) (m c ε σ S P T' t : ℝ) (hU : ∀ s, U s = m * c * T s) (hP : P = ε * σ * S * T t ^ 4) (h : HasDerivAt U (-P) t) (hT : HasDerivAt T T' t) : m * c * T' = -(ε * σ * S * T t ^ 4) := by
  have e : U = fun s => m * c * T s := funext hU
  rw [e, hP] at h
  exact ((hT.const_mul (m * c)).unique h)
example := naloga1_energija (fun s => 2 * 3 * (1 - s)) (fun s => 1 - s) 2 3 1 1 6 _ (-1) 0 (fun _ => rfl) rfl (((hasDerivAt_id' (0 : ℝ)).const_sub 1 |>.const_mul (2 * 3)).congr_deriv (by norm_num)) ((hasDerivAt_id' (0 : ℝ)).const_sub 1)
/-- Razmerje mase in površine krogle ter enačba za temperaturo.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-krogla
besedilo: »Za kroglo je $\dfrac{m}{S} = \dfrac{\rho \cdot \frac{4}{3}\pi r^3}{4\pi r^2} = \dfrac{\rho r}{3}$, zato $\dfrac{\mathrm{d}T}{\mathrm{d}t} = -\dfrac{3\varepsilon\sigma}{\rho r c}\,T^4$.« -/
theorem naloga1_krogla (T : ℝ → ℝ) (ρ r c ε σ m S t : ℝ) (hρ : 0 < ρ) (hr : 0 < r) (hc : 0 < c) (hm : m = ρ * (4 / 3 * π * r ^ 3)) (hS : S = 4 * π * r ^ 2) (h : HasDerivAt (fun s => m * c * T s) (-(ε * σ * S * T t ^ 4)) t) :
    m / S = ρ * r / 3 ∧ HasDerivAt T (-(3 * ε * σ / (ρ * r * c)) * T t ^ 4) t := by
  have := pi_pos
  have mp : 0 < m := by rw [hm]; positivity
  refine ⟨by rw [hm, hS]; field_simp, ?_⟩
  have q := h.const_mul (1 / (m * c))
  have e : (fun s => 1 / (m * c) * (m * c * T s)) = T := by funext s; field_simp
  rw [e] at q
  refine q.congr_deriv ?_
  rw [hm, hS]; field_simp
example := naloga1_krogla (fun s => 1 - s) 1 1 1 (1 / 3) 1 _ _ 0 one_pos one_pos one_pos rfl rfl (((hasDerivAt_id' (0 : ℝ)).const_sub 1 |>.const_mul (1 * (4 / 3 * π * 1 ^ 3) * 1)).congr_deriv (by ring))
/-- Imenovalec.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-imenovalec
besedilo: »$$\begin{aligned}\rho r c &= 920 \cdot 0{,}0050 \cdot 1900 \\ &= 8740\,\mathrm{J/(m^2\,K)}\end{aligned}$$« -/
theorem naloga1_imenovalec (ρ r c : ℝ) (h1 : ρ = 920) (h2 : r = 5.0 / 1000) (h3 : c = 1900) : ρ * r * c = 920 * 0.0050 * 1900 ∧ ρ * r * c = 8740 := by rw [h1, h2, h3]; norm_num
example := naloga1_imenovalec _ _ _ rfl rfl rfl
/-- Začetna hitrost ohlajanja, tudi na minuto.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-hitrost
besedilo: »$$\begin{aligned}&\dfrac{3 \cdot 0{,}95 \cdot 5{,}67 \cdot 10^{-8} \cdot 260^4}{8740}\,\mathrm{K/s} \\ &\quad \approx 0{,}0845\,\mathrm{K/s}\end{aligned}$$« -/
theorem naloga1_hitrost (T : ℝ → ℝ) (v : ℝ) (h0 : T 0 = 260) (h : HasDerivAt T (-(3 * 0.95 * sigK / 8740) * T 0 ^ 4) 0) (hv : v = -deriv T 0) : |v - 0.0845| < 0.00005 ∧ |v * 60 - 5| < 0.5 := by
  rw [hv, h.deriv, h0, abs_lt, abs_lt]; unfold sigK; norm_num
example := naloga1_hitrost (fun s => 260 + -(3 * 0.95 * sigK / 8740) * 260 ^ 4 * s) _ (by simp) ((((hasDerivAt_id' (0 : ℝ)).const_mul (-(3 * 0.95 * sigK / 8740) * 260 ^ 4)).const_add 260).congr_deriv (by simp)) rfl
/-- pomozno -/
theorem int4 {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : ∫ x in a..b, 1 / x ^ 4 = 1 / 3 * (1 / a ^ 3 - 1 / b ^ 3) := by
  have h : (0 : ℝ) ∉ uIcc a b := fun q => by
    rcases mem_uIcc.1 q with ⟨z, -⟩ | ⟨z, -⟩ <;> linarith
  have e : (fun x : ℝ => 1 / x ^ 4) = fun x => x ^ (-4 : ℤ) := by funext x; rw [zpow_neg, one_div]; norm_cast
  rw [e, integral_zpow (Or.inr ⟨by norm_num, h⟩)]
  norm_num; ring
/-- Rešitev enačbe T' = −K T⁴: 1/T³ raste enakomerno.
pomozno -/
theorem ohlajanje {T : ℝ → ℝ} {K t : ℝ} (ht : 0 ≤ t) (hp : ∀ s ∈ Icc 0 t, 0 < T s) (hd : ∀ s ∈ Icc 0 t, HasDerivAt T (-K * T s ^ 4) s) : 1 / 3 * (1 / T t ^ 3 - 1 / T 0 ^ 3) = K * t := by
  have d : ∀ s ∈ Icc 0 t, HasDerivAt (fun s => (T s ^ 3)⁻¹ - 3 * K * s) 0 s := by
    intro s hs
    have p := hp s hs
    refine ((((hd s hs).pow 3).inv (pow_ne_zero 3 p.ne')).sub ((hasDerivAt_id' s).const_mul (3 * K))).congr_deriv ?_
    simp only [Pi.pow_apply]; field_simp; ring
  have := constant_of_has_deriv_right_zero (fun s hs => (d s hs).continuousAt.continuousWithinAt) (fun s hs => (d s (Ico_subset_Icc_self hs)).hasDerivWithinAt) t ⟨ht, le_rfl⟩
  simp only [mul_zero, sub_zero] at this
  simp only [one_div]; linarith
/-- Ločeni spremenljivki: ∫ dT/T⁴ od končne do začetne temperature.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-locitev
besedilo: »$$\int_{T_2}^{T_1}\frac{\mathrm{d}T}{T^4} = \frac{3\varepsilon\sigma}{\rho r c}\,t$$« -/
theorem naloga1_locitev (T : ℝ → ℝ) (ρ r c ε σ t T₁ T₂ : ℝ) (ht : 0 ≤ t) (hp : ∀ s ∈ Icc 0 t, 0 < T s) (hd : ∀ s ∈ Icc 0 t, HasDerivAt T (-(3 * ε * σ / (ρ * r * c)) * T s ^ 4) s) (h1 : T 0 = T₁) (h2 : T t = T₂) :
    ∫ x in T₂..T₁, 1 / x ^ 4 = 3 * ε * σ / (ρ * r * c) * t := by
  have := ohlajanje ht hp hd
  rw [int4 (by rw [← h2]; exact hp t ⟨ht, le_rfl⟩) (by rw [← h1]; exact hp 0 ⟨le_rfl, ht⟩), ← h1, ← h2]; exact this
/-- Obstoj ohlajanja: T(s) = (1/T₁³ + 3Ks)^(−1/3).
pomozno -/
theorem ohlajanje_je {K T₁ : ℝ} (hK : 0 < K) (h1 : 0 < T₁) : ∃ T : ℝ → ℝ, T 0 = T₁ ∧ ∀ T₂, 0 < T₂ → T₂ ≤ T₁ → ∃ t, 0 ≤ t ∧ t = 1 / (3 * K) * (1 / T₂ ^ 3 - 1 / T₁ ^ 3) ∧ T t = T₂ ∧ (∀ s ∈ Icc 0 t, 0 < T s) ∧ ∀ s ∈ Icc 0 t, HasDerivAt T (-K * T s ^ 4) s := by
  have kor3 : ∀ y : ℝ, 0 < y → (1 / y ^ 3) ^ (-(1 / 3) : ℝ) = y := fun y hy => by
    rw [Real.rpow_neg (by positivity), Real.div_rpow (by norm_num) (by positivity), ← Real.rpow_natCast, ← Real.rpow_mul hy.le]; norm_num
  refine ⟨fun s => (1 / T₁ ^ 3 + 3 * K * s) ^ (-(1 / 3) : ℝ), by simp only [mul_zero, add_zero]; exact kor3 _ h1, fun T₂ h2 h21 => ⟨_, ?_, rfl, ?_, ?_, ?_⟩⟩
  · have : 1 / T₁ ^ 3 ≤ 1 / T₂ ^ 3 := by gcongr
    have : 0 ≤ 1 / T₂ ^ 3 - 1 / T₁ ^ 3 := by linarith
    positivity
  · simp only
    rw [show 1 / T₁ ^ 3 + 3 * K * (1 / (3 * K) * (1 / T₂ ^ 3 - 1 / T₁ ^ 3)) = 1 / T₂ ^ 3 by field_simp; ring]
    exact kor3 _ h2
  · intro s hs
    have := hs.1
    positivity
  · intro s hs
    have := hs.1
    have b : 0 < 1 / T₁ ^ 3 + 3 * K * s := by positivity
    have q := ((hasDerivAt_id' s).const_mul (3 * K)).const_add (1 / T₁ ^ 3) |>.rpow_const (p := -(1 / 3)) (Or.inl b.ne')
    refine q.congr_deriv ?_
    have z : ∀ y : ℝ, 0 < y → (y ^ (-(1 / 3) : ℝ)) ^ 4 = y ^ (-(1 / 3) - 1 : ℝ) := fun y hy => by rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le]; norm_num
    simp only
    rw [z _ b]; ring
example : ∃ T : ℝ → ℝ, ∃ t, ∫ x in (200 : ℝ)..260, 1 / x ^ 4 = 3 * 1 * 1 / (1 * 1 * 1) * t ∧ T t = 200 := by
  obtain ⟨T, h1, h⟩ := ohlajanje_je (K := 3 * 1 * 1 / (1 * 1 * 1)) (T₁ := 260) (by norm_num) (by norm_num)
  obtain ⟨t, ht, -, h2, hp, hd⟩ := h 200 (by norm_num) (by norm_num)
  exact ⟨T, t, naloga1_locitev T 1 1 1 1 1 t 260 200 ht hp hd h1 h2, h2⟩
/-- Vrednost integrala in čas ohlajanja.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-cas
besedilo: »Integral je $\dfrac{1}{3}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$, torej $t = \dfrac{\rho r c}{9\varepsilon\sigma}\left(\dfrac{1}{T_2^3} - \dfrac{1}{T_1^3}\right)$.« -/
theorem naloga1_cas (ρ r c ε σ t T₁ T₂ : ℝ) (hρ : 0 < ρ) (hr : 0 < r) (hc : 0 < c) (hε : 0 < ε) (hσ : 0 < σ) (h1 : 0 < T₁) (h2 : 0 < T₂) (h : ∫ x in T₂..T₁, 1 / x ^ 4 = 3 * ε * σ / (ρ * r * c) * t) :
    ∫ x in T₂..T₁, 1 / x ^ 4 = 1 / 3 * (1 / T₂ ^ 3 - 1 / T₁ ^ 3) ∧ t = ρ * r * c / (9 * ε * σ) * (1 / T₂ ^ 3 - 1 / T₁ ^ 3) := by
  have e := int4 h2 h1
  refine ⟨e, ?_⟩
  rw [e] at h
  rw [show 1 / T₂ ^ 3 - 1 / T₁ ^ 3 = 3 * (3 * ε * σ / (ρ * r * c) * t) by rw [← h]; ring]; field_simp; norm_num
example := naloga1_cas 1 1 1 1 1 (1 / 3 * (1 / 3 * (1 / 1 ^ 3 - 1 / 2 ^ 3))) 2 1 one_pos one_pos one_pos one_pos one_pos two_pos one_pos (by rw [int4 one_pos two_pos]; ring)
/-- Oklepaj.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-oklepaj
besedilo: »$\dfrac{1}{200^3} - \dfrac{1}{260^3} \approx 6{,}81 \cdot 10^{-8}$ (v $\mathrm{K^{-3}}$).« -/
theorem naloga1_oklepaj : |1 / (200 : ℝ) ^ 3 - 1 / 260 ^ 3 - 6.81 * 10 ^ (-8 : ℤ)| < 0.005 * 10 ^ (-8 : ℤ) := by rw [abs_lt]; norm_num
/-- Čas, izpeljan iz enačbe ohlajanja, in račun z zaokroženim oklepajem.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-cas-stevilo
besedilo: »$$\begin{aligned}t &= \dfrac{8740 \cdot 6{,}81 \cdot 10^{-8}}{9 \cdot 0{,}95 \cdot 5{,}67 \cdot 10^{-8}}\,\mathrm{s} \\ &\approx 1{,}23 \cdot 10^3\,\mathrm{s}\end{aligned}$$« -/
theorem naloga1_cas_stevilo (T : ℝ → ℝ) (t : ℝ) (ht : 0 ≤ t) (hp : ∀ s ∈ Icc 0 t, 0 < T s) (hd : ∀ s ∈ Icc 0 t, HasDerivAt T (-(3 * 0.95 * sigK / 8740) * T s ^ 4) s) (h1 : T 0 = 260) (h2 : T t = 200) :
    |t - 1.23 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) ∧ |8740 * (6.81 * 10 ^ (-8 : ℤ)) / (9 * 0.95 * (5.67 * 10 ^ (-8 : ℤ))) - (1.23 * 10 ^ (3 : ℕ) : ℝ)| < 0.005 * 10 ^ (3 : ℕ) ∧ |t / 60 - 20| < 0.5 := by
  have e := ohlajanje ht hp hd
  rw [h1, h2] at e
  have q : t = 1 / 3 * (1 / 200 ^ 3 - 1 / 260 ^ 3) / (3 * 0.95 * sigK / 8740) := by
    have := si.2.2.2
    rw [e]; field_simp
  rw [q, abs_lt, abs_lt, abs_lt]; unfold sigK; norm_num
example : ∃ t : ℝ, |t - 1.23 * 10 ^ (3 : ℕ)| < 0.005 * 10 ^ (3 : ℕ) := by
  obtain ⟨T, h1, h⟩ := ohlajanje_je (K := 3 * 0.95 * sigK / 8740) (T₁ := 260) (by have := si.2.2.2; positivity) (by norm_num)
  obtain ⟨t, ht, -, h2, hp, hd⟩ := h 200 (by norm_num) (by norm_num)
  exact ⟨t, (naloga1_cas_stevilo T t ht hp hd h1 h2).1⟩
/-- Razmerje prejetega in izsevanega toka na začetku in koncu; čas s sevanjem sten je ∫ dT/(K(T⁴ − 77⁴)), brez njega ∫ dT/(K T⁴): podaljša se za 0,7 do 2,3 odstotka.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga1-stene
besedilo: »Razmerje prejetega in izsevanega toka je $(77/T)^4$: na začetku $0{,}8\,\%$, na koncu $(77/200)^4 \approx 0{,}022$, torej $2{,}2\,\%$. Čas bi se podaljšal le za odstotek ali dva.« -/
theorem naloga1_stene (K T : ℝ) (hK : 0 < K) (hT : 0 < T) : sigK * 77 ^ 4 / (sigK * T ^ 4) = (77 / T) ^ 4 ∧ |((77 : ℝ) / 260) ^ 4 * 100 - 0.8| < 0.05 ∧ |((77 : ℝ) / 200) ^ 4 - 0.022| < 0.0005 ∧
    1.007 * ∫ x in (200 : ℝ)..260, 1 / (K * x ^ 4) < ∫ x in (200 : ℝ)..260, 1 / (K * (x ^ 4 - 77 ^ 4)) ∧ ∫ x in (200 : ℝ)..260, 1 / (K * (x ^ 4 - 77 ^ 4)) < 1.023 * ∫ x in (200 : ℝ)..260, 1 / (K * x ^ 4) := by
  have s := si.2.2.2
  have b : ∀ x ∈ Icc (200 : ℝ) 260, 200 ^ 4 ≤ x ^ 4 ∧ x ^ 4 ≤ 260 ^ 4 := fun x hx =>
    ⟨pow_le_pow_left₀ (by norm_num) hx.1 4, pow_le_pow_left₀ (by linarith [hx.1]) hx.2 4⟩
  have p1 : ∀ x ∈ Icc (200 : ℝ) 260, 0 < x ^ 4 := fun x hx => lt_of_lt_of_le (by norm_num) (b x hx).1
  have p2 : ∀ x ∈ Icc (200 : ℝ) 260, 0 < x ^ 4 - 77 ^ 4 := fun x hx => by have := (b x hx).1; norm_num at this ⊢; linarith
  have c1 : ContinuousOn (fun x : ℝ => 1 / (K * x ^ 4)) (Icc 200 260) := by
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => ?_
    have := p1 x hx; positivity
  have c2 : ContinuousOn (fun x : ℝ => 1 / (K * (x ^ 4 - 77 ^ 4))) (Icc 200 260) := by
    refine ContinuousOn.div (by fun_prop) (by fun_prop) fun x hx => ?_
    have := p2 x hx; positivity
  have key1 : ∀ x ∈ Icc (200 : ℝ) 260, 1.007 * (1 / (K * x ^ 4)) < 1 / (K * (x ^ 4 - 77 ^ 4)) := fun x hx => by
    have := p1 x hx; have := p2 x hx; have := (b x hx).2
    rw [mul_one_div, div_lt_div_iff₀ (by positivity) (by positivity)]
    have : 1.007 * (x ^ 4 - 77 ^ 4) < x ^ 4 := by norm_num at *; linarith
    nlinarith
  have key2 : ∀ x ∈ Icc (200 : ℝ) 260, 1 / (K * (x ^ 4 - 77 ^ 4)) < 1.023 * (1 / (K * x ^ 4)) := fun x hx => by
    have := p1 x hx; have := p2 x hx; have := (b x hx).1
    rw [mul_one_div, div_lt_div_iff₀ (by positivity) (by positivity)]
    have : x ^ 4 < 1.023 * (x ^ 4 - 77 ^ 4) := by norm_num at *; linarith
    nlinarith
  refine ⟨by field_simp, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt (by norm_num) (c1.const_mul _) c2 (fun x hx => (key1 x (Ioc_subset_Icc_self hx)).le) ⟨200, by norm_num, key1 200 (by norm_num)⟩
  · rw [← intervalIntegral.integral_const_mul]
    exact intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt (by norm_num) c2 (c1.const_mul _) (fun x hx => (key2 x (Ioc_subset_Icc_self hx)).le) ⟨200, by norm_num, key2 200 (by norm_num)⟩
example := naloga1_stene 2 200 two_pos (by norm_num)

/-! ## Naloga 2 -/
/-- Zamenjava pod integralom; λ gre proti 0 oziroma ∞, ko gre x proti ∞ oziroma 0 (meji se zamenjata), odvod je negativen.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-zamenjava
besedilo: »Iz $\lambda = \dfrac{hc}{xkT}$ sledi $\dfrac{1}{\lambda^5} = \left(\dfrac{xkT}{hc}\right)^5$ in $|\mathrm{d}\lambda| = \dfrac{hc}{kT}\dfrac{\mathrm{d}x}{x^2}$. Meji se zamenjata, kar porabi negativni predznak.« -/
theorem naloga2_zamenjava (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    (∀ x, 0 < x → 1 / (h * c / (x * k * T)) ^ 5 = (x * k * T / (h * c)) ^ 5 ∧ deriv (fun x => h * c / (x * k * T)) x < 0 ∧ |deriv (fun x => h * c / (x * k * T)) x| = h * c / (k * T) * (1 / x ^ 2)) ∧
      Tendsto (fun x => h * c / (x * k * T)) (𝓝[>] 0) atTop ∧ Tendsto (fun x => h * c / (x * k * T)) atTop (𝓝[>] 0) := by
  refine ⟨fun x hx => ?_, x_lim hh hc hk hT⟩
  obtain ⟨-, a, b⟩ := zamenjava_x h c k T 1 x hh hc hk hT one_pos hx
  rw [a.deriv]
  exact ⟨by field_simp, by rw [neg_lt_zero]; positivity, b⟩
example := naloga2_zamenjava 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Stefanov zakon v dveh korakih.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-stefan
besedilo: »$$\begin{aligned}j &= 2\pi hc^2\left(\dfrac{kT}{hc}\right)^4\int_0^\infty\dfrac{x^3}{e^x-1}\,\mathrm{d}x \\ &= \dfrac{2\pi^5k^4}{15h^3c^2}\,T^4\end{aligned}$$« -/
theorem naloga2_stefan (h c k T : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) :
    tok h c k T = 2 * π * h * c ^ 2 * (k * T / (h * c)) ^ 4 * ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) ∧
      2 * π * h * c ^ 2 * (k * T / (h * c)) ^ 4 * ∫ x in Ioi (0 : ℝ), x ^ 3 / (rexp x - 1) = 2 * π ^ 5 * k ^ 4 / (15 * h ^ 3 * c ^ 2) * T ^ 4 := by
  refine ⟨zamenjava hh hc hk hT, ?_⟩
  rw [bose]; field_simp
example := naloga2_stefan 1 1 1 2 one_pos one_pos one_pos two_pos
/-- Ničla odvoda v obeh zapisih.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-odvod
besedilo: »Iz $g'(x) = 0$ sledi $5(e^x - 1) = xe^x$ ali $x = 5(1 - e^{-x})$.« -/
theorem naloga2_odvod (x : ℝ) (hx : 0 < x) : (deriv (fun x : ℝ => x ^ 5 / (rexp x - 1)) x = 0 ↔ 5 * (rexp x - 1) = x * rexp x) ∧ (deriv (fun x : ℝ => x ^ 5 / (rexp x - 1)) x = 0 ↔ x = 5 * (1 - rexp (-x))) :=
  ⟨(odvod_nic hx).1.trans (odvod_nic hx).2.symm, (odvod_nic hx).1⟩
example := naloga2_odvod 2 two_pos
/-- pomozno -/
theorem korak_priblizek : rexp (-5) < 0.0068 ∧ |5 * (1 - rexp (-5)) - 4.966| < 0.0005 ∧ ∀ y, 4.966 ≤ y → y ≤ 4.967 → |5 * (1 - rexp (-y)) - 4.965| < 0.0005 := by
  obtain ⟨l1, l2⟩ := exp5
  have a1 : rexp (-5) < 0.006739 := by rw [Real.exp_neg, inv_lt_comm₀ (by positivity) (by norm_num)]; norm_num at *; linarith
  have a2 : 0.006737 < rexp (-5) := by rw [Real.exp_neg, lt_inv_comm₀ (by norm_num) (by positivity)]; norm_num at *; linarith
  refine ⟨a1.trans (by norm_num), abs_lt.2 ⟨by norm_num at *; linarith, by norm_num at *; linarith⟩, fun y h1 h2 => ?_⟩
  have e : rexp (-y) = rexp (-5) * rexp (5 - y) := by rw [← Real.exp_add]; ring_nf
  have b1 : 1.033 ≤ rexp (5 - y) := by have := Real.add_one_le_exp (5 - y); norm_num at *; linarith
  have b2 : rexp (5 - y) ≤ 1.0353 := by
    have := Real.add_one_le_exp (-(5 - y))
    rw [Real.exp_neg] at this
    have p := Real.exp_pos (5 - y)
    rw [← one_div, le_div_iff₀ p] at this
    nlinarith
  rw [e, abs_lt]
  constructor <;> norm_num at * <;> nlinarith
/-- Zaporedje približkov z začetkom 5 in rešitev, h kateri se ustali; g gre na obeh koncih proti nič in ima tam največjo vrednost.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-iteracija
besedilo: »Začnemo z $x = 5$ in ponavljamo: $4{,}966$; $4{,}965$; vrednost se ustali pri $x_\mathrm{m} \approx 4{,}965$. Ker gre $g$ proti nič pri $x \to 0$ in $x \to \infty$, je to maksimum.« -/
theorem naloga2_iteracija : |5 * (1 - rexp (-5)) - 4.966| < 0.0005 ∧ |5 * (1 - rexp (-(5 * (1 - rexp (-5))))) - 4.965| < 0.0005 ∧ xm = 5 * (1 - rexp (-xm)) ∧ |xm - 4.965| < 0.0005 ∧
    Tendsto (fun x : ℝ => x ^ 5 / (rexp x - 1)) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (fun x : ℝ => x ^ 5 / (rexp x - 1)) atTop (𝓝 0) ∧ ∀ x, 0 < x → x ≠ xm → x ^ 5 / (rexp x - 1) < xm ^ 5 / (rexp xm - 1) := by
  obtain ⟨e5, a, b⟩ := korak_priblizek
  obtain ⟨h0, h1, h2, h3⟩ := xm_l
  have a2 : 4.966 ≤ 5 * (1 - rexp (-5)) := by norm_num at *; linarith
  have a3 : 5 * (1 - rexp (-5)) ≤ 4.967 := by have := abs_lt.1 a; norm_num at *; linarith
  refine ⟨a, b _ a2 a3, h1, abs_lt.2 ⟨by linarith, by linarith⟩, ?_, ?_, fun x hx hne => vrh_g 4 h0 xm_g hx hne⟩
  · have q := ena_lim'.mul
      ((show Continuous fun x : ℝ => x ^ 4 by fun_prop).tendsto 0 |>.mono_left (nhdsWithin_le_nhds (s := Ioi 0)))
    norm_num at q
    refine q.congr fun x => by ring
  · exact g5_inf
example := naloga2_iteracija.2.2.2.2.2.2 1 one_pos (by linarith [xm_l.2.2.1])
/-- Wienova konstanta z vrednostmi h, c, k iz naloge: z zaokroženim in z natančnim x_m.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-konstanta
besedilo: »$$\begin{aligned}\lambda_\mathrm{m}T &= \dfrac{hc}{x_\mathrm{m}k} \\ &= \dfrac{6{,}626 \cdot 10^{-34} \cdot 2{,}998 \cdot 10^8}{4{,}965 \cdot 1{,}381 \cdot 10^{-23}}\,\mathrm{m\,K} \\ &\approx 2{,}90 \cdot 10^{-3}\,\mathrm{m\,K}\end{aligned}$$« -/
theorem naloga2_konstanta (h c k T l : ℝ) (hh : h = 6.626 * 10 ^ (-34 : ℤ)) (hc : c = 2.998 * 10 ^ (8 : ℕ)) (hk : k = 1.381 * 10 ^ (-23 : ℤ)) (hT : 0 < T) (w : Vrh (planck h c k T) l) :
    l * T = h * c / (xm * k) ∧ |l * T - 2.90 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧
      |6.626 * 10 ^ (-34 : ℤ) * (2.998 * 10 ^ (8 : ℕ)) / (4.965 * (1.381 * 10 ^ (-23 : ℤ))) - (2.90 * 10 ^ (-3 : ℤ) : ℝ)| < 0.005 * 10 ^ (-3 : ℤ) := by
  have e := ((wien (by rw [hh]; positivity) (by rw [hc]; positivity) (by rw [hk]; positivity) hT).1 w).2
  obtain ⟨h0, -, h1, h2⟩ := xm_l
  refine ⟨e, ?_, by rw [abs_lt]; norm_num⟩
  rw [e, show h * c / (xm * k) = h * c / k / xm by rw [div_div, mul_comm k], hh, hc, hk, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ h0, div_lt_iff₀ h0]
  constructor <;> norm_num at * <;> linarith
example := naloga2_konstanta _ _ _ 300 _ rfl rfl rfl (by norm_num) (wien_je (by positivity) (by positivity) (by positivity) (by norm_num))
/-- Za majhen x je (eˣ − 1)/x blizu 1; s tem približkom iz Planckovega zakona nastane klasični obrazec, v katerem h ni več.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-klasicna
besedilo: »Dolgi valovi pomenijo $x \ll 1$ in $e^x - 1 \approx x$. Tedaj je $j_\lambda \approx \dfrac{2\pi hc^2}{\lambda^5}\cdot\dfrac{\lambda kT}{hc} = \dfrac{2\pi ckT}{\lambda^4}$.« -/
theorem naloga2_klasicna (h c k T lam : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hl : 0 < lam) : Tendsto (fun x : ℝ => (rexp x - 1) / x) (𝓝[≠] 0) (𝓝 1) ∧
    2 * π * h * c ^ 2 / lam ^ 5 * (1 / (h * c / (lam * k * T))) = 2 * π * h * c ^ 2 / lam ^ 5 * (lam * k * T / (h * c)) ∧ 2 * π * h * c ^ 2 / lam ^ 5 * (lam * k * T / (h * c)) = klas c k T lam ∧
      Tendsto (fun l => planck h c k T l / klas c k T l) atTop (𝓝 1) := by
  refine ⟨?_, by rw [one_div_div], by unfold klas; field_simp, (zlom h c k T hh hc hk hT).1⟩
  have := ena_lim.inv₀ one_ne_zero
  simpa using this
example := naloga2_klasicna 1 1 1 2 3 one_pos one_pos one_pos two_pos three_pos
/-- Odgovor: oba zakona in limita.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga2-odgovor
besedilo: »$j = \sigma T^4$ in $\lambda_\mathrm{m}T = 2{,}90 \cdot 10^{-3}\,\mathrm{m\,K}$ sta posledici Planckovega zakona, klasična napoved pa njegova limita za $hc/\lambda \ll kT$.« -/
theorem naloga2_odgovor (T l : ℝ) (hT : 0 < T) (w : Vrh (planck hS cS kS T) l) : tok hS cS kS T = sig hS cS kS * T ^ 4 ∧ |l * T - 2.90 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧
    Tendsto (fun l => planck hS cS kS T l / klas cS kS T l) atTop (𝓝 1) := by
  refine ⟨stefan si.1 si.2.1 si.2.2.1 hT, ?_, (zlom _ _ _ T si.1 si.2.1 si.2.2.1 hT).1⟩
  have := abs_lt.1 (wienova_konstanta.1 T l hT w)
  rw [abs_lt]; norm_num at *; constructor <;> linarith
example := naloga2_odgovor 300 _ (by norm_num) (wien_je si.1 si.2.1 si.2.2.1 (by norm_num))

/-! ## Naloga 3: sevalni zasloni -/
/-- Neto tok med črnima ploščama: vsaka izseva σT⁴ in vpije vse, kar izseva druga.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-tok
besedilo: »neto gostota toka $q = \sigma(T_\mathrm{a}^4 - T_\mathrm{b}^4)$.« -/
theorem naloga3_tok (h c k Ta Tb q : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (ha : 0 < Ta) (hb : 0 < Tb) (hq : q = tok h c k Ta - tok h c k Tb) : q = sig h c k * (Ta ^ 4 - Tb ^ 4) := by
  rw [hq, tok, tok, stefan hh hc hk ha, stefan hh hc hk hb]; ring
example := naloga3_tok 1 1 1 3 2 _ one_pos one_pos one_pos three_pos two_pos rfl
/-- pomozno -/
theorem zasloni {T : ℕ → ℝ} {σ q : ℝ} {N : ℕ} (hσ : σ ≠ 0) (h : ∀ i ≤ N, q = σ * (T i ^ 4 - T (i + 1) ^ 4)) : (∀ i ≤ N, T i ^ 4 - T (i + 1) ^ 4 = q / σ) ∧ T 0 ^ 4 - T (N + 1) ^ 4 = (N + 1) * (q / σ) := by
  have a : ∀ i ≤ N, T i ^ 4 - T (i + 1) ^ 4 = q / σ := fun i hi => by rw [h i hi]; field_simp
  refine ⟨a, ?_⟩
  rw [← Finset.sum_range_sub' (fun i => T i ^ 4), Finset.sum_congr rfl fun i hi => a i (by simpa [Nat.lt_succ_iff] using hi)]
  simp
/-- Isti tok skozi vseh N + 1 vmesnih prostorov: vsota razlik.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-vsota
besedilo: »velja $T_{i}^4 - T_{i+1}^4 = \dfrac{q_N}{\sigma}$. Ko enačbe seštejemo, vmesne temperature odpadejo: $T_0^4 - T_{N+1}^4 = (N+1)\dfrac{q_N}{\sigma}$.« -/
theorem naloga3_vsota (T : ℕ → ℝ) (σ q : ℝ) (N : ℕ) (hσ : 0 < σ) (h : ∀ i ≤ N, q = σ * (T i ^ 4 - T (i + 1) ^ 4)) : (∀ i ≤ N, T i ^ 4 - T (i + 1) ^ 4 = q / σ) ∧ T 0 ^ 4 - T (N + 1) ^ 4 = (N + 1) * (q / σ) :=
  zasloni hσ.ne' h
/-- pomozno -/
theorem zasloni_je : ∀ i ≤ 3, (sigK * (1200 ^ 4 - 400 ^ 4) / 4) = sigK * ((fun i : ℕ => ((1200 : ℝ) ^ 4 - i * ((1200 ^ 4 - 400 ^ 4) / 4)) ^ (1 / 4 : ℝ)) i ^ 4 - (fun i : ℕ => ((1200 : ℝ) ^ 4 - i * ((1200 ^ 4 - 400 ^ 4) / 4)) ^ (1 / 4 : ℝ)) (i + 1) ^ 4) := by
  intro i hi
  have k : ∀ j : ℕ, j ≤ 4 → (((1200 : ℝ) ^ 4 - j * ((1200 ^ 4 - 400 ^ 4) / 4)) ^ (1 / 4 : ℝ)) ^ 4 = (1200 : ℝ) ^ 4 - j * ((1200 ^ 4 - 400 ^ 4) / 4) := fun j hj => by
    have : (j : ℝ) ≤ 4 := by exact_mod_cast hj
    have p : (0 : ℝ) ≤ (1200 : ℝ) ^ 4 - j * ((1200 ^ 4 - 400 ^ 4) / 4) := by norm_num; linarith
    exact (koren4 (Real.rpow_nonneg p _) p).2 rfl
  simp only
  rw [k i (by omega), k (i + 1) (by omega)]; push_cast; ring
example := naloga3_vsota _ _ _ 3 si.2.2.2 zasloni_je
/-- N zaslonov zmanjša tok na 1/(N + 1); q₀ je tok med istima stenama brez zaslonov.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-dokaz
besedilo: »$$q_N = \dfrac{\sigma(T_0^4 - T_{N+1}^4)}{N+1} = \dfrac{q_0}{N+1}$$« -/
theorem naloga3_dokaz (T : ℕ → ℝ) (σ q q₀ : ℝ) (N : ℕ) (hσ : 0 < σ) (h : ∀ i ≤ N, q = σ * (T i ^ 4 - T (i + 1) ^ 4)) (h0 : q₀ = σ * (T 0 ^ 4 - T (N + 1) ^ 4)) :
    q = σ * (T 0 ^ 4 - T (N + 1) ^ 4) / (N + 1) ∧ q = q₀ / (N + 1) := by
  have e : q = σ * (T 0 ^ 4 - T (N + 1) ^ 4) / (N + 1) := by rw [(zasloni hσ.ne' h).2]; field_simp
  exact ⟨e, by rw [h0]; exact e⟩
example := naloga3_dokaz _ _ _ _ 3 si.2.2.2 zasloni_je rfl
/-- Brez zaslonov.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-brez
besedilo: »$$\begin{aligned}q_0 &= 5{,}67 \cdot 10^{-8} \cdot (1200^4 - 400^4)\,\mathrm{W/m^2} \\ &\approx 1{,}16 \cdot 10^5\,\mathrm{W/m^2}\end{aligned}$$« -/
theorem naloga3_brez (q₀ Ta Tb : ℝ) (ha : Ta = 1200) (hb : Tb = 400) (h : q₀ = sigK * (Ta ^ 4 - Tb ^ 4)) : q₀ = 5.67 * 10 ^ (-8 : ℤ) * (1200 ^ 4 - 400 ^ 4) ∧ |q₀ - 1.16 * 10 ^ (5 : ℕ)| < 0.005 * 10 ^ (5 : ℕ) := by
  rw [h, ha, hb, abs_lt]; unfold sigK; norm_num
example := naloga3_brez _ _ _ rfl rfl rfl
/-- Trije zasloni med stenama pri 1200 K in 400 K (kW/m²).
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-trije
besedilo: »$$\begin{aligned}q_3 &= \dfrac{116{,}1}{4}\,\mathrm{kW/m^2} \\ &\approx 29{,}0\,\mathrm{kW/m^2}\end{aligned}$$« -/
theorem naloga3_trije (T : ℕ → ℝ) (q : ℝ) (h : ∀ i ≤ 3, q = sigK * (T i ^ 4 - T (i + 1) ^ 4)) (ha : T 0 = 1200) (hb : T 4 = 400) :
    |sigK * (T 0 ^ 4 - T 4 ^ 4) / 1000 - 116.1| < 0.05 ∧ |q / 1000 - 29.0| < 0.05 ∧ |116.1 / 4 - (29.0 : ℝ)| < 0.05 := by
  have e := (naloga3_dokaz T sigK q _ 3 si.2.2.2 h rfl).1
  norm_num at e
  rw [e, ha, hb, abs_lt, abs_lt, abs_lt]; unfold sigK; norm_num
/-- pomozno -/
theorem stene_je : (fun i : ℕ => ((1200 : ℝ) ^ 4 - i * ((1200 ^ 4 - 400 ^ 4) / 4)) ^ (1 / 4 : ℝ)) 0 = 1200 ∧ (fun i : ℕ => ((1200 : ℝ) ^ 4 - i * ((1200 ^ 4 - 400 ^ 4) / 4)) ^ (1 / 4 : ℝ)) 4 = 400 := by
  constructor
  · exact ((koren4 (by norm_num) (by norm_num)).1 (by norm_num)).symm
  · exact ((koren4 (by norm_num) (by norm_num)).1 (by norm_num)).symm
example := naloga3_trije _ _ zasloni_je stene_je.1 stene_je.2
/-- Prvi zaslon: T₁⁴.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-prvi
besedilo: »$$\begin{aligned}T_1^4 &= 1200^4 - \dfrac{1}{4}(1200^4 - 400^4) \\ &\approx 1{,}56 \cdot 10^{12}\end{aligned}$$« -/
theorem naloga3_prvi (T : ℕ → ℝ) (q : ℝ) (h : ∀ i ≤ 3, q = sigK * (T i ^ 4 - T (i + 1) ^ 4)) (ha : T 0 = 1200) (hb : T 4 = 400) :
    T 1 ^ 4 = 1200 ^ 4 - 1 / 4 * (1200 ^ 4 - 400 ^ 4) ∧ |T 1 ^ 4 - 1.56 * 10 ^ (12 : ℕ)| < 0.005 * 10 ^ (12 : ℕ) := by
  obtain ⟨a, b⟩ := zasloni si.2.2.2.ne' h
  have a0 := a 0 (by norm_num)
  norm_num at a0 b
  rw [ha, hb] at b
  rw [ha] at a0
  have e : T 1 ^ 4 = 1200 ^ 4 - 1 / 4 * (1200 ^ 4 - 400 ^ 4) := by norm_num at *; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩
example := naloga3_prvi _ _ zasloni_je stene_je.1 stene_je.2
/-- Temperatura prvega zaslona in odgovor.
trditev: UNI-ULFKKT-FIZ/sevanje#naloga3-odgovor
besedilo: »tok pade s $116$ na $29\,\mathrm{kW/m^2}$, prvi zaslon ima okoli $1120\,\mathrm{K}$« -/
theorem naloga3_odgovor (T : ℕ → ℝ) (q : ℝ) (h : ∀ i ≤ 3, q = sigK * (T i ^ 4 - T (i + 1) ^ 4)) (ha : T 0 = 1200) (hb : T 4 = 400) (h1 : 0 < T 1) :
    |sigK * (T 0 ^ 4 - T 4 ^ 4) / 1000 - 116| < 0.5 ∧ |q / 1000 - 29| < 0.5 ∧ |T 1 - 1118| < 0.5 ∧ |T 1 - 1120| < 5 := by
  obtain ⟨a, b, -⟩ := naloga3_trije T q h ha hb
  have e := (naloga3_prvi T q h ha hb).1
  have t : |T 1 - 1118| < 0.5 := by refine meja4 h1.le (by norm_num) ?_ ?_ <;> rw [e] <;> norm_num
  simp only [abs_lt] at *
  norm_num at a b t ⊢
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
example := naloga3_odgovor _ _ zasloni_je stene_je.1 stene_je.2 (Real.rpow_pos_of_pos (by norm_num) _)

/-! ## Drugače -/
/-- Ploščini pri 306 K: pod Planckovo krivuljo 497 W/m², klasična na (0, ∞) ni integrabilna.
trditev: UNI-ULFKKT-FIZ/sevanje#katastrofa
besedilo: »Ploščina pod polno črto je $497\,\mathrm{W/m^2}$, toliko kot $\sigma T^4$. Ploščina pod črtkano bi bila neskončna« -/
theorem katastrofa : |tok hS cS kS 306 - 497| < 0.5 ∧ tok hS cS kS 306 = sig hS cS kS * 306 ^ 4 ∧ ¬ IntegrableOn (klas cS kS 306) (Ioi 0) := by
  have e : tok hS cS kS 306 = sig hS cS kS * 306 ^ 4 := stefan si.1 si.2.1 si.2.2.1 (by norm_num)
  refine ⟨?_, e, ?_⟩
  · have := abs_lt.1 sig_si
    rw [e, abs_lt]; norm_num at *; constructor <;> linarith
  · intro q
    have p : 2 * π * cS * kS * 306 ≠ 0 := by have := si.2.1; have := si.2.2.1; positivity
    refine not_integrableOn_Ioi_rpow (-4) ?_
    refine IntegrableOn.congr_fun (f := fun x => 1 / (2 * π * cS * kS * 306) * klas cS kS 306 x) (q.const_mul _) (fun x hx => ?_) measurableSet_Ioi
    have hx : 0 < x := hx
    simp only [klas]
    rw [show (-4 : ℝ) = -((4 : ℕ) : ℝ) by norm_num, Real.rpow_neg hx.le, Real.rpow_natCast]
    generalize 2 * π * cS * kS * 306 = C at *
    field_simp
/-- Planckov zakon na enoto frekvence: j_ν = j_λ · |dλ/dν| pri λ = c/ν. -/
noncomputable def planckNu (h c k T ν : ℝ) : ℝ := planck h c k T (c / ν) * |deriv (fun ν => c / ν) ν|
/-- pomozno -/
theorem planckNu_x {h c k T ν : ℝ} (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (hν : 0 < ν) :
    planckNu h c k T ν = 2 * π * (k * T) ^ 3 / (h ^ 2 * c ^ 2) * ((h * ν / (k * T)) ^ 3 / (rexp (h * ν / (k * T)) - 1)) := by
  have d : deriv (fun ν => c / ν) ν = -(c / ν ^ 2) := by
    have := (hasDerivAt_inv hν.ne').const_mul c
    simp only [← div_eq_mul_inv] at this
    rw [this.deriv]; field_simp
  have e : h * c / (c / ν * k * T) = h * ν / (k * T) := by field_simp
  have := em1 (show 0 < h * ν / (k * T) by positivity)
  rw [planckNu, d, abs_neg, abs_of_pos (by positivity), planck, e]
  field_simp
/-- pomozno -/
theorem x3_obst : ∃ x : ℝ, 0 < x ∧ x = ((2 : ℕ) + 1) * (1 - rexp (-x)) ∧ 2.8205 < x ∧ x < 2.8215 := by
  have e3 : rexp 3 = rexp 1 ^ 3 := by rw [← Real.exp_nat_mul]; norm_num
  have l1 : 20.0855 < rexp 3 := by rw [e3]; exact lt_of_lt_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 3)
  have l2 : rexp 3 < 20.0856 := by rw [e3]; exact lt_of_le_of_lt (pow_le_pow_left₀ (by positivity) Real.exp_one_lt_d9.le 3) (by norm_num)
  have a1 : rexp (-2.8205) < 0.0598 := by
    rw [show (-2.8205 : ℝ) = 0.1795 - 3 by norm_num, Real.exp_sub, div_lt_iff₀ (by positivity)]
    have q : rexp 0.1795 < 1.2009 := by
      have := Real.add_one_le_exp (-(0.1795 / 8) : ℝ)
      have p := Real.exp_pos (0.1795 / 8 : ℝ)
      rw [Real.exp_neg, ← one_div, le_div_iff₀ p] at this
      have z : rexp 0.1795 = rexp (0.1795 / 8) ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
      have w : rexp (0.1795 / 8) ≤ 1.02296 := by norm_num at *; linarith
      rw [z]; exact lt_of_le_of_lt (pow_le_pow_left₀ p.le w 8) (by norm_num)
    norm_num at *; nlinarith
  have a2 : 0.0595 < rexp (-2.8215) := by
    rw [show (-2.8215 : ℝ) = 0.1785 - 3 by norm_num, Real.exp_sub, lt_div_iff₀ (by positivity)]
    have := exp_spodaj 0.1785 (by norm_num)
    norm_num at *; nlinarith
  obtain ⟨x, hx, e⟩ := intermediate_value_Ioo' (show (2.8205 : ℝ) ≤ 2.8215 by norm_num) (f := fun x => 3 * (1 - rexp (-x)) - x) (by fun_prop)
    (show (0 : ℝ) ∈ Ioo _ _ from ⟨by norm_num at a2 ⊢; linarith, by norm_num at a1 ⊢; linarith⟩)
  refine ⟨x, by linarith [hx.1], ?_, hx.1, hx.2⟩
  simp only at e; norm_num; linarith
/-- Vrh na enoto frekvence je pri x ≈ 2,821 (x = hν/(kT)), na enoto valovne dolžine pri x ≈ 4,965; zmnožek leg vrhov zato ni c.
trditev: UNI-ULFKKT-FIZ/sevanje#vrh-frekvenca
besedilo: »Če spekter narišemo na enoto frekvence, je vrh pri $x \approx 2{,}821$, ne pri $4{,}965$. Zato $\lambda_\mathrm{m}\nu_\mathrm{m} \ne c$.« -/
theorem vrh_frekvenca (h c k T ν l : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (hT : 0 < T) (n : Vrh (planckNu h c k T) ν) (w : Vrh (planck h c k T) l) :
    |h * ν / (k * T) - 2.821| < 0.0005 ∧ |h * c / (l * k * T) - 4.965| < 0.0005 ∧ l * ν ≠ c := by
  obtain ⟨x, x0, xe, x1, x2⟩ := x3_obst
  obtain ⟨n0, n1⟩ := n
  obtain ⟨-, -, m1, m2⟩ := xm_l
  have A : 0 < 2 * π * (k * T) ^ 3 / (h ^ 2 * c ^ 2) := by positivity
  have e : h * ν / (k * T) = x := by
    refine (vrh_g_iff 2 x0 xe _).1 ⟨by positivity, fun y hy => ?_⟩
    have := n1 (y * (k * T) / h) (by positivity)
    rw [planckNu_x hh hc hk hT (by positivity), planckNu_x hh hc hk hT n0, show h * (y * (k * T) / h) / (k * T) = y by field_simp] at this
    exact le_of_mul_le_mul_left this A
  have f := ((wien hh hc hk hT).1 w).2
  have m0 := xm_l.1
  have l0 := w.1
  have g : h * c / (l * k * T) = xm := by rw [show l * k * T = l * T * k by ring, f]; field_simp
  rw [e, g]
  refine ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith, by linarith⟩, fun q => ?_⟩
  have : h * c / (l * k * T) = h * ν / (k * T) := by rw [← q]; field_simp
  rw [e, g] at this; linarith
/-- pomozno -/
theorem vrhNu_je : ∃ ν, Vrh (planckNu 1 1 1 2) ν := by
  obtain ⟨x, x0, xe, -⟩ := x3_obst
  refine ⟨x * 2, by positivity, fun y hy => ?_⟩
  rw [planckNu_x one_pos one_pos one_pos two_pos hy, planckNu_x one_pos one_pos one_pos two_pos (by positivity)]
  have := ((vrh_g_iff 2 x0 xe _).2 rfl).2 (1 * y / (1 * 2)) (by positivity)
  rw [show 1 * (x * 2) / (1 * 2) = x by ring]
  exact mul_le_mul_of_nonneg_left this (by positivity)
example := vrh_frekvenca 1 1 1 2 _ _ one_pos one_pos one_pos two_pos vrhNu_je.choose_spec (wien_je one_pos one_pos one_pos two_pos)
/-- Sivi plošči: tok J₁ s prve plošče je njeno sevanje in odbiti del toka z druge, enako J₂; razlika je neto tok.
trditev: UNI-ULFKKT-FIZ/sevanje#sivi-plosci
besedilo: »Med dvema velikima vzporednima sivima ploščama tok med črnima pomnožimo s faktorjem $\dfrac{1}{1/\varepsilon_1 + 1/\varepsilon_2 - 1}$« -/
theorem sivi_plosci (ε₁ ε₂ B₁ B₂ J₁ J₂ : ℝ) (h1 : 0 < ε₁) (h1' : ε₁ ≤ 1) (h2 : 0 < ε₂) (h2' : ε₂ ≤ 1) (e1 : J₁ = ε₁ * B₁ + (1 - ε₁) * J₂) (e2 : J₂ = ε₂ * B₂ + (1 - ε₂) * J₁) :
    J₁ - J₂ = (B₁ - B₂) * (1 / (1 / ε₁ + 1 / ε₂ - 1)) := by
  have a : 1 ≤ 1 / ε₁ := by rw [le_div_iff₀ h1]; linarith
  have b : 1 ≤ 1 / ε₂ := by rw [le_div_iff₀ h2]; linarith
  have p : 0 < 1 / ε₁ + 1 / ε₂ - 1 := by linarith
  have q : 1 / ε₁ + 1 / ε₂ - 1 = (ε₂ + ε₁ - ε₁ * ε₂) / (ε₁ * ε₂) := by field_simp
  rw [mul_one_div, eq_div_iff p.ne', q, mul_div_assoc', div_eq_iff (by positivity)]
  linear_combination ε₂ * e1 - ε₁ * e2
example := sivi_plosci 0.5 1 4 2 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/
/-- Vrhova pri 5 in 10 μm: temperaturi in tokova.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-vrhova
besedilo: »Vrhova sta pri $5$ in $10\,\mu\mathrm{m}$, zato je po Wienu $T_\mathrm{A} = 2T_\mathrm{B}$. Po Stefanu je razmerje tokov $2^4 = 16$.« -/
theorem kviz_vrhova (h c k TA TB : ℝ) (hh : 0 < h) (hc : 0 < c) (hk : 0 < k) (ha : 0 < TA) (hb : 0 < TB) (wa : Vrh (planck h c k TA) (5 * 10 ^ (-6 : ℤ))) (wb : Vrh (planck h c k TB) (10 * 10 ^ (-6 : ℤ))) :
    TA = 2 * TB ∧ tok h c k TA / tok h c k TB = 2 ^ 4 ∧ (2 : ℝ) ^ 4 = 16 := by
  have a := ((wien hh hc hk ha).1 wa).2
  rw [← ((wien hh hc hk hb).1 wb).2] at a
  have e : TA = 2 * TB := by norm_num at a; linarith
  have := sig_poz hh hc hk
  refine ⟨e, ?_, by norm_num⟩
  rw [tok, tok, stefan hh hc hk ha, stefan hh hc hk hb, e]; field_simp
/-- pomozno -/
theorem vrh_pri {l : ℝ} (hl : 0 < l) : 0 < 1 / (xm * l) ∧ Vrh (planck 1 1 1 (1 / (xm * l))) l := by
  have := xm_l.1
  have p : 0 < 1 / (xm * l) := by positivity
  exact ⟨p, (wien one_pos one_pos one_pos p).2 ⟨hl, by field_simp⟩⟩
example := kviz_vrhova 1 1 1 _ _ one_pos one_pos one_pos ((vrh_pri (by norm_num)).1) ((vrh_pri (by norm_num)).1) ((vrh_pri (by norm_num)).2) ((vrh_pri (by norm_num)).2)
/-- S stopinjami Celzija dobiš 78,3; prava lega je drugje.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-celzij
besedilo: »V Wienov zakon si vstavil stopinje Celzija. Potrebuješ kelvine: $37 + 273 = 310$.« -/
theorem kviz_celzij (l l' : ℝ) (w : l * kelvin 37 = 2898) (n : l' * 37 = 2898) : kelvin 37 = 310 ∧ |l' - 78.3| < 0.05 ∧ l' ≠ l := by
  have k : kelvin 37 = 310 := by unfold kelvin; norm_num
  rw [k] at w
  rw [vrh_l (by norm_num) w, vrh_l (by norm_num) n, abs_lt]; norm_num [k]
example := kviz_celzij (2898 / 310) (2898 / 37) (by unfold kelvin; norm_num) (by norm_num)
/-- Obrnjen ulomek da 0,107; prava lega je drugje.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-obrnjen
besedilo: »Obrnil si ulomek: $\lambda_\mathrm{m} = k_\mathrm{W}/T$, ne $T/k_\mathrm{W}$.« -/
theorem kviz_obrnjen (l T K : ℝ) (hT : 0 < T) (hK : 0 < K) (w : l * T = K) : l = K / T ∧ (l = T / K ↔ T = K) ∧ |kelvin 37 / 2898 - 0.107| < 0.0005 := by
  have e : l = K / T := by rw [← w]; field_simp
  refine ⟨e, ?_, by unfold kelvin; rw [abs_lt]; norm_num⟩
  rw [e, div_eq_div_iff hT.ne' hK.ne']
  constructor
  · intro q; exact ((mul_self_inj hK.le hT.le).1 q).symm
  · rintro rfl; rfl
example := kviz_obrnjen (2898 / 310) 310 2898 (by norm_num) (by norm_num) (by norm_num)
/-- Površina telesa pri 37 °C.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-telo
besedilo: »$\lambda_\mathrm{m} = \dfrac{2898}{310}\,\mu\mathrm{m} \approx 9{,}35\,\mu\mathrm{m}$, srednje infrardeče območje« -/
theorem kviz_telo (l T : ℝ) (hT : T = kelvin 37) (w : l * T = 2898) : l = 2898 / 310 ∧ |l - 9.35| < 0.005 ∧ 3 < l ∧ l < 50 := by
  unfold kelvin at hT; norm_num at hT; rw [vrh_l (by rw [hT]; norm_num) w, hT, abs_lt]; norm_num
example := kviz_telo (2898 / 310) (kelvin 37) rfl (by unfold kelvin; norm_num)
/-- Vidni foton z 2 eV in toplotna energija pri 310 K (elektronvolt je 1,602·10⁻¹⁹ J).
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-tema
besedilo: »Vidni foton ima okoli $2\,\mathrm{eV}$, $kT$ pri $310\,\mathrm{K}$ pa le okoli $0{,}027\,\mathrm{eV}$. Planckov faktor $1/(e^x - 1)$ je pri $x \approx 75$ neizmerno majhen.« -/
theorem kviz_tema (E x : ℝ) (hE : E = kS * 310 / (1.602 * 10 ^ (-19 : ℤ))) (hx : x = 2 / E) : |E - 0.027| < 0.0005 ∧ |x - 75| < 0.5 ∧ 1 / (rexp x - 1) < 10 ^ (-31 : ℤ) := by
  have e1 : E = 1.380649 * 10 ^ (-23 : ℤ) * 310 / (1.602 * 10 ^ (-19 : ℤ)) := by rw [hE, kS]
  have b : |x - 75| < 0.5 := by rw [hx, e1, abs_lt]; norm_num
  refine ⟨by rw [e1, abs_lt]; norm_num, b, ?_⟩
  have q : (10 : ℝ) ^ (31 : ℕ) + 1 < rexp x := by
    calc (10 : ℝ) ^ (31 : ℕ) + 1 < 2.7182818283 ^ 74 := by norm_num
      _ ≤ rexp 1 ^ 74 := pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le 74
      _ = rexp 74 := by rw [← Real.exp_nat_mul]; norm_num
      _ ≤ rexp x := Real.exp_le_exp.2 (by linarith [(abs_lt.1 b).1])
  have p : (0 : ℝ) < 10 ^ (31 : ℕ) := by positivity
  rw [show (10 : ℝ) ^ (-31 : ℤ) = 1 / 10 ^ (31 : ℕ) by rw [zpow_neg, one_div]; norm_cast, one_div_lt_one_div (by linarith) p]
  linarith
example := kviz_tema _ _ rfl rfl
/-- 81-krat večji tok z iste plošče.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-81
besedilo: »$\left(\dfrac{T}{300\,\mathrm{K}}\right)^4 = 81$, zato $T = 3 \cdot 300\,\mathrm{K} = 900\,\mathrm{K}$.« -/
theorem kviz_81 (ε S T : ℝ) (hε : 0 < ε) (hS : 0 < S) (hT : 0 < T) : ε * sigK * S * T ^ 4 = 81 * (ε * sigK * S * 300 ^ 4) ↔ (T / 300) ^ 4 = 81 ∧ T = 3 * 300 ∧ T = 900 := by
  have s := si.2.2.2
  have k : (T / 300) ^ 4 = 81 ↔ T = 900 := by
    rw [show (81 : ℝ) = 3 ^ 4 by norm_num, pow_left_inj₀ (by positivity) (by norm_num) (by norm_num), div_eq_iff (by norm_num)]; norm_num
  constructor
  · intro q
    have p : ε * sigK * S ≠ 0 := by positivity
    have q' : T ^ 4 = 81 * 300 ^ 4 := mul_left_cancel₀ p (by linarith)
    have r : (T / 300) ^ 4 = 81 := by rw [div_pow, q']; norm_num
    exact ⟨r, by rw [k.1 r]; norm_num, k.1 r⟩
  · rintro ⟨-, -, rfl⟩; ring
example := kviz_81 0.9 2 900 (by norm_num) two_pos (by norm_num)
/-- Kvadratni koren bi dal 2700 K; pravi je četrti.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-kvadratni
besedilo: »Vzel si kvadratni koren. Potrebuješ četrtega: $\sqrt[4]{81} = 3$.« -/
theorem kviz_kvadratni : √81 * 300 = 2700 ∧ (√81 * 300 / 300) ^ 4 ≠ 81 ∧ (81 : ℝ) ^ (1 / 4 : ℝ) = 3 := by
  have a : √81 = 9 := by rw [show (81 : ℝ) = 9 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [a]
  exact ⟨by norm_num, by norm_num, ((koren4 (by norm_num) (by norm_num)).1 (by norm_num)).symm⟩
/-- Pirometer, nastavljen na ε = 1: prikazana temperatura.
trditev: UNI-ULFKKT-FIZ/sevanje#kviz-pirometer
besedilo: »Velja $\sigma T_\mathrm{p}^4 = 0{,}3\,\sigma T^4$, torej $T_\mathrm{p} = \sqrt[4]{0{,}3} \cdot 1200\,\mathrm{K} \approx 0{,}74 \cdot 1200\,\mathrm{K} \approx 888\,\mathrm{K}$« -/
theorem kviz_pirometer (Tp T : ℝ) (hp : 0 < Tp) (hT : T = 1200) (h : sigK * Tp ^ 4 = 0.3 * sigK * T ^ 4) :
    Tp = (0.3 : ℝ) ^ (1 / 4 : ℝ) * 1200 ∧ |(0.3 : ℝ) ^ (1 / 4 : ℝ) - 0.74| < 0.005 ∧ (0.74 : ℝ) * 1200 = 888 ∧ |Tp - 888| < 0.5 := by
  have s := si.2.2.2
  have e : (Tp / 1200) ^ 4 = 0.3 := by
    have : Tp ^ 4 = 0.3 * T ^ 4 := mul_left_cancel₀ s.ne' (by linarith)
    rw [div_pow, this, hT]; norm_num
  have a := (koren4 (show 0 ≤ Tp / 1200 by positivity) (by norm_num)).1 e
  refine ⟨by rw [← a]; field_simp, ?_, by norm_num, ?_⟩
  · rw [← a]; refine meja4 (by positivity) (by norm_num) ?_ ?_ <;> rw [e] <;> norm_num
  · have e' : Tp ^ 4 = 0.3 * 1200 ^ 4 := by rw [← e]; field_simp
    refine meja4 hp.le (by norm_num) ?_ ?_ <;> rw [e'] <;> norm_num
/-- pomozno -/
theorem pirometer_je : 0 < (0.3 * sigK * 1200 ^ 4 / sigK) ^ (1 / 4 : ℝ) ∧ sigK * ((0.3 * sigK * 1200 ^ 4 / sigK) ^ (1 / 4 : ℝ)) ^ 4 = 0.3 * sigK * 1200 ^ 4 := by
  have := si.2.2.2
  exact koren_je this (by positivity)
example := kviz_pirometer _ _ pirometer_je.1 rfl pirometer_je.2

end Evklid.Lekcije.UNI_ULFKKT_FIZ.Sevanje
