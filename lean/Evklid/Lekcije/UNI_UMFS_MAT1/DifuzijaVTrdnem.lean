/-
vir: content/lessons/UNI-UMFS-MAT1/difuzija-v-trdnem.md
sha256: 1caa8773577f23d1ffdb816fd3ec496e5fffaba13ba667289b502341688134b8
Model: vse količine so v osnovnih enotah SI (koncentracija v kg/m³ ali v odstotkih, razdalja v m, čas v s, temperatura v K). 1. Fickov zakon J = −D·∂C/∂x je v izreku `fick_1` izpeljan kot limita
modela skokov med sosednjima ravninama, drugje je predpostavka. 2. Fickov zakon sledi iz njega in iz ohranitve snovi v vsaki plasti. Funkcija napake `erf` je definirana z integralom; rešitev za debel
kos (`profil`) je dokazano rešitev 2. Fickovega zakona z robnim in začetnim pogojem. D = D₀e^(−Q/RT) (`Dif`) je delež atomov z energijo nad Q pri Boltzmannovi porazdelitvi, pomnožen z D₀.
Q in D₀ nista odvisna od temperature. »≈« so meje na pol enote zadnjega zapisanega mesta, za natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: enoličnost rešitve v debelem kosu, vakančna in intersticijska difuzija, izmerjene vrednosti (D₀, Q, tabela D), poskus z želejem, preostale vrednosti tabele erf, uporaba v stroki, balon s helijem, risba, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFS_MAT1.DifuzijaVTrdnem

open Real MeasureTheory Set Filter Topology

/-! ## Orodje -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- pomozno -/
theorem kor {x a e : ℝ} (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- pomozno -/
theorem vsota7 (y : ℝ) : ∑ i ∈ Finset.range 7, y ^ i / (i.factorial : ℝ) = 1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 / 24 + y ^ 5 / 120 + y ^ 6 / 720 := by
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
  norm_num

/-- Spodnja meja za eˣ, ko je x ≥ N + y.
pomozno -/
theorem exp_dol {x : ℝ} (N : ℕ) (y : ℝ) {l : ℝ} (h : N + y ≤ x) (hy : 0 ≤ y) (hl : l < 2.7182818283 ^ N * (1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 / 24 + y ^ 5 / 120 + y ^ 6 / 720)) :
    l < exp x := by
  refine hl.trans_le (le_trans ?_ (exp_le_exp.2 h))
  rw [exp_add, ← vsota7, show (N : ℝ) = N * 1 by ring, exp_nat_mul]
  have a := exp_one_gt_d9.le
  have b := Real.sum_le_exp_of_nonneg hy 7
  have : 0 ≤ ∑ i ∈ Finset.range 7, y ^ i / (i.factorial : ℝ) := Finset.sum_nonneg fun i _ => by positivity
  gcongr

/-- Zgornja meja za eˣ, ko je x ≤ N + y, 0 ≤ y ≤ 1.
pomozno -/
theorem exp_gor {x : ℝ} (N : ℕ) (y : ℝ) {u : ℝ} (h : x ≤ N + y) (hy : 0 ≤ y) (h1 : y ≤ 1)
    (hu : 2.7182818286 ^ N * (1 + y + y ^ 2 / 2 + y ^ 3 / 6 + y ^ 4 / 24 + y ^ 5 / 120 + y ^ 6 / 720 + y ^ 7 / 4410) < u) : exp x < u := by
  refine lt_of_le_of_lt ((exp_le_exp.2 h).trans ?_) hu
  rw [exp_add, ← vsota7, show (N : ℝ) = N * 1 by ring, exp_nat_mul]
  have a := exp_one_lt_d9.le
  have b := Real.exp_bound' hy h1 (n := 7) (by norm_num)
  have c : y ^ 7 * ((7 : ℕ) + 1) / ((Nat.factorial 7 : ℕ) * (7 : ℕ)) = y ^ 7 / 4410 := by norm_num [Nat.factorial]; ring
  rw [c] at b
  gcongr

/-- Meji za e⁻ˣ iz mej za eˣ.
pomozno -/
theorem exp_minus {x l u a b : ℝ} (h1 : l < exp x) (h2 : exp x < u) (hl : 0 < l) (ha : a * u ≤ 1) (h0 : 0 < a) (hb : 1 ≤ b * l) : a < exp (-x) ∧ exp (-x) < b := by
  have p := exp_pos x
  have q := exp_pos (-x)
  have e : exp (-x) * exp x = 1 := by rw [← exp_add]; simp
  constructor
  · by_contra h; nlinarith [mul_lt_mul_of_pos_left h2 h0]
  · by_contra h
    have : 0 < b := by by_contra hb'; nlinarith
    nlinarith [mul_lt_mul_of_pos_left h1 this]

/-- Difuzijski koeficient pri temperaturi T. -/
noncomputable def Dif (D₀ Q R T : ℝ) : ℝ := D₀ * exp (-Q / (R * T))

/-- pomozno -/
theorem razmerje {D₀ : ℝ} (hD : D₀ ≠ 0) (Q R T S : ℝ) : Dif D₀ Q R T / Dif D₀ Q R S = exp (Q / R * (1 / S - 1 / T)) := by
  rw [Dif, Dif, mul_div_mul_left _ _ hD, ← exp_sub]
  congr 1
  rw [mul_sub, div_mul_div_comm, div_mul_div_comm, mul_one, neg_div, neg_div]; ring

/-- Funkcija napake. -/
noncomputable def erf (z : ℝ) : ℝ := 2 / √π * ∫ u in (0 : ℝ)..z, exp (-u ^ 2)

/-- pomozno -/
theorem zvezna_g : Continuous fun u : ℝ => exp (-u ^ 2) := by fun_prop

/-- pomozno -/
theorem erf_odvod (z : ℝ) : HasDerivAt erf (2 / √π * exp (-z ^ 2)) z :=
  (intervalIntegral.integral_hasDerivAt_right (zvezna_g.intervalIntegrable 0 z) zvezna_g.stronglyMeasurable.stronglyMeasurableAtFilter zvezna_g.continuousAt).const_mul _

/-- pomozno -/
theorem spi : 0 < √π := Real.sqrt_pos.2 pi_pos

/-- pomozno -/
theorem erf_narasca : StrictMono erf := strictMono_of_deriv_pos fun z => by
  rw [(erf_odvod z).deriv]; have := spi; positivity

/-- pomozno -/
theorem erf_nic : erf 0 = 0 := by simp [erf]

/-- pomozno -/
theorem erf_limita : Tendsto erf atTop (𝓝 1) := by
  have g : IntegrableOn (fun u : ℝ => exp (-u ^ 2)) (Ioi 0) := by simpa using (integrable_exp_neg_mul_sq (b := 1) one_pos).integrableOn
  have t := (intervalIntegral_tendsto_integral_Ioi 0 g tendsto_id).const_mul (2 / √π)
  have e : 2 / √π * ∫ u in Ioi (0 : ℝ), exp (-u ^ 2) = 1 := by
    have := integral_gaussian_Ioi 1
    simp only [neg_mul, one_mul, div_one] at this
    rw [this]; have := spi; field_simp
  rw [e] at t
  exact t

/-- Vrsta za erf na [0, 1] z oceno napake.
pomozno -/
theorem erf_vrsta {z : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) : |(∫ u in (0 : ℝ)..z, exp (-u ^ 2)) - (z - z ^ 3 / 3 + z ^ 5 / 10 - z ^ 7 / 42)| ≤ 5 / 864 * z ^ 9 := by
  have p : ∫ u in (0 : ℝ)..z, (1 - u ^ 2 + u ^ 4 / 2 - u ^ 6 / 6) = z - z ^ 3 / 3 + z ^ 5 / 10 - z ^ 7 / 42 := by
    have d : ∀ u ∈ uIcc 0 z, HasDerivAt (fun u : ℝ => u - u ^ 3 / 3 + u ^ 5 / 10 - u ^ 7 / 42) (1 - u ^ 2 + u ^ 4 / 2 - u ^ 6 / 6) u := fun u _ => by
      refine ((((hasDerivAt_id' u).sub ((hasDerivAt_pow 3 u).div_const 3)).add ((hasDerivAt_pow 5 u).div_const 10)).sub ((hasDerivAt_pow 7 u).div_const 42)).congr_deriv ?_
      norm_num; ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (Continuous.intervalIntegrable (by fun_prop) _ _)]; ring
  have q : ∫ u in (0 : ℝ)..z, 5 / 96 * u ^ 8 = 5 / 864 * z ^ 9 := by rw [intervalIntegral.integral_const_mul, integral_pow]; norm_num; ring
  rw [← p, ← intervalIntegral.integral_sub (zvezna_g.intervalIntegrable _ _) (Continuous.intervalIntegrable (by fun_prop) _ _), ← q, ← Real.norm_eq_abs]
  refine intervalIntegral.norm_integral_le_of_norm_le h0 (ae_of_all _ fun u hu => ?_) (Continuous.intervalIntegrable (by fun_prop) _ _)
  have a : |(-u ^ 2)| ≤ 1 := by rw [abs_neg, abs_of_nonneg (sq_nonneg u)]; nlinarith [hu.1, hu.2]
  have b := Real.exp_bound a (n := 4) (by norm_num)
  have c : ∑ m ∈ Finset.range 4, (-u ^ 2) ^ m / (m.factorial : ℝ) = 1 - u ^ 2 + u ^ 4 / 2 - u ^ 6 / 6 := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]; norm_num; ring
  have d : |(-u ^ 2)| ^ 4 * ((Nat.succ 4 : ℕ) / ((Nat.factorial 4 : ℕ) * (4 : ℕ)) : ℝ) = 5 / 96 * u ^ 8 := by
    rw [abs_neg, abs_of_nonneg (sq_nonneg u)]; norm_num [Nat.factorial]; ring
  rw [c, d] at b
  exact b

/-- pomozno -/
theorem spi_meji : 1.77245 < √π ∧ √π < 1.77246 := by
  have p := pi_meji
  have := abs_lt.1 (kor (x := π) (a := 1.772455) (e := 0.000005) (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num; linarith))
  constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem erf_meji {z l u : ℝ} (h0 : 0 ≤ z) (h1 : z ≤ 1) (hl : l * 1.77246 < 2 * (z - z ^ 3 / 3 + z ^ 5 / 10 - z ^ 7 / 42 - 5 / 864 * z ^ 9)) (hl0 : 0 ≤ l)
    (hu : 2 * (z - z ^ 3 / 3 + z ^ 5 / 10 - z ^ 7 / 42 + 5 / 864 * z ^ 9) < u * 1.77245) (hu0 : 0 ≤ u) : l < erf z ∧ erf z < u := by
  have v := abs_le.1 (erf_vrsta h0 h1)
  have s := spi_meji
  rw [erf, div_mul_eq_mul_div, lt_div_iff₀ spi, div_lt_iff₀ spi]
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left s.2.le hl0, v.1]
  · nlinarith [mul_le_mul_of_nonneg_left s.1.le hu0, v.2]

/-- pomozno -/
theorem erf_obrat {a b v : ℝ} (h1 : erf a < v) (h2 : v < erf b) : (∃! z, erf z = v) ∧ ∀ z, erf z = v → a < z ∧ z < b := by
  have ab : a < b := erf_narasca.lt_iff_lt.1 (h1.trans h2)
  have c : ContinuousOn erf (Icc a b) := fun x _ => (erf_odvod x).continuousAt.continuousWithinAt
  obtain ⟨z, -, hz⟩ := intermediate_value_Icc ab.le c ⟨h1.le, h2.le⟩
  refine ⟨⟨z, hz, fun w hw => erf_narasca.injective (hw.trans hz.symm)⟩, fun w hw => ?_⟩
  rw [← hw] at h1 h2
  exact ⟨erf_narasca.lt_iff_lt.1 h1, erf_narasca.lt_iff_lt.1 h2⟩

/-- Koncentracija v globini x po času t: površina Cₛ, začetna koncentracija C₀. -/
noncomputable def profil (D C₀ Cs t x : ℝ) : ℝ := C₀ + (Cs - C₀) * (1 - erf (x / (2 * √(D * t))))

/-- Izpolnjen 2. Fickov zakon za t > 0: odvod po času je D-kratnik drugega odvoda po globini. -/
def Fick2 (D : ℝ) (C : ℝ → ℝ → ℝ) : Prop :=
  ∃ Cx Cxx : ℝ → ℝ → ℝ, ∀ t > 0, ∀ x, HasDerivAt (C t) (Cx t x) x ∧ HasDerivAt (Cx t) (Cxx t x) x ∧ HasDerivAt (fun s => C s x) (D * Cxx t x) t

/-- pomozno -/
theorem profil_fick {D C₀ Cs : ℝ} (hD : 0 < D) : Fick2 D (profil D C₀ Cs) := by
  have sp := spi
  refine ⟨fun t x => -((Cs - C₀) * (2 / √π * exp (-(x / (2 * √(D * t))) ^ 2) * (1 / (2 * √(D * t))))),
    fun t x => -((Cs - C₀) * (2 / √π * (exp (-(x / (2 * √(D * t))) ^ 2) * -(2 * (x / (2 * √(D * t))) * (1 / (2 * √(D * t))))) * (1 / (2 * √(D * t))))), fun t ht x => ?_⟩
  have p : 0 < D * t := mul_pos hD ht
  have w : 0 < √(D * t) := Real.sqrt_pos.2 p
  have dz : HasDerivAt (fun y => y / (2 * √(D * t))) (1 / (2 * √(D * t))) x := (hasDerivAt_id' x).div_const _
  refine ⟨?_, ?_, ?_⟩
  · exact ((((erf_odvod _).comp x dz).const_sub 1).const_mul (Cs - C₀)).const_add C₀ |>.congr_deriv (by ring)
  · have e : HasDerivAt (fun y => exp (-(y / (2 * √(D * t))) ^ 2)) (exp (-(x / (2 * √(D * t))) ^ 2) * -(2 * (x / (2 * √(D * t))) * (1 / (2 * √(D * t))))) x := by
      refine ((dz.pow 2).neg.exp).congr_deriv ?_
      norm_num
    exact ((((e.const_mul (2 / √π)).mul_const (1 / (2 * √(D * t)))).const_mul (Cs - C₀)).neg)
  · have ds : HasDerivAt (fun s => √(D * s)) (D / (2 * √(D * t))) t := by simpa using ((hasDerivAt_id' t).const_mul D).sqrt p.ne'
    have dw : HasDerivAt (fun s => x / (2 * √(D * s))) ((0 * (2 * √(D * t)) - x * (2 * (D / (2 * √(D * t))))) / (2 * √(D * t)) ^ 2) t :=
      (hasDerivAt_const t x).div (ds.const_mul 2) (by positivity)
    refine ((((erf_odvod _).comp t dw).const_sub 1).const_mul (Cs - C₀)).const_add C₀ |>.congr_deriv ?_
    field_simp
    ring

/-- pomozno -/
theorem profil_rob (D C₀ Cs t : ℝ) : profil D C₀ Cs t 0 = Cs := by simp [profil, erf_nic]

/-- pomozno -/
theorem profil_zacetek {D C₀ Cs x : ℝ} (hD : 0 < D) (hx : 0 < x) : Tendsto (fun t => profil D C₀ Cs t x) (𝓝[>] 0) (𝓝 C₀) := by
  have a : Tendsto (fun t => 2 * √(D * t)) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : Continuous fun t => 2 * √(D * t) := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact mem_Ioi.2 (mul_pos two_pos (Real.sqrt_pos.2 (mul_pos hD ht)))
  have b : Tendsto (fun t => x / (2 * √(D * t))) (𝓝[>] 0) atTop := by
    simp only [div_eq_mul_inv]; exact (tendsto_inv_nhdsGT_zero.comp a).const_mul_atTop hx
  simpa [profil] using (((erf_limita.comp b).const_sub 1).const_mul (Cs - C₀)).const_add C₀

/-- pomozno -/
theorem profil_globoko {D C₀ Cs t : ℝ} (hD : 0 < D) (ht : 0 < t) : Tendsto (profil D C₀ Cs t) atTop (𝓝 C₀) := by
  have w : 0 < 2 * √(D * t) := mul_pos two_pos (Real.sqrt_pos.2 (mul_pos hD ht))
  have k := (((erf_limita.comp (tendsto_id.atTop_div_const w)).const_sub 1).const_mul (Cs - C₀)).const_add C₀
  simp only [sub_self, mul_zero, add_zero] at k
  exact k

/-- pomozno -/
theorem profil_delez {D C₀ Cs t x : ℝ} (h : Cs ≠ C₀) : (profil D C₀ Cs t x - C₀) / (Cs - C₀) = 1 - erf (x / (2 * √(D * t))) := by
  have : Cs - C₀ ≠ 0 := sub_ne_zero.2 h
  rw [profil]; field_simp; ring

/-- Enačba za čas.
pomozno -/
theorem cas {x D t z : ℝ} (hx : 0 < x) (hD : 0 < D) (ht : 0 < t) (hz : 0 < z) : z = x / (2 * √(D * t)) ↔ t = x ^ 2 / (4 * D * z ^ 2) := by
  have w : 0 < √(D * t) := Real.sqrt_pos.2 (mul_pos hD ht)
  have s := Real.sq_sqrt (mul_pos hD ht).le
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  have k : z * (2 * √(D * t)) = x ↔ (z * (2 * √(D * t))) ^ 2 = x ^ 2 := (pow_left_inj₀ (by positivity) hx.le two_ne_zero).symm
  rw [k, mul_pow, mul_pow, s]
  constructor <;> intro h <;> linarith

/-- Enaka koncentracija ob dveh časih (in koeficientih): produkti Dt so v razmerju kvadratov globin.
pomozno -/
theorem globini {C₀ Cs D E t u x y : ℝ} (h : Cs ≠ C₀) (hD : 0 < D) (hE : 0 < E) (ht : 0 < t) (hu : 0 < u) (hx : 0 < x) :
    profil D C₀ Cs t x = profil E C₀ Cs u y ↔ y / x = √(E * u / (D * t)) := by
  have w := Real.sqrt_pos.2 (mul_pos hD ht)
  have v := Real.sqrt_pos.2 (mul_pos hE hu)
  have a : profil D C₀ Cs t x = profil E C₀ Cs u y ↔ x / (2 * √(D * t)) = y / (2 * √(E * u)) := by
    rw [profil, profil, add_right_inj, mul_right_inj' (sub_ne_zero.2 h), sub_right_inj, erf_narasca.injective.eq_iff]
  rw [a, Real.sqrt_div (mul_pos hE hu).le, div_eq_div_iff (by positivity) (by positivity), div_eq_div_iff hx.ne' w.ne']
  constructor <;> intro h <;> linarith

/-- Profil v plasti med x₁ in x₂ z drugim odvodom 0 ima povsod isti odvod in je premica.
pomozno -/
theorem premica {C G : ℝ → ℝ} {x₁ x₂ : ℝ} (h : x₁ < x₂) (h1 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt C (G x) (Icc x₁ x₂) x)
    (h2 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt G 0 (Icc x₁ x₂) x) :
    ∀ x ∈ Icc x₁ x₂, G x = (C x₂ - C x₁) / (x₂ - x₁) ∧ C x = C x₁ + (C x₂ - C x₁) / (x₂ - x₁) * (x - x₁) := by
  have k : ∀ f : ℝ → ℝ, (∀ x ∈ Icc x₁ x₂, HasDerivWithinAt f 0 (Icc x₁ x₂) x) → ∀ x ∈ Icc x₁ x₂, f x = f x₁ := fun f hf x hx => by
    have := (convex_Icc x₁ x₂).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) hf (by simp) (x := x₁) (y := x) ⟨le_rfl, h.le⟩ hx
    rw [zero_mul, norm_le_zero_iff] at this
    linarith
  have g := k G h2
  have c := k (fun x => C x - G x₁ * x) fun x hx => by
    refine ((h1 x hx).sub (((hasDerivAt_id' x).const_mul (G x₁)).hasDerivWithinAt)).congr_deriv ?_
    rw [g x hx]; ring
  have p : x₂ - x₁ ≠ 0 := by linarith
  have e := c x₂ ⟨h.le, le_rfl⟩
  have n : G x₁ = (C x₂ - C x₁) / (x₂ - x₁) := by rw [eq_div_iff p]; linarith
  intro x hx
  refine ⟨by rw [g x hx, n], ?_⟩
  have := c x hx
  rw [← n]; linarith

/-- Zgled: linearni profil v plasti.
pomozno -/
theorem premica_zgled (a b s t : ℝ) : (∀ x ∈ Icc s t, HasDerivWithinAt (fun x => a * x + b) ((fun _ => a) x) (Icc s t) x) ∧
    ∀ x ∈ Icc s t, HasDerivWithinAt (fun _ => a) 0 (Icc s t) x :=
  ⟨fun x _ => by simpa using (((hasDerivAt_id' x).const_mul a).add_const b).hasDerivWithinAt, fun x _ => hasDerivWithinAt_const x _ a⟩

/-! ## Razlaga -/

/-- Model skokov: ravnini na x in x + l vsebujeta C(x)·l in C(x + l)·l atomov na ploščino; s frekvenco Γ = D/l² skačejo z ene na drugo. Neto tok gre za l → 0 proti −D·dC/dx.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#fick-1
besedilo: »$$J = -D\,\frac{dC}{dx}$$« -/
theorem fick_1 (C : ℝ → ℝ) (D C' x : ℝ) (h : HasDerivAt C C' x) : Tendsto (fun l => D / l ^ 2 * (C x * l) - D / l ^ 2 * (C (x + l) * l)) (𝓝[≠] 0) (𝓝 (-D * C')) := by
  refine ((h.tendsto_slope_zero).const_mul (-D)).congr' ?_
  filter_upwards [self_mem_nhdsWithin] with l hl
  have : l ≠ 0 := hl
  rw [smul_eq_mul]; field_simp; ring

example := fick_1 (fun x => x ^ 2) 3e-11 _ 1 (hasDerivAt_pow 2 1)

/-- Ohranitev snovi v vsaki plasti [a, b] (hitrost kopičenja = tok noter − tok ven) in 1. Fickov zakon data 2. Fickov zakon; na desni je drugi odvod profila C(t, ·) po x.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#fick-2
besedilo: »$$\frac{\partial C}{\partial t} = D\,\frac{\partial^2 C}{\partial x^2}$$« -/
theorem fick_2 (D t x : ℝ) (C Ct : ℝ → ℝ → ℝ) (Cx Cxx : ℝ → ℝ) (hc : HasDerivAt (fun s => C s x) (Ct t x) t) (zvezen : Continuous (Ct t))
    (h1 : ∀ y, HasDerivAt (C t) (Cx y) y) (h2 : HasDerivAt Cx (Cxx x) x) (ohranitev : ∀ a b, ∫ y in a..b, Ct t y = -D * Cx a - -D * Cx b) :
    deriv (fun s => C s x) t = D * deriv (deriv (C t)) x := by
  have l := intervalIntegral.integral_hasDerivAt_right (zvezen.intervalIntegrable 0 x) zvezen.stronglyMeasurable.stronglyMeasurableAtFilter zvezen.continuousAt
  have r : HasDerivAt (fun b => ∫ y in (0 : ℝ)..b, Ct t y) (D * Cxx x) x := by
    rw [show (fun b => ∫ y in (0 : ℝ)..b, Ct t y) = fun b => -D * Cx 0 - -D * Cx b from funext fun b => ohranitev 0 b]
    exact ((h2.const_mul (-D)).const_sub _).congr_deriv (by ring)
  rw [hc.deriv, show deriv (C t) = Cx from funext fun y => (h1 y).deriv, h2.deriv]; exact l.unique r

/-- Zgled C = x² + 2Dt z D = 3.
pomozno -/
theorem fick_2_izpolnljivo : deriv (fun s : ℝ => (1 : ℝ) ^ 2 + 6 * s) 1 = 3 * deriv (deriv fun y : ℝ => y ^ 2 + 6 * 1) 1 :=
  fick_2 3 1 1 (fun s y => y ^ 2 + 6 * s) (fun _ _ => 6) (fun y => 2 * y) (fun _ => 2) (by simpa using ((hasDerivAt_id' (1 : ℝ)).const_mul 6).const_add (1 ^ 2))
    continuous_const (fun y => by simpa using (hasDerivAt_pow 2 y).add_const (6 * 1 : ℝ)) (by simpa using (hasDerivAt_id' (1 : ℝ)).const_mul 2) (fun a b => by simp; ring)

/-- Rešitev za debel kos: relativna koncentracija, 2. Fickov zakon, na površini ves čas Cₛ, ob t → 0 v vsaki globini C₀, ob vsakem času daleč v kosu C₀.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#resitev-erf
besedilo: »$$\frac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}\left(\frac{x}{2\sqrt{D t}}\right)$$« -/
theorem resitev_erf (D C₀ Cs : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) :
    (∀ t x, (profil D C₀ Cs t x - C₀) / (Cs - C₀) = 1 - erf (x / (2 * √(D * t)))) ∧ Fick2 D (profil D C₀ Cs) ∧ (∀ t, profil D C₀ Cs t 0 = Cs) ∧
      (∀ x > 0, Tendsto (fun t => profil D C₀ Cs t x) (𝓝[>] 0) (𝓝 C₀)) ∧ ∀ t > 0, Tendsto (profil D C₀ Cs t) atTop (𝓝 C₀) :=
  ⟨fun _ _ => profil_delez h, profil_fick hD, profil_rob D C₀ Cs, fun _ hx => profil_zacetek hD hx, fun _ ht => profil_globoko hD ht⟩

example := resitev_erf 1.95e-11 0.2 1.2 (by norm_num) (by norm_num)

/-- Ista koncentracija ob času t v globini x in ob času u v globini y: x/√(Dt) se ujema; za y = 2x je u = 4t.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#enaka-koncentracija
besedilo: »dano koncentracijo dosežemo vedno pri istem $\dfrac{x}{\sqrt{Dt}}$. Značilna globina difuzije je zato reda $x \approx \sqrt{D t}$. Za dvakrat globlje potrebuješ štirikrat več časa. Natanko to je pokazal žele.« -/
theorem enaka_koncentracija (D C₀ Cs t u x y : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) (ht : 0 < t) (hu : 0 < u) (hx : 0 < x) :
    (profil D C₀ Cs t x = profil D C₀ Cs u y ↔ x / √(D * t) = y / √(D * u)) ∧ (profil D C₀ Cs t x = profil D C₀ Cs u (2 * x) ↔ u = 4 * t) := by
  have w := Real.sqrt_pos.2 (mul_pos hD ht)
  have v := Real.sqrt_pos.2 (mul_pos hD hu)
  constructor
  · rw [globini h hD hD ht hu hx, Real.sqrt_div (mul_pos hD hu).le, div_eq_div_iff hx.ne' w.ne', div_eq_div_iff w.ne' v.ne']
    constructor <;> intro h <;> linarith
  · rw [globini h hD hD ht hu hx, mul_div_cancel_right₀ _ hx.ne', eq_comm, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num), mul_div_mul_left _ _ hD.ne',
      div_eq_iff ht.ne']
    norm_num

example := enaka_koncentracija 1e-9 0 1 3600 14400 0.003 0.006 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Delež atomov z energijo nad Q pri Boltzmannovi porazdelitvi energije z gostoto e^(−E/RT)/(RT), pomnožen z D₀.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#arrhenius
besedilo: »$D = D_0\, e^{-Q/(RT)}$« -/
theorem arrhenius (D₀ Q R T : ℝ) (hR : 0 < R) (hT : 0 < T) : D₀ * ∫ E in Ioi Q, 1 / (R * T) * exp (-(1 / (R * T)) * E) = D₀ * exp (-Q / (R * T)) := by
  have p : 0 < R * T := mul_pos hR hT
  rw [integral_const_mul, integral_exp_mul_Ioi (neg_neg_iff_pos.2 (by positivity))]
  congr 1
  rw [show -Q / (R * T) = -(1 / (R * T)) * Q by ring]; field_simp

example := arrhenius 2.3e-5 148000 8.314 1273.15 (by norm_num) (by norm_num)

/-- Pri enakem D₀: večji Q da manjši D, pri segrevanju z S na T pa se D z večjim Q poveča večkrat.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#vecji-q
besedilo: »Večji $Q$ pomeni (pri enakem $D_0$) počasnejšo difuzijo in močnejšo odvisnost od temperature.« -/
theorem vecji_q (D₀ Q P R S T : ℝ) (hD : 0 < D₀) (hR : 0 < R) (hS : 0 < S) (hT : S < T) (h : Q < P) :
    Dif D₀ P R S < Dif D₀ Q R S ∧ Dif D₀ Q R T / Dif D₀ Q R S < Dif D₀ P R T / Dif D₀ P R S := by
  constructor
  · refine mul_lt_mul_of_pos_left (exp_lt_exp.2 ?_) hD
    exact div_lt_div_of_pos_right (by linarith) (mul_pos hR hS)
  · rw [razmerje hD.ne', razmerje hD.ne', exp_lt_exp]
    have : 0 < 1 / S - 1 / T := sub_pos.2 (one_div_lt_one_div_of_lt hS hT)
    have : Q / R < P / R := div_lt_div_of_pos_right h hR
    gcongr

example := vecji_q 1e-5 87000 251000 8.314 773 873 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje koeficientov pri 1000 °C in 900 °C.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#razmerje-900-1000
besedilo: »$\dfrac{D_{1000}}{D_{900}} = e^{\frac{Q}{R}\left(\frac{1}{1173\,\mathrm{K}} - \frac{1}{1273\,\mathrm{K}}\right)} \approx e^{1{,}19} \approx 3{,}3$.« -/
theorem razmerje_900_1000 (D₀ : ℝ) (hD : D₀ ≠ 0) : Dif D₀ 148000 8.314 1273 / Dif D₀ 148000 8.314 1173 = exp (148000 / 8.314 * (1 / 1173 - 1 / 1273)) ∧
    |(148000 : ℝ) / 8.314 * (1 / 1173 - 1 / 1273) - 1.19| < 0.005 ∧ |exp (148000 / 8.314 * (1 / 1173 - 1 / 1273)) - 3.3| < 0.05 ∧ |exp 1.19 - 3.3| < 0.05 := by
  refine ⟨razmerje hD _ _ _ _, by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor
  · linarith [exp_dol (x := 148000 / 8.314 * (1 / 1173 - 1 / 1273)) (l := 3.26) 1 0.19 (by norm_num) (by norm_num) (by norm_num)]
  · linarith [exp_gor (x := 148000 / 8.314 * (1 / 1173 - 1 / 1273)) (u := 3.34) 1 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  · linarith [exp_dol (x := 1.19) (l := 3.26) 1 0.19 (by norm_num) (by norm_num) (by norm_num)]
  · linarith [exp_gor (x := 1.19) (u := 3.34) 1 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]

example := razmerje_900_1000 2.3e-5 (by norm_num)

/-! ## Primer 1 -/

/-- V stacionarnem stanju (drugi odvod nič) je tok v vsaki globini plasti enak; masa skozi ploščino A se nabira s hitrostjo JA od 0.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-1-obrazca
besedilo: »$J = -D\,\dfrac{C_2 - C_1}{x_2 - x_1}$ (profil je v stacionarnem stanju premica), $\;m = J A t$« -/
theorem primer_1_obrazca (C G m : ℝ → ℝ) (D A x₁ x₂ C₁ C₂ : ℝ) (h : x₁ < x₂) (h1 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt C (G x) (Icc x₁ x₂) x)
    (h2 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt G 0 (Icc x₁ x₂) x) (e1 : C x₁ = C₁) (e2 : C x₂ = C₂) (hm : ∀ t, HasDerivAt m (-D * G x₁ * A) t) (m0 : m 0 = 0) :
    (∀ x ∈ Icc x₁ x₂, -D * G x = -D * ((C₂ - C₁) / (x₂ - x₁))) ∧ ∀ t, m t = -D * ((C₂ - C₁) / (x₂ - x₁)) * A * t := by
  have p := premica h h1 h2
  rw [e1, e2] at p
  refine ⟨fun x hx => by rw [(p x hx).1], fun t => ?_⟩
  have d : ∀ s, HasDerivAt (fun t => m t - -D * G x₁ * A * t) 0 s := fun s => ((hm s).sub ((hasDerivAt_id' s).const_mul (-D * G x₁ * A))).congr_deriv (by ring)
  have k := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) t 0
  simp only [m0] at k
  rw [(p x₁ ⟨le_rfl, h.le⟩).1] at k
  linarith

/-- pomozno -/
theorem masa_zgled (t : ℝ) : HasDerivAt (fun t : ℝ => 3.75e-9 * t) (-3e-11 * (fun _ : ℝ => -250) (0.002 : ℝ) * 0.5) t := by
  simpa using ((hasDerivAt_id' t).const_mul 3.75e-9).congr_deriv (by norm_num)

example := primer_1_obrazca (fun x => -250 * x + 2) (fun _ => -250) (fun t => 3.75e-9 * t) 3e-11 0.5 0.002 0.006 1.5 0.5 (by norm_num) ((premica_zgled (-250) 2 0.002 0.006).1)
  ((premica_zgled (-250) 2 0.002 0.006).2) (by norm_num) (by norm_num) masa_zgled (by norm_num)

/-- Milimeter v metrih. -/
def mm : ℝ := 0.001

/-- Razdalja med globinama 2 mm in 6 mm.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-1-razdalja
besedilo: »Razdalja v metrih: $x_2 - x_1 = 4\,\mathrm{mm} = 0{,}004\,\mathrm{m}$.« -/
theorem primer_1_razdalja : 6 * mm - 2 * mm = 4 * mm ∧ 4 * mm = 0.004 := by norm_num [mm]

/-- Gradient je negativen.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-1-gradient
besedilo: »Gradient: $(0{,}5 - 1{,}5) / 0{,}004 = -250\,\mathrm{kg/m^4}$; negativen je, ker koncentracija z globino pada.« -/
theorem primer_1_gradient : ((0.5 : ℝ) - 1.5) / 0.004 = -250 ∧ (-250 : ℝ) < 0 := by norm_num

/-- Tok je pozitiven.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-1-tok
besedilo: »$J = -3 \cdot 10^{-11} \cdot (-250) = 7{,}5 \cdot 10^{-9}\,\mathrm{kg/(m^2\,s)}$;« -/
theorem primer_1_tok : (-3e-11 : ℝ) * (-250) = 7.5e-9 ∧ (0 : ℝ) < 7.5e-9 := by norm_num

/-- Masa v eni uri skozi 0,5 m².
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-1-masa
besedilo: »Masa: $m = 7{,}5 \cdot 10^{-9} \cdot 0{,}5 \cdot 3600 = 1{,}35 \cdot 10^{-5}\,\mathrm{kg}$.« -/
theorem primer_1_masa : (7.5e-9 : ℝ) * 0.5 * 3600 = 1.35e-5 := by norm_num

/-! ## Primer 2 -/

/-- Temperatura v kelvinih iz stopinj Celzija. -/
def kelvin (c : ℝ) : ℝ := c + 273.15

/-- 1000 °C v kelvinih.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-2-kelvini
besedilo: »Temperatura v kelvinih: $T = 1000 + 273{,}15 = 1273{,}15\,\mathrm{K}$.« -/
theorem primer_2_kelvini : kelvin 1000 = 1000 + 273.15 ∧ kelvin 1000 = 1273.15 := by norm_num [kelvin]

/-- 148 kJ/mol v J/mol.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-2-enote
besedilo: »$Q = 148\,000\,\mathrm{J/mol}$, ker je $R$ v joulih.« -/
theorem primer_2_enote (kJ J : ℝ) (h : kJ = 1000 * J) : 148 * kJ = 148000 * J := by rw [h]; ring

example := primer_2_enote 1000 1 (by norm_num)

/-- Produkt RT in eksponent, zaokrožena na zapisana mesta.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-2-eksponent
besedilo: »$RT = 8{,}314 \cdot 1273{,}15 = 10\,585\,\mathrm{J/mol}$, zato je $Q/(RT) = 148\,000 / 10\,585 = 13{,}98$.« -/
theorem primer_2_eksponent : |8.314 * kelvin 1000 - 10585| < 0.5 ∧ |148000 / (8.314 * kelvin 1000) - 13.98| < 0.005 ∧ |(148000 : ℝ) / 10585 - 13.98| < 0.005 := by
  norm_num [kelvin, abs_lt]

/-- pomozno -/
theorem dif_minus (D₀ Q R T : ℝ) : Dif D₀ Q R T = D₀ * exp (-(Q / (R * T))) := by rw [Dif, neg_div]

/-- Potenca z zaokroženim eksponentom 13,98.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-2-potenca
besedilo: »$e^{-13{,}98} \approx 8{,}48 \cdot 10^{-7}$.« -/
theorem primer_2_potenca : |exp (-13.98) - 8.48e-7| < 0.005e-7 := by
  have a := exp_minus (x := 13.98) (l := 1178700) (u := 1178900) (a := 8.482e-7) (b := 8.4845e-7) (exp_dol 13 0.98 (by norm_num) (by norm_num) (by norm_num))
    (exp_gor 13 0.98 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt]; constructor <;> linarith [a.1, a.2]

/-- Koeficient pri 1000 °C iz D₀ in Q ter z zaokroženim faktorjem 8,48·10⁻⁷.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-2-koeficient
besedilo: »$D = 2{,}3 \cdot 10^{-5} \cdot 8{,}48 \cdot 10^{-7} \approx 1{,}95 \cdot 10^{-11}\,\mathrm{m^2/s}$.« -/
theorem primer_2_koeficient : |Dif 2.3e-5 148000 8.314 (kelvin 1000) - 1.95e-11| < 0.005e-11 ∧ |(2.3e-5 : ℝ) * 8.48e-7 - 1.95e-11| < 0.005e-11 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  have a := exp_minus (x := 148000 / (8.314 * kelvin 1000)) (l := 1180900) (u := 1181600) (a := 8.463e-7) (b := 8.469e-7)
    (exp_dol 13 0.982 (by norm_num [kelvin]) (by norm_num) (by norm_num)) (exp_gor 13 0.9822 (by norm_num [kelvin]) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [dif_minus, abs_lt]; constructor <;> linarith [a.1, a.2]

/-! ## Primer 3 -/

/-- D₀ se okrajša.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-razmerje
besedilo: »$D_0$ se pri deljenju okrajša: $\dfrac{D_1}{D_2} = e^{\frac{Q}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)}$« -/
theorem primer_3_razmerje (D₀ Q R T₁ T₂ : ℝ) (hD : D₀ ≠ 0) : Dif D₀ Q R T₁ / Dif D₀ Q R T₂ = exp (Q / R * (1 / T₂ - 1 / T₁)) := razmerje hD Q R T₁ T₂

example := primer_3_razmerje 1e-6 87400 8.314 308.15 258.15 (by norm_num)

/-- 35 °C in −15 °C v kelvinih.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-kelvini
besedilo: »V kelvine: $T_1 = 308{,}15\,\mathrm{K}$, $T_2 = 258{,}15\,\mathrm{K}$.« -/
theorem primer_3_kelvini : kelvin 35 = 308.15 ∧ kelvin (-15) = 258.15 := by norm_num [kelvin]

/-- Razlika obratnih vrednosti.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-obratni
besedilo: »Razlika obratnih vrednosti: $1/258{,}15 - 1/308{,}15 = 6{,}285 \cdot 10^{-4}\,\mathrm{K^{-1}}$.« -/
theorem primer_3_obratni : |(1 : ℝ) / 258.15 - 1 / 308.15 - 6.285e-4| < 0.0005e-4 := by norm_num [abs_lt]

/-- Količnik Q/R, zaokrožen na cel kelvin.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-kolicnik
besedilo: »$Q/R = 87\,400 / 8{,}314 = 10\,512\,\mathrm{K}$.« -/
theorem primer_3_kolicnik : |(87400 : ℝ) / 8.314 - 10512| < 0.5 := by norm_num [abs_lt]

/-- Eksponent, zaokrožen na tri decimalke.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-eksponent
besedilo: »Eksponent: $10\,512 \cdot 6{,}285 \cdot 10^{-4} = 6{,}607$.« -/
theorem primer_3_eksponent : |(10512 : ℝ) * 6.285e-4 - 6.607| < 0.0005 := by norm_num [abs_lt]

/-- Z zaokroženim eksponentom 740 na pol enote, z natančnim se razmerje od 740 razlikuje za manj kot 1.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-3-odgovor
besedilo: »$D_1 / D_2 = e^{6{,}607} \approx 740$.« -/
theorem primer_3_odgovor (D₀ : ℝ) (hD : D₀ ≠ 0) : |exp 6.607 - 740| < 0.5 ∧ |Dif D₀ 87400 8.314 (kelvin 35) / Dif D₀ 87400 8.314 (kelvin (-15)) - 740| < 1 := by
  constructor
  · rw [abs_lt]; constructor
    · linarith [exp_dol (x := 6.607) (l := 740) 6 0.607 (by norm_num) (by norm_num) (by norm_num)]
    · linarith [exp_gor (x := 6.607) (u := 740.4) 6 0.607 (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  · rw [razmerje hD, abs_lt]; constructor
    · linarith [exp_dol (x := 87400 / 8.314 * (1 / kelvin (-15) - 1 / kelvin 35)) (l := 740) 6 0.607 (by norm_num [kelvin]) (by norm_num) (by norm_num)]
    · linarith [exp_gor (x := 87400 / 8.314 * (1 / kelvin (-15) - 1 / kelvin 35)) (u := 740.9) 6 0.6076 (by norm_num [kelvin]) (by norm_num) (by norm_num) (by norm_num)]

example := primer_3_odgovor 1e-6 (by norm_num)

/-! ## Primer 4 -/

/-- Iz koncentracije v globini x sledi vrednost erf(z), iz z pa čas.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-4-obrazec
besedilo: »$\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}(z)$, $\;z = \dfrac{x}{2\sqrt{D t}}$, torej $t = \dfrac{x^2}{4 D z^2}$« -/
theorem primer_4_obrazec (C₀ Cs D t x z : ℝ) (h : Cs ≠ C₀) (hx : 0 < x) (hD : 0 < D) (ht : 0 < t) (hz : 0 < z) :
    ((profil D C₀ Cs t x - C₀) / (Cs - C₀) = 1 - erf z ↔ z = x / (2 * √(D * t))) ∧ (z = x / (2 * √(D * t)) ↔ t = x ^ 2 / (4 * D * z ^ 2)) := by
  refine ⟨?_, cas hx hD ht hz⟩
  rw [profil_delez h, sub_right_inj, erf_narasca.injective.eq_iff, eq_comm]

example := primer_4_obrazec 0.2 1.2 1.95e-11 14100 5e-4 0.477 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Leva stran.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-4-leva
besedilo: »Levo stran izračunamo: $(0{,}70 - 0{,}20) / (1{,}20 - 0{,}20) = 0{,}5$.« -/
theorem primer_4_leva : ((0.70 : ℝ) - 0.20) / (1.20 - 0.20) = 0.5 := by norm_num

/-- pomozno -/
theorem z05 : (∃! z, erf z = 0.5) ∧ ∀ z, erf z = 0.5 → 0.4769 < z ∧ z < 0.4770 :=
  erf_obrat (erf_meji (z := 0.4769) (l := 0.49) (u := 0.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (erf_meji (z := 0.4770) (l := 0.5) (u := 0.51) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1

/-- Enačba erf(z) = 0,5 ima natanko eno rešitev, z ≈ 0,477.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-4-z
besedilo: »Torej $1 - \mathrm{erf}(z) = 0{,}5$ in $\mathrm{erf}(z) = 0{,}5$; iz tabele $z = 0{,}477$.« -/
theorem primer_4_z : (∀ z, 1 - erf z = 0.5 ↔ erf z = 0.5) ∧ (∃! z, erf z = 0.5) ∧ ∀ z, erf z = 0.5 → |z - 0.477| < 0.0005 := by
  refine ⟨fun z => ?_, z05.1, fun z hz => ?_⟩
  · constructor <;> intro h <;> linarith
  · have := z05.2 z hz
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example : ∃ z, erf z = 0.5 ∧ |z - 0.477| < 0.0005 := by
  obtain ⟨z, hz, -⟩ := primer_4_z.2.1
  exact ⟨z, hz, primer_4_z.2.2 z hz⟩

/-- Čas t, po katerem je v globini 0,5 mm koncentracija 0,70 %, in čas u za globino 1 mm; ob njiju še računi z zaokroženim z² = 0,2275.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#primer-4-odgovor
besedilo: »$x = 5 \cdot 10^{-4}\,\mathrm{m}$, $x^2 = 2{,}5 \cdot 10^{-7}\,\mathrm{m^2}$, $4 D z^2 = 4 \cdot 1{,}95 \cdot 10^{-11} \cdot 0{,}2275 = 1{,}775 \cdot 10^{-11}\,\mathrm{m^2/s}$, zato $t \approx 1{,}41 \cdot 10^4\,\mathrm{s}$, kar je približno $3{,}9\,\mathrm{h}$. Za dvakratno globino ($1\,\mathrm{mm}$) bi potrebovali štirikrat več, okoli $15{,}7\,\mathrm{h}$.« -/
theorem primer_4_odgovor (t u : ℝ) (ht : 0 < t) (hu : 0 < u) (h : profil 1.95e-11 0.20 1.20 t (5e-4) = 0.70) (g : profil 1.95e-11 0.20 1.20 u (1e-3) = 0.70) :
    (5e-4 : ℝ) ^ 2 = 2.5e-7 ∧ |(0.477 : ℝ) ^ 2 - 0.2275| < 0.00005 ∧ |4 * 1.95e-11 * 0.2275 - 1.775e-11| ≤ (0.0005e-11 : ℝ) ∧ |(2.5e-7 : ℝ) / 1.775e-11 - 1.41e4| < 0.005e4 ∧
      |t - 1.41e4| < 0.005e4 ∧ |t / 3600 - 3.9| < 0.05 ∧ u = 4 * t ∧ |u / 3600 - 15.7| < 0.05 := by
  obtain ⟨z, hz, -⟩ := z05.1
  have b := z05.2 z hz
  have z0 : 0 < z := by linarith [b.1]
  have k := primer_4_obrazec 0.20 1.20 1.95e-11 t 5e-4 z (by norm_num) (by norm_num) (by norm_num) ht z0
  have e := k.2.1 (k.1.1 (by rw [h, hz]; norm_num))
  have b1 : (0.4769 : ℝ) ^ 2 < z ^ 2 := by gcongr; exact b.1
  have b2 : z ^ 2 < 0.4770 ^ 2 := by gcongr; exact b.2
  have t1 : 14086 < t := by rw [e, lt_div_iff₀ (by positivity)]; norm_num at b2 ⊢; linarith
  have t2 : t < 14093 := by rw [e, div_lt_iff₀ (by positivity)]; norm_num at b1 ⊢; linarith
  have q : u = 4 * t := by
    have := (enaka_koncentracija 1.95e-11 0.20 1.20 t u 5e-4 1e-3 (by norm_num) (by norm_num) ht hu (by norm_num)).2
    rw [show (2 : ℝ) * 5e-4 = 1e-3 by norm_num] at this
    exact this.1 (h.trans g.symm)
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num [abs_le], by norm_num [abs_lt], ?_, ?_, q, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
  · rw [q, abs_lt]; constructor <;> linarith

/-- Zgled: tak čas za vsako globino obstaja.
pomozno -/
theorem cas_obstaja (x : ℝ) (hx : 0 < x) : ∃ t, 0 < t ∧ profil 1.95e-11 0.20 1.20 t x = 0.70 := by
  obtain ⟨z, hz, -⟩ := z05.1
  have z0 : 0 < z := by linarith [(z05.2 z hz).1]
  have t0 : 0 < x ^ 2 / (4 * 1.95e-11 * z ^ 2) := by positivity
  refine ⟨_, t0, ?_⟩
  rw [profil, ← (cas hx (by norm_num) t0 z0).2 rfl, hz]; norm_num

/-- Zgled za obe globini hkrati.
pomozno -/
theorem primer_4_odgovor_izpolnljivo : ∃ t u : ℝ, |t / 3600 - 3.9| < 0.05 ∧ |u / 3600 - 15.7| < 0.05 := by
  obtain ⟨t, ht, h⟩ := cas_obstaja 5e-4 (by norm_num)
  obtain ⟨u, hu, g⟩ := cas_obstaja 1e-3 (by norm_num)
  have := primer_4_odgovor t u ht hu h g
  exact ⟨t, u, this.2.2.2.2.2.1, this.2.2.2.2.2.2.2⟩

/-! ## Pogoste napake in povzetek -/

/-- Račun s Celzijevimi stopinjami (T = 1000) namesto kelvinov.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#celzij
besedilo: »Pri $1000$ namesto $1273{,}15$ dobiš za ogljik v γ-Fe $4 \cdot 10^{-13}$ namesto $2 \cdot 10^{-11}\,\mathrm{m^2/s}$, skoraj petdesetkrat premalo.« -/
theorem celzij : |Dif 2.3e-5 148000 8.314 1000 - 4e-13| < 0.5e-13 ∧ |Dif 2.3e-5 148000 8.314 (kelvin 1000) - 2e-11| < 0.5e-11 ∧
    40 < Dif 2.3e-5 148000 8.314 (kelvin 1000) / Dif 2.3e-5 148000 8.314 1000 ∧ Dif 2.3e-5 148000 8.314 (kelvin 1000) / Dif 2.3e-5 148000 8.314 1000 < 50 := by
  have a := exp_minus (x := 148000 / (8.314 * 1000)) (l := 53000000) (u := 55000000) (a := 1.8e-8) (b := 1.89e-8)
    (exp_dol 17 0.8 (by norm_num) (by norm_num) (by norm_num)) (exp_gor 17 0.802 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := abs_lt.1 primer_2_koeficient.1
  have d1 : 4.14e-13 < Dif 2.3e-5 148000 8.314 1000 := by rw [dif_minus]; linarith [a.1]
  have d2 : Dif 2.3e-5 148000 8.314 1000 < 4.35e-13 := by rw [dif_minus]; linarith [a.2]
  have d0 : 0 < Dif 2.3e-5 148000 8.314 1000 := by linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith [b.1, b.2]
  · rw [lt_div_iff₀ d0]; linarith [b.1]
  · rw [div_lt_iff₀ d0]; linarith [b.2]

/-- Minus: pri D > 0 teče tok J = −D·dC/dx v smeri +x natanko tedaj, ko koncentracija v tej smeri pada; brez gradienta ni toka.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#pomen-minusa
besedilo: »$J = -D\,\dfrac{dC}{dx}$« -/
theorem pomen_minusa (C : ℝ → ℝ) (D x : ℝ) (hD : 0 < D) :
    (0 < -D * deriv C x ↔ deriv C x < 0) ∧ (-D * deriv C x < 0 ↔ 0 < deriv C x) ∧ (-D * deriv C x = 0 ↔ deriv C x = 0) := by
  refine ⟨?_, ?_, by simp [hD.ne']⟩
  · constructor <;> intro h <;> nlinarith
  · constructor <;> intro h <;> nlinarith

example := pomen_minusa (fun x => 2 - x) 3e-11 1 (by norm_num)

/-- Stacionarno stanje (drugi odvod nič) v plasti: profil je premica; tok teče od strani z večjo koncentracijo k strani z manjšo.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#smer-toka
besedilo: »snov teče od večje proti manjši koncentraciji; v stacionarnem stanju je profil premica.« -/
theorem smer_toka (C G : ℝ → ℝ) (D x₁ x₂ : ℝ) (hD : 0 < D) (h : x₁ < x₂) (h1 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt C (G x) (Icc x₁ x₂) x)
    (h2 : ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt G 0 (Icc x₁ x₂) x) :
    (∃ a b, ∀ x ∈ Icc x₁ x₂, C x = a * x + b) ∧ ∀ x ∈ Icc x₁ x₂, (0 < -D * G x ↔ C x₂ < C x₁) ∧ (-D * G x < 0 ↔ C x₁ < C x₂) := by
  have p := premica h h1 h2
  have s : 0 < x₂ - x₁ := by linarith
  refine ⟨⟨(C x₂ - C x₁) / (x₂ - x₁), C x₁ - (C x₂ - C x₁) / (x₂ - x₁) * x₁, fun x hx => by rw [(p x hx).2]; ring⟩, fun x hx => ?_⟩
  have e : G x * (x₂ - x₁) = C x₂ - C x₁ := by rw [(p x hx).1]; field_simp
  have k1 : 0 < -D * G x ↔ G x < 0 := by constructor <;> intro h <;> nlinarith
  have k2 : -D * G x < 0 ↔ 0 < G x := by constructor <;> intro h <;> nlinarith
  rw [k1, k2]
  refine ⟨⟨fun g => ?_, fun g => ?_⟩, ⟨fun g => ?_, fun g => ?_⟩⟩
  · nlinarith
  · by_contra hc; nlinarith
  · nlinarith
  · by_contra hc; nlinarith

example := smer_toka (fun x => -250 * x + 2) _ 3e-11 0.002 0.006 (by norm_num) (by norm_num) ((premica_zgled (-250) 2 0.002 0.006).1) ((premica_zgled (-250) 2 0.002 0.006).2)

/-- Povzetek 2. zakona in rešitve za stalno površinsko koncentracijo.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#povzetek-fick-2
besedilo: »2. Fickov zakon: $\dfrac{\partial C}{\partial t} = D\,\dfrac{\partial^2 C}{\partial x^2}$; za stalno površinsko koncentracijo $\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}\left(\dfrac{x}{2\sqrt{Dt}}\right)$.« -/
theorem povzetek_fick_2 (D C₀ Cs : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) :
    (∃ Cx Cxx : ℝ → ℝ → ℝ, ∀ t > 0, ∀ x, HasDerivAt (profil D C₀ Cs t) (Cx t x) x ∧ HasDerivAt (Cx t) (Cxx t x) x ∧ HasDerivAt (fun s => profil D C₀ Cs s x) (D * Cxx t x) t) ∧
      (∀ t, profil D C₀ Cs t 0 = Cs) ∧ ∀ t x, (profil D C₀ Cs t x - C₀) / (Cs - C₀) = 1 - erf (x / (2 * √(D * t))) :=
  ⟨profil_fick hD, profil_rob D C₀ Cs, fun _ _ => profil_delez h⟩

example := povzetek_fick_2 1.95e-11 0.2 1.2 (by norm_num) (by norm_num)

/-! ## Naloga 1 -/

/-- Temperaturi v kelvinih.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-kelvini
besedilo: »V kelvine: $T_1 = 1173{,}15\,\mathrm{K}$, $T_2 = 1373{,}15\,\mathrm{K}$.« -/
theorem naloga_1_kelvini : kelvin 900 = 1173.15 ∧ kelvin 1100 = 1373.15 := by norm_num [kelvin]

/-- Logaritem zveze in razlika enačb.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-logaritem
besedilo: »Enačbi $\ln D = \ln D_0 - \dfrac{Q}{RT}$ pri obeh temperaturah odštejemo, $D_0$ odpade: $\ln\dfrac{D_2}{D_1} = \dfrac{Q}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)$.« -/
theorem naloga_1_logaritem (D₀ Q R T₁ T₂ : ℝ) (hD : 0 < D₀) : (∀ T, log (Dif D₀ Q R T) = log D₀ - Q / (R * T)) ∧
    log (Dif D₀ Q R T₂ / Dif D₀ Q R T₁) = Q / R * (1 / T₁ - 1 / T₂) := by
  refine ⟨fun T => ?_, by rw [razmerje hD.ne', log_exp]⟩
  rw [Dif, log_mul hD.ne' (exp_ne_zero _), log_exp]; ring

example := naloga_1_logaritem 2.3e-5 148000 8.314 1173.15 1373.15 (by norm_num)

/-- pomozno -/
theorem ln_meji : 2.2139 < log (5.4e-11 / 5.9e-12) ∧ log (5.4e-11 / 5.9e-12) < 2.2142 := by
  have p : (0 : ℝ) < 5.4e-11 / 5.9e-12 := by norm_num
  constructor
  · rw [lt_log_iff_exp_lt p]
    exact exp_gor 2 0.2139 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · rw [log_lt_iff_lt_exp p]
    exact exp_dol 2 0.2142 (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje izmerjenih koeficientov in njegov logaritem (za natančno in za zaokroženo razmerje).
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-leva
besedilo: »Leva stran: $\dfrac{D_2}{D_1} = \dfrac{5{,}4 \cdot 10^{-11}}{5{,}9 \cdot 10^{-12}} = 9{,}153$, $\ln 9{,}153 = 2{,}214$.« -/
theorem naloga_1_leva : |(5.4e-11 : ℝ) / 5.9e-12 - 9.153| < 0.0005 ∧ |log (5.4e-11 / 5.9e-12) - 2.214| < 0.0005 ∧ |log 9.153 - 2.214| < 0.0005 := by
  have a := ln_meji
  refine ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [a.1, a.2], ?_⟩
  have b : log (5.4e-11 / 5.9e-12) < log 9.153 := log_lt_log (by norm_num) (by norm_num)
  have c : log 9.153 < 2.2142 := by
    rw [log_lt_iff_lt_exp (by norm_num)]; exact exp_dol 2 0.2142 (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt]; constructor <;> linarith [a.1]

/-- Razlika obratnih temperatur.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-obratni
besedilo: »Razlika obratnih vrednosti: $1/1173{,}15 - 1/1373{,}15 = 1{,}2415 \cdot 10^{-4}\,\mathrm{K^{-1}}$.« -/
theorem naloga_1_obratni : |(1 : ℝ) / 1173.15 - 1 / 1373.15 - 1.2415e-4| < 0.00005e-4 := by norm_num [abs_lt]

/-- Aktivacijska energija, določena z obema meritvama (za vsak D₀ > 0).
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-energija
besedilo: »$Q = \dfrac{8{,}314 \cdot 2{,}214}{1{,}2415 \cdot 10^{-4}} \approx 148\,300\,\mathrm{J/mol}$, zaokroženo $Q \approx 148\,\mathrm{kJ/mol}$.« -/
theorem naloga_1_energija (D₀ Q : ℝ) (hD : 0 < D₀) (h1 : Dif D₀ Q 8.314 (kelvin 900) = 5.9e-12) (h2 : Dif D₀ Q 8.314 (kelvin 1100) = 5.4e-11) :
    |(8.314 : ℝ) * 2.214 / 1.2415e-4 - 148300| < 50 ∧ |Q - 148300| < 50 ∧ |Q / 1000 - 148| < 0.5 := by
  have a := ln_meji
  have e := (naloga_1_logaritem D₀ Q 8.314 (kelvin 900) (kelvin 1100) hD).2
  rw [h1, h2, naloga_1_kelvini.1, naloga_1_kelvini.2] at e
  have f : Q = log (5.4e-11 / 5.9e-12) * (8.314 * 1173.15 * 1373.15 / 200) := by rw [e]; field_simp; norm_num
  refine ⟨by norm_num [abs_lt], ?_, ?_⟩ <;> rw [f, abs_lt] <;> constructor <;> linarith [a.1, a.2]

/-- Zgled: meritvi res določata par (D₀, Q).
pomozno -/
theorem meritvi : ∃ D₀ Q : ℝ, 0 < D₀ ∧ Dif D₀ Q 8.314 (kelvin 900) = 5.9e-12 ∧ Dif D₀ Q 8.314 (kelvin 1100) = 5.4e-11 := by
  obtain ⟨Q, hQ⟩ : ∃ Q : ℝ, Q / 8.314 * (1 / kelvin 900 - 1 / kelvin 1100) = log (5.4e-11 / 5.9e-12) :=
    ⟨log (5.4e-11 / 5.9e-12) * (8.314 * 1173.15 * 1373.15 / 200), by rw [naloga_1_kelvini.1, naloga_1_kelvini.2]; ring⟩
  have d : Dif (5.9e-12 / exp (-Q / (8.314 * kelvin 900))) Q 8.314 (kelvin 900) = 5.9e-12 := div_mul_cancel₀ _ (exp_ne_zero _)
  have p : 0 < 5.9e-12 / exp (-Q / (8.314 * kelvin 900)) := by positivity
  refine ⟨_, Q, p, d, ?_⟩
  have r := razmerje p.ne' Q 8.314 (kelvin 1100) (kelvin 900)
  rw [hQ, exp_log (by norm_num), d, div_eq_iff (by norm_num)] at r
  rw [r]; norm_num

/-- pomozno -/
theorem naloga_1_energija_izpolnljivo : ∃ Q : ℝ, |Q / 1000 - 148| < 0.5 := by
  obtain ⟨D₀, Q, h, h1, h2⟩ := meritvi
  exact ⟨Q, (naloga_1_energija D₀ Q h h1 h2).2.2⟩

/-- pomozno -/
theorem e1517 : 2.58e-7 < exp (-15.17) ∧ exp (-15.17) < 2.582e-7 :=
  exp_minus (l := 3874000) (u := 3875900) (exp_dol 15 0.17 (by norm_num) (by norm_num) (by norm_num)) (exp_gor 15 0.17 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- D₀ iz meritve pri 900 °C: za Q = 148 kJ/mol natančno in z zaokroženimi vmesnimi vrednostmi.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-d0
besedilo: »$D_0$ iz meritve pri $900\,^\circ\mathrm{C}$: $\dfrac{Q}{RT_1} = \dfrac{148\,000}{8{,}314 \cdot 1173{,}15} = 15{,}17$, $e^{-15{,}17} = 2{,}58 \cdot 10^{-7}$, zato $D_0 = \dfrac{5{,}9 \cdot 10^{-12}}{2{,}58 \cdot 10^{-7}} \approx 2{,}3 \cdot 10^{-5}\,\mathrm{m^2/s}$.« -/
theorem naloga_1_d0 (D₀ : ℝ) (h : Dif D₀ 148000 8.314 (kelvin 900) = 5.9e-12) :
    |(148000 : ℝ) / (8.314 * 1173.15) - 15.17| < 0.005 ∧ |exp (-15.17) - 2.58e-7| < 0.005e-7 ∧ |(5.9e-12 : ℝ) / 2.58e-7 - 2.3e-5| < 0.05e-5 ∧ |D₀ - 2.3e-5| < 0.05e-5 := by
  have a := e1517
  have b := exp_minus (x := 148000 / (8.314 * kelvin 900)) (l := 3870000) (u := 3900000) (a := 2.56e-7) (b := 2.59e-7)
    (exp_dol 15 0.17 (by norm_num [kelvin]) (by norm_num) (by norm_num)) (exp_gor 15 0.175 (by norm_num [kelvin]) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [a.1, a.2], by norm_num [abs_lt], ?_⟩
  rw [dif_minus] at h
  have p := exp_pos (-(148000 / (8.314 * kelvin 900)))
  rw [show D₀ = 5.9e-12 / exp (-(148000 / (8.314 * kelvin 900))) from (eq_div_iff p.ne').2 h]
  exact delj p (by linarith [b.2]) (by linarith [b.1])

example := naloga_1_d0 (5.9e-12 / exp (-148000 / (8.314 * kelvin 900))) (div_mul_cancel₀ _ (exp_ne_zero _))

/-- Koeficient pri 950 °C.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-d950
besedilo: »Pri $950\,^\circ\mathrm{C}$ je $T = 1223{,}15\,\mathrm{K}$: $\dfrac{Q}{RT} = \dfrac{148\,000}{8{,}314 \cdot 1223{,}15} = 14{,}55$, $e^{-14{,}55} = 4{,}80 \cdot 10^{-7}$, $D = 2{,}3 \cdot 10^{-5} \cdot 4{,}80 \cdot 10^{-7} \approx 1{,}10 \cdot 10^{-11}\,\mathrm{m^2/s}$.« -/
theorem naloga_1_d950 : kelvin 950 = 1223.15 ∧ |(148000 : ℝ) / (8.314 * 1223.15) - 14.55| < 0.005 ∧ |exp (-14.55) - 4.80e-7| < 0.005e-7 ∧
    |(2.3e-5 : ℝ) * 4.80e-7 - 1.10e-11| < 0.005e-11 ∧ |Dif 2.3e-5 148000 8.314 (kelvin 950) - 1.10e-11| < 0.005e-11 := by
  have a := exp_minus (x := 14.55) (l := 2084000) (u := 2085000) (a := 4.796e-7) (b := 4.799e-7)
    (exp_dol 14 0.55 (by norm_num) (by norm_num) (by norm_num)) (exp_gor 14 0.55 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := exp_minus (x := 148000 / (8.314 * kelvin 950)) (l := 2091000) (u := 2093500) (a := 4.7766e-7) (b := 4.7825e-7)
    (exp_dol 14 0.5535 (by norm_num [kelvin]) (by norm_num) (by norm_num)) (exp_gor 14 0.5537 (by norm_num [kelvin]) (by norm_num) (by norm_num) (by norm_num))
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [kelvin], by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [a.1, a.2], by norm_num [abs_lt], ?_⟩
  rw [dif_minus, abs_lt]; constructor <;> linarith [b.1, b.2]

/-- Leva stran in vrednost z: enačba erf(z) = 0,6 ima natanko eno rešitev, na eno decimalko 0,6.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-z
besedilo: »Cementacija: $\dfrac{C_x - C_0}{C_s - C_0} = \dfrac{0{,}60 - 0{,}20}{1{,}20 - 0{,}20} = 0{,}40$, torej $\mathrm{erf}(z) = 1 - 0{,}40 = 0{,}60$; iz tabele $z \approx 0{,}6$.« -/
theorem naloga_1_z : ((0.60 : ℝ) - 0.20) / (1.20 - 0.20) = 0.40 ∧ (1 : ℝ) - 0.40 = 0.60 ∧ (∀ z, 1 - erf z = 0.40 ↔ erf z = 0.60) ∧ (∃! z, erf z = 0.60) ∧ ∀ z, erf z = 0.60 → |z - 0.6| < 0.05 := by
  have k := erf_obrat (a := 0.59) (b := 0.6) (v := 0.60) (erf_meji (l := 0.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
    (erf_meji (u := 0.7) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
  refine ⟨by norm_num, by norm_num, fun z => ?_, k.1, fun z hz => ?_⟩
  · constructor <;> intro h <;> linarith
  · have := k.2 z hz
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example : ∃ z, erf z = 0.60 ∧ |z - 0.6| < 0.05 := by
  obtain ⟨z, hz, -⟩ := naloga_1_z.2.2.2.1
  exact ⟨z, hz, naloga_1_z.2.2.2.2 z hz⟩

/-- Izražen čas in vmesni vrednosti.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-cas-obrazec
besedilo: »Iz $z = \dfrac{x}{2\sqrt{Dt}}$ sledi $t = \dfrac{x^2}{4 D z^2}$. Z $x = 8 \cdot 10^{-4}\,\mathrm{m}$ je $x^2 = 6{,}4 \cdot 10^{-7}\,\mathrm{m^2}$ in $4 D z^2 = 4 \cdot 1{,}10 \cdot 10^{-11} \cdot 0{,}36 = 1{,}584 \cdot 10^{-11}\,\mathrm{m^2/s}$.« -/
theorem naloga_1_cas_obrazec (x D t z : ℝ) (hx : 0 < x) (hD : 0 < D) (ht : 0 < t) (hz : 0 < z) :
    (z = x / (2 * √(D * t)) ↔ t = x ^ 2 / (4 * D * z ^ 2)) ∧ (8e-4 : ℝ) ^ 2 = 6.4e-7 ∧ (0.6 : ℝ) ^ 2 = 0.36 ∧ (4 : ℝ) * 1.10e-11 * 0.36 = 1.584e-11 :=
  ⟨cas hx hD ht hz, by norm_num, by norm_num, by norm_num⟩

example := naloga_1_cas_obrazec 8e-4 1.10e-11 40400 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Čas t pri tabelirani (zaokroženi) vrednosti z = 0,6 in D = 1,10·10⁻¹¹.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-1-cas
besedilo: »$t = \dfrac{6{,}4 \cdot 10^{-7}}{1{,}584 \cdot 10^{-11}} \approx 4{,}04 \cdot 10^4\,\mathrm{s}$, kar je približno $11{,}2\,\mathrm{h}$.« -/
theorem naloga_1_cas (t : ℝ) (ht : 0 < t) (h : 0.6 = 8e-4 / (2 * √(1.10e-11 * t))) : t = 6.4e-7 / 1.584e-11 ∧ |t - 4.04e4| < 0.005e4 ∧ |t / 3600 - 11.2| < 0.05 := by
  have e := (cas (by norm_num) (by norm_num) ht (by norm_num)).1 h
  refine ⟨by rw [e]; norm_num, ?_, ?_⟩ <;> rw [e] <;> norm_num [abs_lt]

example := naloga_1_cas ((8e-4) ^ 2 / (4 * 1.10e-11 * 0.6 ^ 2)) (by norm_num) ((cas (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 rfl)

/-! ## Naloga 2 -/

/-- Koncentracija na mestu x je stalna natanko tedaj, ko je njen časovni odvod povsod nič.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-stacionarno
besedilo: »Stacionarno stanje pomeni, da se koncentracija nikjer ne spreminja s časom: $\dfrac{\partial C}{\partial t} = 0$.« -/
theorem naloga_2_stacionarno (C : ℝ → ℝ → ℝ) (x : ℝ) : (∀ t s, C t x = C s x) ↔ ∀ t, HasDerivAt (fun s => C s x) 0 t := by
  constructor
  · intro h t
    rw [show (fun s => C s x) = fun _ => C 0 x from funext fun s => h s 0]
    exact hasDerivAt_const t _
  · intro h t s
    exact is_const_of_deriv_eq_zero (f := fun s => C s x) (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s

/-- V stacionarnem stanju 2. Fickov zakon da D·C'' = 0, zato C'' = 0; C'' je drugi odvod profila C(t, ·) po x, G njegov prvi odvod.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-drugi-odvod
besedilo: »Iz 2. Fickovega zakona sledi $D\,\dfrac{d^2 C}{dx^2} = 0$; ker $D$ ni nič, je $\dfrac{d^2 C}{dx^2} = 0$.« -/
theorem naloga_2_drugi_odvod (C : ℝ → ℝ → ℝ) (G : ℝ → ℝ) (D C'' t x : ℝ) (hD : D ≠ 0) (h1 : ∀ y, HasDerivAt (C t) (G y) y) (h2 : HasDerivAt G C'' x)
    (stac : ∀ t s, C t x = C s x) (fick : HasDerivAt (fun s => C s x) (D * C'') t) : D * deriv (deriv (C t)) x = 0 ∧ deriv (deriv (C t)) x = 0 := by
  rw [show deriv (C t) = G from funext fun y => (h1 y).deriv, h2.deriv]
  have e : D * C'' = 0 := fick.unique ((naloga_2_stacionarno C x).1 stac t)
  exact ⟨e, (mul_eq_zero.1 e).resolve_left hD⟩

example := naloga_2_drugi_odvod (fun _ x => 2 * x) (fun _ => 2) 3e-11 0 1 5 (by norm_num) (fun y => by simpa using (hasDerivAt_id' y).const_mul 2) (hasDerivAt_const _ _) (fun _ _ => rfl) (by simpa using hasDerivAt_const (1 : ℝ) (2 * 5 : ℝ))

/-- V plasti [x₁, x₂]: drugi odvod je nič natanko za premice; odvod premice je povsod a.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-premica
besedilo: »Funkcija z drugim odvodom nič je premica: $C(x) = a x + b$, njen odvod $\dfrac{dC}{dx} = a$ je povsod enak.« -/
theorem naloga_2_premica (C : ℝ → ℝ) (x₁ x₂ : ℝ) (h : x₁ < x₂) :
    (∃ G : ℝ → ℝ, (∀ x ∈ Icc x₁ x₂, HasDerivWithinAt C (G x) (Icc x₁ x₂) x) ∧ ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt G 0 (Icc x₁ x₂) x) ↔
      ∃ a b, (∀ x ∈ Icc x₁ x₂, C x = a * x + b) ∧ ∀ x ∈ Icc x₁ x₂, HasDerivWithinAt C a (Icc x₁ x₂) x := by
  constructor
  · rintro ⟨G, h1, h2⟩
    have p := premica h h1 h2
    refine ⟨(C x₂ - C x₁) / (x₂ - x₁), C x₁ - (C x₂ - C x₁) / (x₂ - x₁) * x₁, fun x hx => by rw [(p x hx).2]; ring, fun x hx => ?_⟩
    rw [← (p x hx).1]; exact h1 x hx
  · rintro ⟨a, b, -, h2⟩
    exact ⟨fun _ => a, h2, fun x _ => hasDerivWithinAt_const x _ a⟩

example := naloga_2_premica (fun x => -250 * x + 2) 0.002 0.006 (by norm_num)

/-- Naklon premice skozi robni točki in tok v vsaki plasti.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-tok
besedilo: »Premica gre skozi točki $(x_1, C_1)$ in $(x_2, C_2)$, zato je $a = \dfrac{C_2 - C_1}{x_2 - x_1}$. Po 1. Fickovem zakonu je $J = -D\,\dfrac{C_2 - C_1}{x_2 - x_1}$, enak v vsaki plasti stene.« -/
theorem naloga_2_tok (C : ℝ → ℝ) (D a b x₁ x₂ C₁ C₂ : ℝ) (h : x₁ < x₂) (hC : ∀ x ∈ Icc x₁ x₂, C x = a * x + b) (h1 : C x₁ = C₁) (h2 : C x₂ = C₂) :
    a = (C₂ - C₁) / (x₂ - x₁) ∧ ∀ x ∈ Icc x₁ x₂, -D * derivWithin C (Icc x₁ x₂) x = -D * ((C₂ - C₁) / (x₂ - x₁)) := by
  have p : x₂ - x₁ ≠ 0 := by linarith
  have e : a = (C₂ - C₁) / (x₂ - x₁) := by
    rw [eq_div_iff p, ← h1, ← h2, hC x₁ ⟨le_rfl, h.le⟩, hC x₂ ⟨h.le, le_rfl⟩]; ring
  refine ⟨e, fun x hx => ?_⟩
  have d := ((premica_zgled a b x₁ x₂).1 x hx).congr hC (hC x hx)
  rw [d.derivWithin (uniqueDiffOn_Icc h x hx)]
  simp only [e]

example := naloga_2_tok (fun x => -250 * x + 2) 3e-11 (-250) 2 0.002 0.006 _ _ (by norm_num) (fun _ _ => rfl) rfl rfl

/-- Pod navedenimi pogoji: funkcija s stalno površinsko koncentracijo Cₛ, začetno C₀ (tudi daleč v kosu) in stalnim D, ki zadošča 2. Fickovemu zakonu, je dana z erf(z). (Dokazano je, da rešitev je; ne, da je edina.)
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-pogoji
besedilo: »Takrat je $\dfrac{C_x - C_0}{C_s - C_0} = 1 - \mathrm{erf}(z)$ z $z = \dfrac{x}{2\sqrt{Dt}}$.« -/
theorem naloga_2_pogoji (D C₀ Cs t x z : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) (hz : z = x / (2 * √(D * t))) :
    (profil D C₀ Cs t x - C₀) / (Cs - C₀) = 1 - erf z ∧ Fick2 D (profil D C₀ Cs) ∧ (∀ t, profil D C₀ Cs t 0 = Cs) ∧
      (∀ x > 0, Tendsto (fun t => profil D C₀ Cs t x) (𝓝[>] 0) (𝓝 C₀)) ∧ ∀ t > 0, Tendsto (profil D C₀ Cs t) atTop (𝓝 C₀) := by
  have r := resitev_erf D C₀ Cs hD h
  exact ⟨by rw [hz]; exact r.1 t x, r.2⟩

example := naloga_2_pogoji 1.95e-11 0.2 1.2 14100 5e-4 _ (by norm_num) (by norm_num) rfl

/-- Leva stran (delež med 0 in 1) določa natanko en z, ker erf strogo narašča.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-en-z
besedilo: »Izbrana koncentracija $C_x$ določa levo stran, ta pa natanko eno vrednost $z$, ker funkcija napake z $z$ samo narašča.« -/
theorem naloga_2_en_z (C₀ Cs Cx : ℝ) (h : 0 < (Cx - C₀) / (Cs - C₀)) (h1 : (Cx - C₀) / (Cs - C₀) < 1) : StrictMono erf ∧ ∃! z, (Cx - C₀) / (Cs - C₀) = 1 - erf z := by
  refine ⟨erf_narasca, ?_⟩
  obtain ⟨b, hb⟩ := (erf_limita.eventually (lt_mem_nhds (show 1 - (Cx - C₀) / (Cs - C₀) < 1 by linarith))).exists
  obtain ⟨z, hz, u⟩ := (erf_obrat (a := 0) (by rw [erf_nic]; linarith) hb).1
  exact ⟨z, by simp only [hz]; ring, fun w hw => u w (by simp only at hw ⊢; linarith)⟩

example := naloga_2_en_z 0.2 1.2 0.7 (by norm_num) (by norm_num)

/-- Izražena globina in razmerje globin iste koncentracije ob dveh časih.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-2-koren
besedilo: »Iz $z = \dfrac{x}{2\sqrt{Dt}}$ sledi $x = 2 z \sqrt{D t}$. Pri stalnih $z$ in $D$ je $x$ sorazmeren s $\sqrt{t}$, zato $\dfrac{x_2}{x_1} = \sqrt{\dfrac{t_2}{t_1}}$.« -/
theorem naloga_2_koren (D C₀ Cs t₁ t₂ x₁ x₂ z : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) (h1 : 0 < t₁) (h2 : 0 < t₂) (hx : 0 < x₁) :
    (z = x₁ / (2 * √(D * t₁)) ↔ x₁ = 2 * z * √(D * t₁)) ∧ 2 * z * √(D * t₁) = 2 * z * √D * √t₁ ∧ (profil D C₀ Cs t₁ x₁ = profil D C₀ Cs t₂ x₂ ↔ x₂ / x₁ = √(t₂ / t₁)) := by
  have w := Real.sqrt_pos.2 (mul_pos hD h1)
  refine ⟨?_, by rw [Real.sqrt_mul hD.le]; ring, ?_⟩
  · rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · rw [globini h hD hD h1 h2 hx, mul_div_mul_left _ _ hD.ne']

example := naloga_2_koren 1e-9 0 1 3600 14400 0.003 0.006 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 3 -/

/-- Globina izbrane koncentracije: v globini 2z√(Dt) je ves čas ista koncentracija; zapis s korenom časa.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-globina
besedilo: »Globina izbrane koncentracije je $x = 2 z \sqrt{D t}$, torej pri isti temperaturi sorazmerna s $\sqrt{t}$.« -/
theorem naloga_3_globina (D C₀ Cs z t : ℝ) (hD : 0 < D) (ht : 0 < t) :
    profil D C₀ Cs t (2 * z * √(D * t)) = C₀ + (Cs - C₀) * (1 - erf z) ∧ 2 * z * √(D * t) = 2 * z * √D * √t := by
  have w := Real.sqrt_pos.2 (mul_pos hD ht)
  refine ⟨?_, by rw [Real.sqrt_mul hD.le]; ring⟩
  rw [profil, show 2 * z * √(D * t) / (2 * √(D * t)) = z by field_simp]

example := naloga_3_globina 5.9e-12 0.2 1.2 0.5 14400 (by norm_num) (by norm_num)

/-- Dvakratni čas da √2-krat globlji sloj (ne dvakrat), dvakratna globina zahteva natanko štirikratni čas; pri 4 h je to 16 h.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-predlog
besedilo: »Pri dvakratnem času se globina poveča za faktor $\sqrt{2} \approx 1{,}41$, torej le za $41\,\%$. Predlog ne drži; pri $900\,^\circ\mathrm{C}$ bi potrebovali $4 \cdot 4 = 16\,\mathrm{h}$.« -/
theorem naloga_3_predlog (D C₀ Cs t x y u : ℝ) (hD : 0 < D) (h : Cs ≠ C₀) (ht : 0 < t) (hx : 0 < x) (hu : 0 < u) :
    (profil D C₀ Cs t x = profil D C₀ Cs (2 * t) y ↔ y / x = √2) ∧ |√2 - 1.41| < 0.005 ∧ |(√2 - 1) * 100 - 41| < 0.5 ∧ √2 ≠ 2 ∧
      (profil D C₀ Cs 4 x = profil D C₀ Cs u (2 * x) ↔ u = 4 * 4) ∧ (4 : ℝ) * 4 = 16 := by
  have k := abs_lt.1 (kor (x := 2) (a := 1.414) (e := 0.001) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  refine ⟨?_, ?_, ?_, fun e => by linarith [k.2], (enaka_koncentracija D C₀ Cs 4 u x x hD h (by norm_num) hu hx).2, by norm_num⟩
  · rw [globini h hD hD ht (by positivity) hx, mul_div_mul_left _ _ hD.ne', mul_div_cancel_right₀ _ ht.ne']
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := naloga_3_predlog 5.9e-12 0.2 1.2 14400 5e-4 7e-4 16 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ista koncentracija v dvakratni globini ob istem času zahteva natanko štirikrat večji D.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-stirikrat
besedilo: »Pri enakem času mora biti produkt $D t$ štirikrat večji, torej $\dfrac{D_2}{D_1} = 4$.« -/
theorem naloga_3_stirikrat (D E C₀ Cs t x : ℝ) (hD : 0 < D) (hE : 0 < E) (h : Cs ≠ C₀) (ht : 0 < t) (hx : 0 < x) :
    (profil D C₀ Cs t x = profil E C₀ Cs t (2 * x) ↔ E * t = 4 * (D * t)) ∧ (E * t = 4 * (D * t) ↔ E / D = 4) := by
  have p := mul_pos hD ht
  constructor
  · rw [globini h hD hE ht ht hx, mul_div_cancel_right₀ _ hx.ne', eq_comm, Real.sqrt_eq_iff_eq_sq (by positivity) (by norm_num), div_eq_iff p.ne']
    norm_num
  · rw [div_eq_iff hD.ne', ← mul_assoc, mul_left_inj' ht.ne']

example := naloga_3_stirikrat 5.9e-12 2.4e-11 0.2 1.2 14400 5e-4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje koeficientov je 4 natanko pri taki obratni temperaturi.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-obratna
besedilo: »Iz $\dfrac{D_2}{D_1} = e^{\frac{Q}{R}\left(\frac{1}{T_1} - \frac{1}{T_2}\right)}$ sledi $\dfrac{1}{T_2} = \dfrac{1}{T_1} - \dfrac{R \ln 4}{Q}$.« -/
theorem naloga_3_obratna (D₀ Q R T₁ T₂ : ℝ) (hD : D₀ ≠ 0) (hQ : 0 < Q) (hR : 0 < R) :
    Dif D₀ Q R T₂ / Dif D₀ Q R T₁ = exp (Q / R * (1 / T₁ - 1 / T₂)) ∧ (Dif D₀ Q R T₂ / Dif D₀ Q R T₁ = 4 ↔ 1 / T₂ = 1 / T₁ - R * log 4 / Q) := by
  have r := razmerje hD Q R T₂ T₁
  refine ⟨r, ?_⟩
  have k : exp (Q / R * (1 / T₁ - 1 / T₂)) = 4 ↔ Q / R * (1 / T₁ - 1 / T₂) = log 4 :=
    ⟨fun h => by rw [← h, log_exp], fun h => by rw [h, exp_log (by norm_num)]⟩
  rw [r, k]
  constructor
  · intro h; rw [← h]; field_simp; ring
  · intro h; rw [h]; field_simp; ring

example := naloga_3_obratna 2.3e-5 148000 8.314 1173.15 1291 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ln4 : 1.38629 < log 4 ∧ log 4 < 1.3863 := by
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  constructor <;> norm_num <;> linarith

/-- Vrednosti obeh členov.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-clena
besedilo: »$T_1 = 1173{,}15\,\mathrm{K}$, $\dfrac{1}{T_1} = 8{,}524 \cdot 10^{-4}\,\mathrm{K^{-1}}$; $\dfrac{R \ln 4}{Q} = \dfrac{8{,}314 \cdot 1{,}386}{148\,000} = 7{,}79 \cdot 10^{-5}\,\mathrm{K^{-1}}$.« -/
theorem naloga_3_clena : kelvin 900 = 1173.15 ∧ |(1 : ℝ) / 1173.15 - 8.524e-4| < 0.0005e-4 ∧ |log 4 - 1.386| < 0.0005 ∧ |(8.314 : ℝ) * 1.386 / 148000 - 7.79e-5| < 0.005e-5 ∧
    |8.314 * log 4 / 148000 - 7.79e-5| < 0.005e-5 := by
  have a := ln4
  refine ⟨by norm_num [kelvin], by norm_num [abs_lt], ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2]

/-- Temperatura, pri kateri je D štirikrat večji kot pri 900 °C.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naloga-3-temperatura
besedilo: »$\dfrac{1}{T_2} = 8{,}524 \cdot 10^{-4} - 0{,}779 \cdot 10^{-4} = 7{,}745 \cdot 10^{-4}\,\mathrm{K^{-1}}$, zato $T_2 \approx 1291\,\mathrm{K}$, kar je približno $1018\,^\circ\mathrm{C}$.« -/
theorem naloga_3_temperatura (D₀ T : ℝ) (hD : D₀ ≠ 0) (hT : 0 < T) (h : Dif D₀ 148000 8.314 T / Dif D₀ 148000 8.314 (kelvin 900) = 4) :
    (8.524e-4 : ℝ) - 0.779e-4 = 7.745e-4 ∧ |1 / T - 7.745e-4| < 0.0005e-4 ∧ |T - 1291| < 0.5 ∧ |T - 273.15 - 1018| < 0.5 := by
  have a := ln4
  have e := (naloga_3_obratna D₀ 148000 8.314 (kelvin 900) T hD (by norm_num) (by norm_num)).2.1 h
  rw [naloga_1_kelvini.1] at e
  have l1 : 7.7452e-4 < 1 / T := by rw [e]; norm_num; linarith [a.2]
  have l2 : 1 / T < 7.7454e-4 := by rw [e]; norm_num; linarith [a.1]
  have t1 : 7.7452e-4 * T < 1 := (lt_div_iff₀ hT).1 l1
  have t2 : 1 < 7.7454e-4 * T := (div_lt_iff₀ hT).1 l2
  refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- pomozno -/
theorem temperatura_zgled : 0 < 1 / (1 / kelvin 900 - 8.314 * log 4 / 148000) ∧
    Dif 2.3e-5 148000 8.314 (1 / (1 / kelvin 900 - 8.314 * log 4 / 148000)) / Dif 2.3e-5 148000 8.314 (kelvin 900) = 4 := by
  refine ⟨?_, (naloga_3_obratna 2.3e-5 148000 8.314 _ _ (by norm_num) (by norm_num) (by norm_num)).2.2 (one_div_one_div _)⟩
  have a := ln4
  have : 0 < 1 / kelvin 900 - 8.314 * log 4 / 148000 := by rw [naloga_1_kelvini.1]; norm_num; linarith [a.2]
  positivity

example := naloga_3_temperatura 2.3e-5 _ (by norm_num) temperatura_zgled.1 temperatura_zgled.2

/-! ## Na sliki in Preveri se -/

/-- Logaritmirana zveza za vsak T; točke (1/T, ln D) ležijo na premici z naklonom −Q/R.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#logaritemska-premica
besedilo: »$$\ln D = \ln D_0 - \frac{Q}{R} \cdot \frac{1}{T}$$« -/
theorem logaritemska_premica (D₀ Q R T : ℝ) (hD : 0 < D₀) : log (Dif D₀ Q R T) = log D₀ - Q / R * (1 / T) := by
  rw [(naloga_1_logaritem D₀ Q R T T hD).1, div_mul_div_comm, mul_one]

example := logaritemska_premica 2.3e-5 148000 8.314 1273.15 (by norm_num)

/-- Naklon med dvema meritvama pri različnih temperaturah.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#naklon
besedilo: »Naklon premice je $-\dfrac{Q}{R}$.« -/
theorem naklon (D₀ Q R S T : ℝ) (hD : 0 < D₀) (h : 1 / S ≠ 1 / T) : (log (Dif D₀ Q R T) - log (Dif D₀ Q R S)) / (1 / T - 1 / S) = -(Q / R) := by
  have : 1 / T - 1 / S ≠ 0 := sub_ne_zero.2 h.symm
  rw [logaritemska_premica _ _ _ _ hD, logaritemska_premica _ _ _ _ hD, div_eq_iff this]; ring

example := naklon 2.3e-5 148000 8.314 1173.15 1373.15 (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren36 : |√(1e-11 * 3600) - 1.9e-4| < 0.05e-4 ∧ |√(1e-11 * 3600) - 0.2 * mm| < 0.05 * mm := by
  have k := abs_lt.1 (kor (x := 1e-11 * 3600) (a := 1.897e-4) (e := 0.002e-4) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> rw [abs_lt] <;> norm_num [mm] at k ⊢ <;> constructor <;> linarith [k.1, k.2]

/-- Napačni račun brez korena da 3,6·10⁻⁸ (napačni odgovor 0,00004 mm), kar ni √(Dt).
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-brez-korena
besedilo: »To je $D \cdot t = 3{,}6 \cdot 10^{-8}$ brez korena. Globina je $\sqrt{Dt}$, šele koren dá metre.« -/
theorem kviz_brez_korena : (1e-11 : ℝ) * 3600 = 3.6e-8 ∧ |(3.6e-8 : ℝ) - 0.00004 * mm| < 0.000005 * mm ∧ (1e-11 : ℝ) * 3600 ≠ √(1e-11 * 3600) := by
  refine ⟨by norm_num, by norm_num [mm, abs_lt], fun h => ?_⟩
  have := (abs_lt.1 koren36.1).1
  rw [← h] at this; norm_num at this

/-- Napačni račun s časom v urah da okoli 0,003 mm; 1 h ima 60·60 s.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-ure
besedilo: »To je $\sqrt{10^{-11} \cdot 1}$: čas si vstavil v urah. Čas mora biti v sekundah, $1\,\mathrm{h} = 3600\,\mathrm{s}$.« -/
theorem kviz_ure : |√(1e-11 * 1) - 0.003 * mm| < 0.0005 * mm ∧ (60 : ℝ) * 60 = 3600 ∧ √(1e-11 * 1) < √(1e-11 * 3600) := by
  refine ⟨?_, by norm_num, Real.sqrt_lt_sqrt (by norm_num) (by norm_num)⟩
  have k := abs_lt.1 (kor (x := 1e-11 * 1) (a := 3.16e-6) (e := 0.01e-6) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  rw [abs_lt]; norm_num [mm] at k ⊢; constructor <;> linarith [k.1, k.2]

/-- Značilna globina po eni uri.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-globina
besedilo: »$\sqrt{Dt} = \sqrt{10^{-11} \cdot 3600} = \sqrt{3{,}6 \cdot 10^{-8}} \approx 1{,}9 \cdot 10^{-4}\,\mathrm{m}$, torej okoli $0{,}2\,\mathrm{mm}$.« -/
theorem kviz_globina : (1e-11 : ℝ) * 3600 = 3.6e-8 ∧ |√3.6e-8 - 1.9e-4| < 0.05e-4 ∧ |√3.6e-8 - 0.2 * mm| < 0.05 * mm := by
  have e : (1e-11 : ℝ) * 3600 = 3.6e-8 := by norm_num
  exact ⟨e, e ▸ koren36.1, e ▸ koren36.2⟩

/-- Noben profil z drugim odvodom 0 v plasti od 0 do 2 mm (stacionarno stanje po 2. Fickovem zakonu) nima v globinah 0, 1, 2 mm vrednosti 1,2; 0,6; 0,5.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-ukrivljen
besedilo: »Ta profil je ukrivljen. Ukrivljen profil se po 2. Fickovem zakonu s časom še spreminja, torej stanje ni stacionarno.« -/
theorem kviz_ukrivljen : ¬ ∃ C G : ℝ → ℝ, (∀ x ∈ Icc (0 : ℝ) 2, HasDerivWithinAt C (G x) (Icc 0 2) x) ∧ (∀ x ∈ Icc (0 : ℝ) 2, HasDerivWithinAt G 0 (Icc 0 2) x) ∧
    C 0 = 1.2 ∧ C 1 = 0.6 ∧ C 2 = 0.5 := by
  rintro ⟨C, G, h1, h2, a, b, c⟩
  have k := (premica (by norm_num) h1 h2 1 ⟨by norm_num, by norm_num⟩).2
  rw [a, b, c] at k; norm_num at k

/-- Stalen profil: gradient in tok sta nič.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-stalen
besedilo: »Pri enaki koncentraciji povsod je gradient nič, zato je tudi tok nič« -/
theorem kviz_stalen (C : ℝ → ℝ) (D : ℝ) (h : ∀ x, C x = 0.6) (x : ℝ) : deriv C x = 0 ∧ -D * deriv C x = 0 := by
  have : C = fun _ => 0.6 := funext h
  rw [this]; simp

example := kviz_stalen (fun _ => 0.6) 1e-11 (fun _ => rfl) 1

/-- Vrednosti 1,2; 0,9; 0,6 ležijo na natanko eni premici; padec na milimeter je 0,3.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-premica
besedilo: »na vsak milimeter enak padec, tu $0{,}3\,\mathrm{kg/m^3}$.« -/
theorem kviz_premica (a b : ℝ) : (a * 0 + b = 1.2 ∧ a * 1 + b = 0.9 ∧ a * 2 + b = 0.6) ↔ a = -0.3 ∧ b = 1.2 := by
  constructor
  · rintro ⟨h1, h2, h3⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Izražena debelina; napačni račun D/(ΔC·J) da 6,25 mm.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-debelina-obrazec
besedilo: »Iz $J = D \dfrac{\Delta C}{\Delta x}$ sledi $\Delta x = \dfrac{D\,\Delta C}{J}$.« -/
theorem kviz_debelina_obrazec (J D c d : ℝ) (hJ : 0 < J) (hd : 0 < d) : (J = D * (c / d) ↔ d = D * c / J) ∧ (3e-11 : ℝ) / 0.8 / 6e-9 = 6.25 * mm ∧ 6.25 * mm ≠ 4 * mm := by
  refine ⟨?_, by norm_num [mm], by norm_num [mm]⟩
  rw [eq_div_iff hJ.ne', ← mul_div_assoc, eq_div_iff hd.ne']
  constructor <;> intro h <;> linarith

example := kviz_debelina_obrazec 6e-9 3e-11 0.8 0.004 (by norm_num) (by norm_num)

/-- Količnik potenc.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-potence
besedilo: »Napaka v potencah: $10^{-11} / 10^{-9} = 10^{-2}$, ne $10^{-3}$.« -/
theorem kviz_potence : (10 : ℝ) ^ (-11 : ℤ) / 10 ^ (-9 : ℤ) = 10 ^ (-2 : ℤ) ∧ (10 : ℝ) ^ (-11 : ℤ) / 10 ^ (-9 : ℤ) ≠ 10 ^ (-3 : ℤ) := by norm_num

/-- Debelina d stacionarne plošče s tokom 6·10⁻⁹.
trditev: UNI-UMFS-MAT1/difuzija-v-trdnem#kviz-debelina
besedilo: »$\Delta x = \dfrac{D\,\Delta C}{J} = \dfrac{3 \cdot 10^{-11} \cdot 0{,}8}{6 \cdot 10^{-9}} = 0{,}004\,\mathrm{m} = 4\,\mathrm{mm}$.« -/
theorem kviz_debelina (d : ℝ) (hd : 0 < d) : (6e-9 = 3e-11 * (0.8 / d) ↔ d = 3e-11 * 0.8 / 6e-9) ∧ (3e-11 : ℝ) * 0.8 / 6e-9 = 0.004 ∧ 0.004 = 4 * mm :=
  ⟨(kviz_debelina_obrazec 6e-9 3e-11 0.8 d (by norm_num) hd).1, by norm_num, by norm_num [mm]⟩

example := kviz_debelina 0.004 (by norm_num)

end Evklid.Lekcije.UNI_UMFS_MAT1.DifuzijaVTrdnem
