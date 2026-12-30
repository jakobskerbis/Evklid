/-
vir: content/lessons/UNI-ULFS-STATKIN/trenje.md
sha256: 8644633ee6d27c35c00ad1b62378347db943279a730b6a0305fc7ba1015fe137
Model: sile, dolžine in mase so realna števila v enotah SI, kot v stopinjah `st x` = x·π/180. Telo na podlagi z naklonom α (`Rav`): N vzdolž normale, trenje F navzgor po
klancu, Z vsota drugih sil; ravnotežje je vektorska enačba, iz nje sta F in N izpeljana. Coulombov zakon je predpostavka modela: `Miruje` = obstajata F in N iz ravnotežja z
0 ≤ N in |F| ≤ μ N; `Drsi` = 2. Newtonov zakon s trenjem μ N nasproti hitrosti. Na vodoravnih tleh je trenje šteto nasproti potisku (−F). Lestev in prevrnitev sta ravnotežji
sil in momentov (`mom` = x F_y − y F_x). »≈« so meje na zapisana mesta za natančne vrednosti in za račun z zaokroženimi, kjer ga lekcija zapiše (0,15 N in 0,8 N v vrsticah
140 in 141 lekcija računa iz zaokroženega 11 543; iz natančnega N sta 1731,51 in 9234,7).
Ni v Leanu: Coulombov zakon sam (41, 47, 49: izkustvo in definiciji), tabela F(P) in opis grafa, začetek vrstice 207 (natančno je −108,95, zaokroženo −109,0 in ne −108,9),
vloga ploščine in mikroskopska razlaga, smer lepenja v besedah in avto, ki spelje, vrstica 255 (določenost pri več stikih), enote, zgodbe, analogija s kartico, besedila nalog,
navodila in ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFS_STATKIN.Trenje

open Real

/-! ## Orodje -/

/-- Točka ali vektor v ravnini s komponentama (x, y). -/
abbrev T := ℝ × ℝ
/-- Moment sile F s krajevnim vektorjem prijemališča r, pozitiven v nasprotni smeri urnega kazalca. -/
def mom (r F : T) : ℝ := r.1 * F.2 - r.2 * F.1
/-- Kot v stopinjah. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
/-- pomozno -/
theorem k3 : 1.7320508 < √3 ∧ √3 < 1.7320509 := by
  have := abs_lt.1 (kor 3 1.73205085 0.00000005 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem c30 : cos (st 30) = √3 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]
/-- pomozno -/
theorem s30 : sin (st 30) = 1 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, sin_pi_div_six]
/-- pomozno -/
theorem c60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/
theorem s60 : sin (st 60) = √3 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three]
/-- Meje za arctan pri x ≥ 0.
pomozno -/
theorem atn {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7 ≤ arctan x ∧ arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 := by
  have h1 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => arctan x - (x - x ^ 3 / 3 + x ^ 5 / 5 - x ^ 7 / 7))
      (1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7)) x := fun x => by
    have := (Real.hasDerivAt_arctan x).fun_sub ((((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub ((hasDerivAt_pow 7 x).div_const 7))
    simpa using this
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => (x - x ^ 3 / 3 + x ^ 5 / 5) - arctan x)
      ((1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2)) x := fun x => by
    have := (((hasDerivAt_id' x).fun_sub ((hasDerivAt_pow 3 x).div_const 3)).fun_add
      ((hasDerivAt_pow 5 x).div_const 5)).fun_sub (Real.hasDerivAt_arctan x)
    simpa using this
  have m1 := monotone_of_deriv_nonneg (fun x => (h1 x).differentiableAt) fun x => by
    rw [(h1 x).deriv, show 1 / (1 + x ^ 2) - (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5 - 7 * x ^ 6 / 7) = x ^ 8 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have m2 := monotone_of_deriv_nonneg (fun x => (h2 x).differentiableAt) fun x => by
    rw [(h2 x).deriv, show (1 - 3 * x ^ 2 / 3 + 5 * x ^ 4 / 5) - 1 / (1 + x ^ 2) = x ^ 6 / (1 + x ^ 2) by field_simp; ring]
    positivity
  have h1 := m1 hx
  have h2 := m2 hx
  simp at h1 h2
  constructor <;> linarith
/-- Kot v stopinjah iz mej za arctan (0 ≤ v).
pomozno -/
theorem kotm (v d e : ℝ) (hv : 0 ≤ v) (h0 : 0 ≤ d - e) (h1 : (d - e) * 3.1416 < 180 * (v - v ^ 3 / 3 + v ^ 5 / 5 - v ^ 7 / 7))
    (h2 : 180 * (v - v ^ 3 / 3 + v ^ 5 / 5) < (d + e) * 3.1415) (he : 0 < e) : |arctan v * 180 / π - d| < e := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4; have p0 := pi_pos
  obtain ⟨a1, a2⟩ := atn hv
  rw [abs_lt]
  constructor
  · have : d - e < arctan v * 180 / π := by rw [lt_div_iff₀ p0]; nlinarith
    linarith
  · have : arctan v * 180 / π < d + e := by rw [div_lt_iff₀ p0]; nlinarith
    linarith
/-- Meje za kot v stopinjah, kadar je v med lo in hi.
pomozno -/
theorem koti (v lo hi d e : ℝ) (hl : lo ≤ v) (hh : v ≤ hi) (h1 : |arctan lo * 180 / π - d| < e) (h2 : |arctan hi * 180 / π - d| < e) :
    |arctan v * 180 / π - d| < e := by
  have p0 := pi_pos
  have a1 := Real.arctan_mono hl
  have a2 := Real.arctan_mono hh
  rw [abs_lt] at *
  have b1 : arctan lo * 180 / π ≤ arctan v * 180 / π := by gcongr
  have b2 : arctan v * 180 / π ≤ arctan hi * 180 / π := by gcongr
  constructor <;> linarith [h1.1, h2.2]
/-- pomozno -/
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
/-- pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20
  have h2 := pi_lt_d20
  rw [abs_le]; constructor <;> norm_num at * <;> linarith
/-- pomozno -/
theorem kot_blizu (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |q| = q ∧ |q| ≤ 1 ∧ |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  refine ⟨abs_of_nonneg hq0, by rw [abs_of_nonneg hq0, hq]; linarith, ?_⟩
  rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
    abs_of_nonneg (by positivity)]
  exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
/-- pomozno -/
theorem cos_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.cos (θ * π / 180) - (1 - q ^ 2 / 2 + q ^ 4 / 24 - q ^ 6 / 720 + q ^ 8 / 40320)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  obtain ⟨a, b, d⟩ := kot_blizu θ q hq h0 h1
  have h := (taylor_sin_cos q b).1
  rw [a] at h
  have e := (abs_cos_sub_cos_le (θ * π / 180) q).trans d
  rw [abs_le] at *; constructor <;> linarith [e.1, e.2, h.1, h.2]
/-- pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) :
    |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  obtain ⟨a, b, d⟩ := kot_blizu θ q hq h0 h1
  have h := (taylor_sin_cos q b).2
  rw [a] at h
  have e := (abs_sin_sub_sin_le (θ * π / 180) q).trans d
  rw [abs_le] at *; constructor <;> linarith [e.1, e.2, h.1, h.2]
/-- pomozno -/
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
/-- pomozno -/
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

/-! ## Model: stik s podlago -/

/-- Enotska smer navzgor po klancu z naklonom α. -/
noncomputable def tn (α : ℝ) : T := (cos α, sin α)
/-- Enotska normala klanca (stran od podlage). -/
noncomputable def nm (α : ℝ) : T := (-sin α, cos α)
/-- Ravnotežje telesa na podlagi z naklonom α: normalna sila N, sila trenja F (pozitivna navzgor po klancu), Z vsota vseh drugih sil (teža, potisk). -/
def Rav (α : ℝ) (Z : T) (F N : ℝ) : Prop := N • nm α + F • tn α + Z = 0
/-- Coulombov zakon lepenja: telo obmiruje, če obstajata F in N, ki dasta ravnotežje, podlaga ne vleče (0 ≤ N) in je |F| ≤ μ N. -/
def Miruje (μ α : ℝ) (Z : T) : Prop := ∃ F N, Rav α Z F N ∧ 0 ≤ N ∧ |F| ≤ μ * N
/-- Drsenje (2. Newtonov zakon): masa m, pospešek a navzgor po klancu, s = ±1 predznak relativne hitrosti; trenje μ N kaže nasproti hitrosti. -/
def Drsi (μ α : ℝ) (Z : T) (m s a N : ℝ) : Prop := (m * a) • tn α = N • nm α - (s * (μ * N)) • tn α + Z

/-- pomozno -/
theorem rav_iff (α : ℝ) (Z : T) (F N : ℝ) : Rav α Z F N ↔ F = -(Z.1 * cos α + Z.2 * sin α) ∧ N = Z.1 * sin α - Z.2 * cos α := by
  have h := sin_sq_add_cos_sq α
  rw [Rav, Prod.ext_iff]
  simp only [nm, tn, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination cos α * h1 + sin α * h2 - F * h, by linear_combination -sin α * h1 + cos α * h2 - N * h⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨by linear_combination -Z.1 * h, by linear_combination -Z.2 * h⟩
/-- pomozno -/
theorem mir_iff (μ α : ℝ) (Z : T) : Miruje μ α Z ↔ 0 ≤ Z.1 * sin α - Z.2 * cos α ∧ |Z.1 * cos α + Z.2 * sin α| ≤ μ * (Z.1 * sin α - Z.2 * cos α) := by
  constructor
  · rintro ⟨F, N, h, h0, h1⟩; obtain ⟨rfl, rfl⟩ := (rav_iff _ _ _ _).1 h; exact ⟨h0, by rwa [abs_neg] at h1⟩
  · rintro ⟨h0, h1⟩; exact ⟨_, _, (rav_iff _ _ _ _).2 ⟨rfl, rfl⟩, h0, by rwa [abs_neg]⟩
/-- pomozno -/
theorem drsi_iff (μ α : ℝ) (Z : T) (m s a N : ℝ) : Drsi μ α Z m s a N ↔ N = Z.1 * sin α - Z.2 * cos α ∧ m * a = Z.1 * cos α + Z.2 * sin α - s * (μ * N) := by
  have h := sin_sq_add_cos_sq α
  rw [Drsi, Prod.ext_iff]
  simp only [nm, tn, Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  generalize s * (μ * N) = q
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination sin α * h1 - cos α * h2 - N * h, by linear_combination cos α * h1 + sin α * h2 - (m * a + q) * h⟩
  · rintro ⟨rfl, h2⟩
    rw [h2]; exact ⟨by linear_combination Z.1 * h, by linear_combination Z.2 * h⟩
/-- pomozno -/
theorem rav0 (P G F N : ℝ) : Rav 0 (P, -G) (-F) N ↔ N = G ∧ F = P := by
  rw [rav_iff]; simp only [cos_zero, sin_zero]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem mir0 (μ P G : ℝ) (hP : 0 ≤ P) (hG : 0 ≤ G) : Miruje μ 0 (P, -G) ↔ P ≤ μ * G := by
  rw [mir_iff]; simp [cos_zero, sin_zero, abs_of_nonneg hP, hG]
/-- pomozno -/
theorem klan (α G F N : ℝ) : Rav α (0, -G) F N ↔ F = G * sin α ∧ N = G * cos α := by
  rw [rav_iff]; constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by simp at h1 ⊢; linarith, by simp at h2 ⊢; linarith⟩
/-- pomozno -/
theorem mirk (μ α G : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) : Miruje μ α (0, -G) ↔ tan α ≤ μ := by
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have s : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith)
  rw [mir_iff, tan_eq_sin_div_cos, div_le_iff₀ c]
  simp only [zero_mul, zero_add, zero_sub, neg_mul, neg_neg, abs_neg]
  rw [abs_of_nonneg (by positivity)]
  constructor
  · rintro ⟨-, h⟩; exact le_of_mul_le_mul_left (by linarith) hG
  · intro h; exact ⟨by positivity, by nlinarith⟩

/-! ## Razlaga -/

/-- Kovček s težo 200 na vodoravnih tleh, potisk P; trenje F nasproti potisku.
trditev: UNI-ULFS-STATKIN/trenje#kovcek-ravnotezje
besedilo: »Navpično ravnotežje da $N = G = 200\,\mathrm{N}$. Vodoravno velja $F = P$, dokler kovček miruje.« -/
theorem kovcek_ravnotezje (P F N : ℝ) : Rav 0 (P, -200) (-F) N ↔ N = 200 ∧ F = P := rav0 P 200 F N

/-- Do 80 kovček miruje s silo lepenja F = P, pri 80 je F enaka meji, nad 80 ne miruje več.
trditev: UNI-ULFS-STATKIN/trenje#kovcek-meja
besedilo: »Do $80\,\mathrm{N}$ tla vračajo natanko toliko, kolikor potiskaš. Pri $80\,\mathrm{N}$ je meja dosežena.« -/
theorem kovcek_meja (P : ℝ) (hP : 0 ≤ P) : (Miruje 0.4 0 (P, -200) ↔ P ≤ 80) ∧ (∀ F N, Rav 0 (P, -200) (-F) N → F = P ∧ (P = 80 ↔ F = 0.4 * N)) := by
  refine ⟨by rw [mir0 _ _ _ hP (by norm_num)]; norm_num, fun F N h => ?_⟩
  obtain ⟨rfl, rfl⟩ := (rav0 _ _ _ _).1 h; exact ⟨rfl, by norm_num⟩
example := (kovcek_meja 40 (by norm_num)).2 40 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- Ko kovček drsi, je trenje 60 ne glede na potisk P.
trditev: UNI-ULFS-STATKIN/trenje#kovcek-drsi
besedilo: »Ko kovček zdrsne, sila trenja pade na stalnih $60\,\mathrm{N}$, ne glede na to, kako močno potiskaš.« -/
theorem kovcek_drsi (P m a N : ℝ) (h : Drsi 0.3 0 (P, -200) m 1 a N) : 0.3 * N = 60 ∧ m * a = P - 60 := by
  obtain ⟨h1, h2⟩ := (drsi_iff _ _ _ _ _ _ _).1 h
  simp at h1 h2; rw [h1] at h2 ⊢; norm_num at h2 ⊢; exact h2
example := kovcek_drsi 90 20 1.5 200 ((drsi_iff _ _ _ _ _ _ _).2 (by norm_num))

/-- Potisk 90: ne miruje; drsi s trenjem 60, neuravnoteženih ostane 30, pospešek je pozitiven.
trditev: UNI-ULFS-STATKIN/trenje#kovcek-90
besedilo: »Potisk presega mejo $80\,\mathrm{N}$, zato kovček drsi in velja $\mu_\mathrm{t} N = 0{,}3 \cdot 200\,\mathrm{N}$. Preostalih $30\,\mathrm{N}$ ni uravnoteženih, zato kovček pospešuje« -/
theorem kovcek_90 (m a N : ℝ) (hm : 0 < m) (h : Drsi 0.3 0 (90, -200) m 1 a N) : (90 : ℝ) > 80 ∧ ¬ Miruje 0.4 0 (90, -200) ∧ 0.3 * N = 0.3 * 200 ∧ (0.3 : ℝ) * 200 = 60 ∧
    m * a = 30 ∧ 0 < a := by
  obtain ⟨h1, h2⟩ := kovcek_drsi _ _ _ _ h
  have h3 : m * a = 30 := by rw [h2]; norm_num
  exact ⟨by norm_num, by rw [mir0 _ _ _ (by norm_num) (by norm_num)]; norm_num, by rw [h1]; norm_num, by norm_num, h3, by
    by_contra h; nlinarith⟩
example := kovcek_90 20 1.5 200 (by norm_num) ((drsi_iff _ _ _ _ _ _ _).2 (by norm_num))

/-- Klanec: ravnotežje vzdolž klanca in pravokotno nanj.
trditev: UNI-ULFS-STATKIN/trenje#klanec
besedilo: »$$F = G \sin\alpha, \qquad N = G \cos\alpha$$« -/
theorem klanec (α G F N : ℝ) : Rav α (0, -G) F N ↔ F = G * sin α ∧ N = G * cos α := klan α G F N

/-- Pogoj lepenja za sili s klanca.
trditev: UNI-ULFS-STATKIN/trenje#klanec-pogoj
besedilo: »Pogoj $F \le \mu_\mathrm{l} N$ postane $G\sin\alpha \le \mu_\mathrm{l} G \cos\alpha$, torej« -/
theorem klanec_pogoj (α G μ F N : ℝ) (h : Rav α (0, -G) F N) : F ≤ μ * N ↔ G * sin α ≤ μ * G * cos α := by
  obtain ⟨rfl, rfl⟩ := (klan _ _ _ _).1 h; rw [mul_assoc]
example := klanec_pogoj 0 200 0.4 0 200 ((klan _ _ _ _).2 (by simp))

/-- Telo s težo G > 0 miruje na klancu 0 ≤ α < 90° natanko tedaj, ko je tan α ≤ μ.
trditev: UNI-ULFS-STATKIN/trenje#klanec-tangens
besedilo: »$$\tan\alpha \le \mu_\mathrm{l}$$« -/
theorem klanec_tangens (μ α G : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) : Miruje μ α (0, -G) ↔ tan α ≤ μ := mirk μ α G hG h0 h1
example := klanec_tangens 0.4 0 200 (by norm_num) le_rfl (by positivity)

/-- Znak 12 %: kot klanca, za katerega je tan α = 0,12.
trditev: UNI-ULFS-STATKIN/trenje#znak
besedilo: »pomeni $\tan\alpha = 0{,}12$, torej $\alpha \approx 6{,}8^\circ$« -/
theorem znak (α : ℝ) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : tan α = 0.12) : α = arctan 0.12 ∧ |α * 180 / π - 6.8| < 0.05 := by
  have e : α = arctan 0.12 := by rw [← h, arctan_tan (by linarith) h1]
  exact ⟨e, by rw [e]; exact kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := znak (arctan 0.12) (Real.arctan_nonneg.2 (by norm_num)) (arctan_lt_pi_div_two _) (tan_arctan _)

/-- Karta: plastnici na razdalji d (vodoravno) z višinsko razliko h; pot dolžine L pod kotom α.
trditev: UNI-ULFS-STATKIN/trenje#karta
besedilo: »Na topografski karti dobiš $\tan\alpha$ kot razliko višin dveh plastnic, deljeno z vodoravno razdaljo med njima.« -/
theorem karta (L α d h : ℝ) (hd : 0 < d) (e : (d, h) = L • tn α) : tan α = h / d := by
  have h1 : d = L * cos α := congrArg Prod.fst e
  have h2 : h = L * sin α := congrArg Prod.snd e
  have hL : L ≠ 0 := by rintro rfl; rw [zero_mul] at h1; exact hd.ne' h1
  rw [h1, h2, mul_div_mul_left _ _ hL, tan_eq_sin_div_cos]
example := karta 2 0 2 0 (by norm_num) (by ext <;> simp [tn])

/-- Natovorjen in prazen avto (teži G in k G): potrebna sila in meja narasteta za isti faktor k, pogoj mirovanja je isti.
trditev: UNI-ULFS-STATKIN/trenje#natovorjen
besedilo: »Potrebna sila $G\sin\alpha$ in meja $\mu_\mathrm{l} G\cos\alpha$ sta obe sorazmerni z $G$. Če avto obtežiš, narasteta v enakem razmerju in teža se pokrajša. Natovorjen in prazen avto zdrsneta pri istem naklonu.« -/
theorem natovorjen (μ α G k : ℝ) (hG : 0 < G) (hk : 0 < k) (h0 : 0 ≤ α) (h1 : α < π / 2) : (k * G) * sin α = k * (G * sin α) ∧ μ * (k * G) * cos α = k * (μ * G * cos α) ∧
    (Miruje μ α (0, -(k * G)) ↔ Miruje μ α (0, -G)) :=
  ⟨by ring, by ring, by rw [mirk μ α _ (by positivity) h0 h1, mirk μ α G hG h0 h1]⟩
example := natovorjen 0.4 0 200 2 (by norm_num) (by norm_num) le_rfl (by positivity)

/-- F in N sta iz ravnotežja enolični; telo miruje natanko tedaj, ko zanju velja |F| ≤ μ N (in podlaga ne vleče).
trditev: UNI-ULFS-STATKIN/trenje#postopek
besedilo: »Preveri $|F| \le \mu_\mathrm{l} N$. Če velja, telo miruje.« -/
theorem postopek (μ α : ℝ) (Z : T) (F N : ℝ) (h : Rav α Z F N) : Miruje μ α Z ↔ 0 ≤ N ∧ |F| ≤ μ * N := by
  constructor
  · rintro ⟨F', N', h', h0, h1⟩
    obtain ⟨rfl, rfl⟩ := (rav_iff _ _ _ _).1 h; obtain ⟨rfl, rfl⟩ := (rav_iff _ _ _ _).1 h'; exact ⟨h0, h1⟩
  · rintro ⟨h0, h1⟩; exact ⟨F, N, h, h0, h1⟩
example := postopek 0.4 0 (60, -200) (-60) 200 ((rav0 _ _ _ _).2 (by norm_num))

/-! ## Rešeni primeri -/

/-- Vodoraven potisk P na vodoravnih tleh.
trditev: UNI-ULFS-STATKIN/trenje#p1-formula
besedilo: »Ravnotežje: $N = G$ in $F = P$; pogoj mirovanja: $F \le \mu_\mathrm{l} N$« -/
theorem p1_formula (μ G P F N : ℝ) (hG : 0 ≤ G) (hP : 0 ≤ P) : (Rav 0 (P, -G) (-F) N ↔ N = G ∧ F = P) ∧
    (Rav 0 (P, -G) (-F) N → (Miruje μ 0 (P, -G) ↔ F ≤ μ * N)) := by
  refine ⟨rav0 P G F N, fun h => ?_⟩
  obtain ⟨rfl, rfl⟩ := (rav0 _ _ _ _).1 h; exact mir0 _ _ _ hP hG
example := (p1_formula 0.4 200 60 60 200 (by norm_num) (by norm_num)).2 ((rav0 _ _ _ _).2 (by norm_num))

/-- Normalna sila je enaka teži 200 pri vsakem vodoravnem potisku P.
trditev: UNI-ULFS-STATKIN/trenje#p1-n
besedilo: »Potisk je vodoraven, zato navpično velja $N = G = 200\,\mathrm{N}$.« -/
theorem p1_n (P F N : ℝ) (h : Rav 0 (P, -200) F N) : N = 200 := ((rav0 P 200 (-F) N).1 (by rwa [neg_neg])).1
example := p1_n 60 (-60) 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- Meja lepenja.
trditev: UNI-ULFS-STATKIN/trenje#p1-meja
besedilo: »Meja lepenja: $\mu_\mathrm{l} N = 0{,}4 \cdot 200\,\mathrm{N} = 80\,\mathrm{N}$.« -/
theorem p1_meja (P F N : ℝ) (h : Rav 0 (P, -200) F N) : 0.4 * N = 0.4 * 200 ∧ (0.4 : ℝ) * 200 = 80 := ⟨by rw [p1_n P F N h], by norm_num⟩
example := p1_meja 60 (-60) 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- Sila lepenja pri mirovanju.
trditev: UNI-ULFS-STATKIN/trenje#p1-f
besedilo: »Predpostavimo mirovanje: $F = P = 60\,\mathrm{N}$.« -/
theorem p1_f (F N : ℝ) (h : Rav 0 (60, -200) (-F) N) : F = 60 := ((rav0 _ _ _ _).1 h).2
example := p1_f 60 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- Pogoj lepenja je izpolnjen.
trditev: UNI-ULFS-STATKIN/trenje#p1-pogoj
besedilo: »Ker je $60\,\mathrm{N} \le 80\,\mathrm{N}$, predpostavka drži.« -/
theorem p1_pogoj : (60 : ℝ) ≤ 80 ∧ Miruje 0.4 0 (60, -200) := ⟨by norm_num, by rw [mir0 _ _ _ (by norm_num) (by norm_num)]; norm_num⟩

/-- Odgovor: miruje, F = 60 in ne 80.
trditev: UNI-ULFS-STATKIN/trenje#p1-odgovor
besedilo: »Odgovor: kovček se ne premakne. Sila lepenja je $60\,\mathrm{N}$, ne $80\,\mathrm{N}$.« -/
theorem p1_odgovor : Miruje 0.4 0 (60, -200) ∧ ∀ F N, Rav 0 (60, -200) (-F) N → F = 60 ∧ F ≠ 80 :=
  ⟨p1_pogoj.2, fun F N h => by rw [p1_f F N h]; norm_num⟩
example := p1_odgovor.2 60 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- pomozno -/
theorem pas (β G P F N : ℝ) : Rav 0 (P * cos β, P * sin β - G) (-F) N ↔ N + P * sin β = G ∧ P * cos β = F := by
  rw [show P * sin β - G = -(G - P * sin β) by ring, rav0]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- Pas pod kotom β: navpično ravnotežje.
trditev: UNI-ULFS-STATKIN/trenje#pas-navpicno
besedilo: »Navpično: $N + P\sin\beta = G$« -/
theorem pas_navpicno (β G P F N : ℝ) (h : Rav 0 (P * cos β, P * sin β - G) (-F) N) : N + P * sin β = G := ((pas _ _ _ _ _).1 h).1
example := pas_navpicno 0 200 60 60 200 ((pas _ _ _ _ _).2 (by norm_num))

/-- Pas pod kotom β: vodoravno, ko je trenje na meji F = μ N.
trditev: UNI-ULFS-STATKIN/trenje#pas-vodoravno
besedilo: »Vodoravno na meji: $P\cos\beta = \mu_\mathrm{l} N$« -/
theorem pas_vodoravno (β μ G P N : ℝ) (h : Rav 0 (P * cos β, P * sin β - G) (-(μ * N)) N) : P * cos β = μ * N := ((pas _ _ _ _ _).1 h).2
example := pas_vodoravno 0 0.4 200 80 200 ((pas _ _ _ _ _).2 (by norm_num))

/-- Normalna sila je pri vlečenju navzgor (0 < β < 180°, P > 0) manjša od teže.
trditev: UNI-ULFS-STATKIN/trenje#pas-n
besedilo: »zato $N = G - P\sin\beta$. Normalna sila je manjša od teže.« -/
theorem pas_n (β G P F N : ℝ) (hP : 0 < P) (h0 : 0 < β) (h1 : β < π) (h : Rav 0 (P * cos β, P * sin β - G) (-F) N) : N = G - P * sin β ∧ N < G := by
  have := mul_pos hP (sin_pos_of_pos_of_lt_pi h0 h1)
  have := pas_navpicno _ _ _ _ _ h; exact ⟨by linarith, by linarith⟩
example := pas_n (π / 2) 200 60 0 140 (by norm_num) (by positivity) (by linarith [pi_pos]) ((pas _ _ _ _ _).2 (by norm_num))

/-- Na meji zdrsa: enačba za P.
trditev: UNI-ULFS-STATKIN/trenje#pas-meja
besedilo: »Na meji zdrsa: $P\cos\beta = \mu_\mathrm{l}(G - P\sin\beta)$.« -/
theorem pas_meja (β μ G P N : ℝ) (h : Rav 0 (P * cos β, P * sin β - G) (-(μ * N)) N) : P * cos β = μ * (G - P * sin β) := by
  rw [pas_vodoravno _ _ _ _ _ h, ← pas_navpicno _ _ _ _ _ h]; ring
example := pas_meja 0 0.4 200 80 200 ((pas _ _ _ _ _).2 (by norm_num))

/-- Izrazimo P (imenovalec pozitiven).
trditev: UNI-ULFS-STATKIN/trenje#pas-p
besedilo: »Izrazimo $P$: $P = \dfrac{\mu_\mathrm{l} G}{\cos\beta + \mu_\mathrm{l}\sin\beta}$.« -/
theorem pas_p (β μ G P : ℝ) (h : 0 < cos β + μ * sin β) : P * cos β = μ * (G - P * sin β) ↔ P = μ * G / (cos β + μ * sin β) := by
  rw [eq_div_iff h.ne']; constructor <;> intro h <;> linarith
example := pas_p 0 0.4 200 80 (by norm_num)

/-- pomozno -/
theorem pas_ocena : 75.04 < 80 / (√3 / 2 + 0.2) ∧ 80 / (√3 / 2 + 0.2) < 75.05 := by
  obtain ⟨h1, h2⟩ := k3
  constructor
  · rw [lt_div_iff₀ (by positivity)]; linarith
  · rw [div_lt_iff₀ (by positivity)]; linarith

/-- Številska vrednost mejne sile.
trditev: UNI-ULFS-STATKIN/trenje#pas-vrednost
besedilo: »Vstavimo $\cos 30^\circ \approx 0{,}866$ in $\mu_\mathrm{l}\sin 30^\circ = 0{,}2$: $P = \dfrac{80\,\mathrm{N}}{1{,}066} \approx 75{,}0\,\mathrm{N}$.« -/
theorem pas_vrednost : |cos (st 30) - 0.866| < 0.0005 ∧ 0.4 * sin (st 30) = 0.2 ∧ |0.4 * 200 / (cos (st 30) + 0.4 * sin (st 30)) - 75.0| < 0.05 ∧ (0.4 : ℝ) * 200 = 80 ∧
    |(80 : ℝ) / 1.066 - 75.0| < 0.05 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨h3, h4⟩ := pas_ocena
  refine ⟨by rw [c30, abs_lt]; constructor <;> linarith, by rw [s30]; norm_num, ?_, by norm_num, by norm_num [abs_lt]⟩
  rw [c30, s30, show (0.4 * 200 : ℝ) = 80 by norm_num, show (0.4 * (1 / 2) : ℝ) = 0.2 by norm_num, abs_lt]; constructor <;> linarith

/-- Kontrola za mejno silo P: normalna sila, meja in vodoravna komponenta.
trditev: UNI-ULFS-STATKIN/trenje#pas-kontrola
besedilo: »Kontrola: $N = 200\,\mathrm{N} - 37{,}5\,\mathrm{N} = 162{,}5\,\mathrm{N}$, $\mu_\mathrm{l} N = 65{,}0\,\mathrm{N}$, $P\cos\beta \approx 65{,}0\,\mathrm{N}$. Ujema se.« -/
theorem pas_kontrola (P N : ℝ) (h : Rav 0 (P * cos (st 30), P * sin (st 30) - 200) (-(0.4 * N)) N) : |N - 162.5| < 0.05 ∧ (200 - 37.5 : ℝ) = 162.5 ∧
    |P * sin (st 30) - 37.5| < 0.05 ∧ |0.4 * N - 65.0| < 0.05 ∧ |P * cos (st 30) - 65.0| < 0.05 ∧ P * cos (st 30) = 0.4 * N := by
  obtain ⟨h3, h4⟩ := pas_ocena
  have a := pas_navpicno _ _ _ _ _ h
  have b := pas_vodoravno _ _ _ _ _ h
  have e : P = 80 / (√3 / 2 + 0.2) := by
    rw [s30] at a; rw [c30] at b; rw [eq_div_iff (by positivity)]; linarith
  rw [← e] at h3 h4
  rw [b]; rw [s30] at a ⊢
  refine ⟨?_, by norm_num, ?_, ?_, ?_, rfl⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := pas_kontrola (80 / (√3 / 2 + 0.2)) (200 - 80 / (√3 / 2 + 0.2) / 2) ((pas _ _ _ _ _).2 (by
  rw [s30, c30]; have : (√3 / 2 + 0.2 : ℝ) ≠ 0 := by positivity
  exact ⟨by ring, by field_simp; ring⟩))

/-- Odgovor: kovček miruje natanko do sile P ≈ 75, kar je manj kot 80 pri vodoravnem potisku.
trditev: UNI-ULFS-STATKIN/trenje#pas-odgovor
besedilo: »Odgovor: kovček zdrsne pri sili v pasu približno $75\,\mathrm{N}$. To je manj kot $80\,\mathrm{N}$ pri vodoravnem potisku, ker vlečenje navzgor zmanjša $N$.« -/
theorem pas_odgovor (P : ℝ) (hP : 0 ≤ P) : (Miruje 0.4 0 (P * cos (st 30), P * sin (st 30) - 200) ↔ P ≤ 80 / (√3 / 2 + 0.2)) ∧ |80 / (√3 / 2 + 0.2) - 75| < 0.5 ∧
    80 / (√3 / 2 + 0.2) < 80 := by
  obtain ⟨h3, h4⟩ := pas_ocena
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, by linarith⟩
  rw [mir_iff, le_div_iff₀ (by positivity), c30, s30]
  simp only [cos_zero, sin_zero, mul_zero, mul_one, add_zero, zero_sub, neg_sub]
  have : 0 ≤ P * √3 := by positivity
  rw [abs_of_nonneg (by positivity)]
  constructor
  · rintro ⟨-, h⟩; linarith
  · intro h; exact ⟨by linarith, by linarith⟩
example := pas_odgovor 60 (by norm_num)

/-- Karta: naklon ceste, ki se na vodoravni razdalji d dvigne za Δh.
trditev: UNI-ULFS-STATKIN/trenje#karta-formula
besedilo: »$\tan\alpha = \dfrac{\Delta h}{d}$« -/
theorem karta_formula (L α d h : ℝ) (hd : 0 < d) (e : (d, h) = L • tn α) : tan α = h / d := karta L α d h hd e
example := karta_formula 2 0 2 0 (by norm_num) (by ext <;> simp [tn])

/-- Sili in pogoj za avto na klancu.
trditev: UNI-ULFS-STATKIN/trenje#avto-formula
besedilo: »$F = G\sin\alpha$, $N = G\cos\alpha$, pogoj: $F \le \mu_\mathrm{l} N$« -/
theorem avto_formula (μ α G F N : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : Rav α (0, -G) F N) : F = G * sin α ∧ N = G * cos α ∧ (Miruje μ α (0, -G) ↔ F ≤ μ * N) := by
  obtain ⟨rfl, rfl⟩ := (klan _ _ _ _).1 h
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have s : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 (by linarith)
  rw [postopek μ α _ _ _ h, abs_of_nonneg (by positivity)]
  exact ⟨rfl, rfl, fun h => h.2, fun h => ⟨by positivity, h⟩⟩
example := avto_formula 0.4 0 200 0 200 (by norm_num) le_rfl (by positivity) ((klan _ _ _ _).2 (by simp))

/-- Merilo karte 1 : 25 000; 1 m = 100 cm.
trditev: UNI-ULFS-STATKIN/trenje#avto-d
besedilo: »Vodoravna razdalja: $d = 1{,}0\,\mathrm{cm} \cdot 25\,000 = 25\,000\,\mathrm{cm} = 250\,\mathrm{m}$.« -/
theorem avto_d (d : ℝ) (h : d = 1.0 / 100 * 25000) : (1.0 : ℝ) * 25000 = 25000 ∧ d = 25000 / 100 ∧ d = 250 := by subst h; norm_num
example := avto_d 250 (by norm_num)

/-- Naklon ceste: Δh = 50, d = 250; naklon v odstotkih je 100 tan α.
trditev: UNI-ULFS-STATKIN/trenje#avto-naklon
besedilo: »Naklon: $\tan\alpha = \dfrac{50\,\mathrm{m}}{250\,\mathrm{m}} = 0{,}2$. To je $20\,\%$ oziroma $\alpha \approx 11{,}3^\circ$.« -/
theorem avto_naklon (L α : ℝ) (h0 : 0 ≤ α) (h1 : α < π / 2) (e : ((250, 50) : T) = L • tn α) : tan α = 50 / 250 ∧ (50 : ℝ) / 250 = 0.2 ∧ 100 * tan α = 20 ∧
    |α * 180 / π - 11.3| < 0.05 := by
  have h := karta L α 250 50 (by norm_num) e
  have e : α = arctan 0.2 := by rw [show (0.2 : ℝ) = tan α by rw [h]; norm_num, arctan_tan (by linarith) h1]
  exact ⟨h, by norm_num, by rw [h]; norm_num, by rw [e]; exact kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Klanec avta: 0 ≤ α < 90° in tan α = 0,2. -/
def Cesta (α : ℝ) : Prop := 0 ≤ α ∧ α < π / 2 ∧ tan α = 0.2
/-- pomozno -/
theorem cesta_ok : Cesta (arctan 0.2) := ⟨Real.arctan_nonneg.2 (by norm_num), arctan_lt_pi_div_two _, tan_arctan _⟩
/-- pomozno -/
theorem cesta {α : ℝ} (h : Cesta α) : 0.980580 < cos α ∧ cos α < 0.980581 ∧ sin α = 0.2 * cos α := by
  obtain ⟨h0, h1, h2⟩ := h
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have e : sin α = 0.2 * cos α := by rw [← h2, tan_mul_cos c.ne']
  have k := sin_sq_add_cos_sq α
  rw [e] at k
  exact ⟨by nlinarith, by nlinarith, e⟩
example := avto_naklon (250 / cos (arctan 0.2)) (arctan 0.2) cesta_ok.1 cesta_ok.2.1 (by
  have h := cesta cesta_ok
  have c : cos (arctan 0.2) ≠ 0 := by linarith [h.1]
  ext
  · simp only [tn, Prod.smul_fst, smul_eq_mul]; field_simp
  · simp only [tn, Prod.smul_snd, smul_eq_mul, h.2.2]; field_simp; norm_num)

/-- Teža avta.
trditev: UNI-ULFS-STATKIN/trenje#avto-teza
besedilo: »Teža: $G = 1200\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 11\,772\,\mathrm{N}$.« -/
theorem avto_teza : (1200 : ℝ) * 9.81 = 11772 := by norm_num

/-- Potrebna sila lepenja in normalna sila.
trditev: UNI-ULFS-STATKIN/trenje#avto-sili
besedilo: »Ravnotežje zahteva $F = G\sin\alpha \approx 2309\,\mathrm{N}$; normalna sila je $N = G\cos\alpha \approx 11\,543\,\mathrm{N}$.« -/
theorem avto_sili (α F N : ℝ) (hα : Cesta α) (h : Rav α (0, -11772) F N) : F = 11772 * sin α ∧ |F - 2309| < 0.5 ∧ N = 11772 * cos α ∧ |N - 11543| < 0.5 := by
  obtain ⟨h1, h2, h3⟩ := cesta hα
  obtain ⟨rfl, rfl⟩ := (klan _ _ _ _).1 h
  refine ⟨rfl, ?_, rfl, ?_⟩
  · rw [h3, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith
example := avto_sili _ _ _ cesta_ok ((klan _ _ _ _).2 ⟨rfl, rfl⟩)

/-- Led: meja je manjša od potrebne sile.
trditev: UNI-ULFS-STATKIN/trenje#avto-led
besedilo: »Led: $\mu_\mathrm{l} N = 0{,}15 \cdot 11\,543\,\mathrm{N} \approx 1731\,\mathrm{N}$. To je manj od potrebnih $2309\,\mathrm{N}$, zato lepenje ne zadošča.« -/
theorem avto_led (α F N : ℝ) (hα : Cesta α) (h : Rav α (0, -11772) F N) : |0.15 * N - 1731| < 0.55 ∧ |(0.15 * 11543 : ℝ) - 1731| < 0.5 ∧ 0.15 * N < F ∧ (1731 : ℝ) < 2309 ∧
    ¬ Miruje 0.15 α (0, -11772) := by
  obtain ⟨h1, h2, h3⟩ := cesta hα
  refine ⟨?_, by norm_num [abs_lt], ?_, by norm_num, by rw [mirk _ _ _ (by norm_num) hα.1 hα.2.1, hα.2.2]; norm_num⟩ <;> obtain ⟨rfl, rfl⟩ := (klan _ _ _ _).1 h
  · rw [abs_lt]; constructor <;> linarith
  · rw [h3]; linarith
example := avto_led _ _ _ cesta_ok ((klan _ _ _ _).2 ⟨rfl, rfl⟩)

/-- Suho: meja je večja, dejanska sila ostane 2309.
trditev: UNI-ULFS-STATKIN/trenje#avto-suho
besedilo: »Suho: $\mu_\mathrm{l} N = 0{,}8 \cdot 11\,543\,\mathrm{N} \approx 9234\,\mathrm{N}$. Meja je dovolj velika; dejanska sila lepenja ostane $2309\,\mathrm{N}$.« -/
theorem avto_suho (α F N : ℝ) (hα : Cesta α) (h : Rav α (0, -11772) F N) : |0.8 * N - 9234| < 0.9 ∧ |(0.8 * 11543 : ℝ) - 9234| < 0.5 ∧ F < 0.8 * N ∧ |F - 2309| < 0.5 ∧
    Miruje 0.8 α (0, -11772) := by
  obtain ⟨h1, h2, h3⟩ := cesta hα
  refine ⟨?_, by norm_num [abs_lt], ?_, (avto_sili _ _ _ hα h).2.1, by rw [mirk _ _ _ (by norm_num) hα.1 hα.2.1, hα.2.2]; norm_num⟩ <;>
    obtain ⟨rfl, rfl⟩ := (klan _ _ _ _).1 h
  · rw [abs_lt]; constructor <;> linarith
  · rw [h3]; linarith
example := avto_suho _ _ _ cesta_ok ((klan _ _ _ _).2 ⟨rfl, rfl⟩)

/-- Kontrola brez sil.
trditev: UNI-ULFS-STATKIN/trenje#avto-kontrola
besedilo: »Hitra kontrola brez sil: $\tan\alpha = 0{,}2$ je večji od $0{,}15$ in manjši od $0{,}8$.« -/
theorem avto_kontrola (α : ℝ) (hα : Cesta α) : tan α = 0.2 ∧ 0.15 < tan α ∧ tan α < 0.8 := by rw [hα.2.2]; norm_num
example := avto_kontrola _ cesta_ok

/-- Odgovor za vsako težo G > 0.
trditev: UNI-ULFS-STATKIN/trenje#avto-odgovor
besedilo: »Odgovor: na suhem asfaltu avto obstane, na ledu zdrsne. Masa avta na odločitev ne vpliva.« -/
theorem avto_odgovor (α G : ℝ) (hα : Cesta α) (hG : 0 < G) : Miruje 0.8 α (0, -G) ∧ ¬ Miruje 0.15 α (0, -G) := by
  rw [mirk _ _ _ hG hα.1 hα.2.1, mirk _ _ _ hG hα.1 hα.2.1, hα.2.2]; norm_num
example := avto_odgovor _ 11772 cesta_ok (by norm_num)

/-- Največji naklon a, pri katerem telo na klancu še miruje (0 ≤ a < 90°). -/
def NajvecjiKot (μ G a : ℝ) : Prop := IsGreatest {α | 0 ≤ α ∧ α < π / 2 ∧ Miruje μ α (0, -G)} a
/-- pomozno -/
theorem najvecji (μ G a : ℝ) (hμ : 0 ≤ μ) (hG : 0 < G) : NajvecjiKot μ G a ↔ a = arctan μ := by
  have k : IsGreatest {α | 0 ≤ α ∧ α < π / 2 ∧ Miruje μ α (0, -G)} (arctan μ) := by
    refine ⟨⟨Real.arctan_nonneg.2 hμ, arctan_lt_pi_div_two _, ?_⟩, ?_⟩
    · rw [mirk _ _ _ hG (Real.arctan_nonneg.2 hμ) (arctan_lt_pi_div_two _), tan_arctan]
    · rintro b ⟨h0, h1, h2⟩
      rw [mirk _ _ _ hG h0 h1] at h2
      rw [← arctan_tan (by linarith) h1]; exact arctan_mono h2
  exact ⟨fun h => h.unique k, fun h => h ▸ k⟩

/-- Mejni kot klanca.
trditev: UNI-ULFS-STATKIN/trenje#trak-formula
besedilo: »$\tan\alpha_\mathrm{max} = \mu_\mathrm{l}$« -/
theorem trak_formula (μ G a : ℝ) (hμ : 0 ≤ μ) (hG : 0 < G) (h : NajvecjiKot μ G a) : tan a = μ := by rw [(najvecji μ G a hμ hG).1 h, tan_arctan]
example := trak_formula 0.35 200 (arctan 0.35) (by norm_num) (by norm_num) ((najvecji _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Mejni pogoj za trak.
trditev: UNI-ULFS-STATKIN/trenje#trak-pogoj
besedilo: »Mejni pogoj: $\tan\alpha_\mathrm{max} = 0{,}35$.« -/
theorem trak_pogoj (G a : ℝ) (hG : 0 < G) (h : NajvecjiKot 0.35 G a) : tan a = 0.35 := trak_formula _ G a (by norm_num) hG h
example := trak_pogoj 200 (arctan 0.35) (by norm_num) ((najvecji _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Največji naklon traka; naklon 35 % je ravno meja, na strmejšem kovček ne miruje.
trditev: UNI-ULFS-STATKIN/trenje#trak-odgovor
besedilo: »$\alpha_\mathrm{max} \approx 19{,}3^\circ$. Naklon $35\,\%$ pomeni ravno $\tan\alpha = 0{,}35$, zato je kovček točno na meji; na vsakem strmejšem traku zdrsne.« -/
theorem trak_odgovor (G a : ℝ) (hG : 0 < G) (h : NajvecjiKot 0.35 G a) : |a * 180 / π - 19.3| < 0.05 ∧ (∀ α, 0 ≤ α → α < π / 2 → 100 * tan α = 35 → tan α = 0.35 ∧ α = a) ∧
    ∀ α, a < α → α < π / 2 → ¬ Miruje 0.35 α (0, -G) := by
  have e := (najvecji _ G a (by norm_num) hG).1 h
  refine ⟨by rw [e]; exact kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), fun α h0 h1 h2 => ?_, fun α h0 h1 h2 => ?_⟩
  · have : tan α = 0.35 := by linarith
    exact ⟨this, by rw [e, ← this, arctan_tan (by linarith) h1]⟩
  · have a0 : 0 ≤ a := by rw [e]; exact Real.arctan_nonneg.2 (by norm_num)
    exact absurd (h.2 ⟨by linarith, h1, h2⟩) (not_le.2 h0)
example := (trak_odgovor 200 (arctan 0.35) (by norm_num) ((najvecji _ _ _ (by norm_num) (by norm_num)).2 rfl)).2.2 (arctan 1) (arctan_strictMono (by norm_num)) (arctan_lt_pi_div_two _)
example := (trak_odgovor 200 (arctan 0.35) (by norm_num) ((najvecji _ _ _ (by norm_num) (by norm_num)).2 rfl)).2.1 (arctan 0.35) (Real.arctan_nonneg.2 (by norm_num))
  (arctan_lt_pi_div_two _) (by rw [tan_arctan]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Sila lepenja 60 ni enaka meji 80; z vrednostjo 80 ne bi bilo ravnotežja.
trditev: UNI-ULFS-STATKIN/trenje#napaka-meja
besedilo: »V primeru 1 bi tako dobil $80\,\mathrm{N}$, čeprav potiskaš le s $60\,\mathrm{N}$.« -/
theorem napaka_meja (N : ℝ) (h : Rav 0 (60, -200) (-60) N) : 0.4 * N = 80 ∧ ¬ Rav 0 (60, -200) (-80) N := by
  obtain ⟨rfl, -⟩ := (rav0 _ _ _ _).1 h; refine ⟨by norm_num, fun h => ?_⟩
  have := ((rav0 _ _ _ _).1 h).2; norm_num at this
example := napaka_meja 200 ((rav0 _ _ _ _).2 (by norm_num))

/-- Normalna sila: enaka teži le na vodoravnih tleh pri vodoravnem potisku; na klancu G cos α (manjša), pri vlečenju pod kotom G − P sin β.
trditev: UNI-ULFS-STATKIN/trenje#napaka-normalna
besedilo: »Na vodoravnih tleh brez poševnih sil res, drugod ne. Na klancu je $N = G\cos\alpha$, pri vlečenju pod kotom $N = G - P\sin\beta$.« -/
theorem napaka_normalna (G P α β F N : ℝ) : (Rav 0 (P, -G) F N → N = G) ∧ (Rav α (0, -G) F N → N = G * cos α) ∧
    (Rav 0 (P * cos β, P * sin β - G) F N → N = G - P * sin β) := by
  refine ⟨fun h => ((rav0 P G (-F) N).1 (by rwa [neg_neg])).1, fun h => ((klan _ _ _ _).1 h).2, fun h => ?_⟩
  have := ((pas β G P (-F) N).1 (by rwa [neg_neg])).1; linarith
example := (napaka_normalna 200 60 0 0 (-60) 200).1 ((rav0 _ _ _ _).2 (by norm_num))
example := (napaka_normalna 200 60 0 0 0 200).2.1 ((klan _ _ _ _).2 (by simp))
example := (napaka_normalna 200 60 0 0 (-60) 200).2.2 ((pas _ _ _ _ _).2 (by norm_num))

/-- pomozno -/
theorem dol_kl {μ α G m a N : ℝ} (h : Drsi μ α (0, -G) m (-1) a N) : N = G * cos α ∧ -(m * a) = G * sin α - μ * (G * cos α) := by
  obtain ⟨h1, h2⟩ := (drsi_iff _ _ _ _ _ _ _).1 h
  simp at h1 h2; subst h1; exact ⟨rfl, by rw [h2]; ring⟩

/-- Avto, ki že drsi navzdol (s = −1), ima pri μ_t < tan α pospešek navzdol; mirujoč bi pri tan α < μ_l ostal na mestu.
trditev: UNI-ULFS-STATKIN/trenje#napaka-drsenje
besedilo: »Zato drseči avto na klancu z $\mu_\mathrm{t} < \tan\alpha < \mu_\mathrm{l}$ ne obstane sam od sebe, čeprav bi mirujoč ostal na mestu.« -/
theorem napaka_drsenje (μt μl α G m a N : ℝ) (hG : 0 < G) (hm : 0 < m) (h0 : 0 ≤ α) (h1 : α < π / 2) (h2 : μt < tan α) (h3 : tan α < μl)
    (h : Drsi μt α (0, -G) m (-1) a N) : a < 0 ∧ Miruje μl α (0, -G) := by
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  refine ⟨?_, (mirk _ _ _ hG h0 h1).2 h3.le⟩
  have k := (dol_kl h).2
  rw [tan_eq_sin_div_cos, lt_div_iff₀ c] at h2
  have : 0 < G * (sin α - μt * cos α) := mul_pos hG (by linarith)
  by_contra ha; nlinarith
/-- pomozno -/
theorem drsi_ok : Drsi 0 (π / 4) (0, -(2 * √2)) 2 (-1) (-1) 2 := by
  have h : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  rw [drsi_iff, sin_pi_div_four, cos_pi_div_four]; constructor <;> simp only [] <;> linarith
example := napaka_drsenje 0 2 (π / 4) (2 * √2) 2 (-1) 2 (by positivity) (by norm_num) (by positivity) (by linarith [pi_pos]) (by rw [tan_pi_div_four]; norm_num)
  (by rw [tan_pi_div_four]; norm_num) drsi_ok

/-- Povzetek lepenja: F in N dobimo enolično iz ravnotežja, mirovanje pomeni |F| ≤ μ N (0 ≤ N).
trditev: UNI-ULFS-STATKIN/trenje#povzetek-lepenje
besedilo: »Lepenje: telo miruje, $|F| \le \mu_\mathrm{l} N$; velikost $F$ sledi iz ravnotežnih enačb.« -/
theorem povzetek_lepenje (μ α : ℝ) (Z : T) : ∃ F N, (∀ F' N', Rav α Z F' N' ↔ F' = F ∧ N' = N) ∧ (Miruje μ α Z ↔ 0 ≤ N ∧ |F| ≤ μ * N) :=
  ⟨_, _, fun _ _ => rav_iff _ _ _ _, postopek _ _ _ _ _ ((rav_iff _ _ _ _).2 ⟨rfl, rfl⟩)⟩

/-- Povzetek: klanec.
trditev: UNI-ULFS-STATKIN/trenje#povzetek-klanec
besedilo: »Na klancu telo miruje, dokler je $\tan\alpha \le \mu_\mathrm{l}$; teža se pokrajša.« -/
theorem povzetek_klanec (μ α : ℝ) (h0 : 0 ≤ α) (h1 : α < π / 2) : ∀ G, 0 < G → (Miruje μ α (0, -G) ↔ tan α ≤ μ) := fun G hG => mirk μ α G hG h0 h1
example := povzetek_klanec 0.4 0 le_rfl (by positivity) 200 (by norm_num)

/-! ## Za izpit, naloga 1: zaboj na klancu 25° -/

/-- pomozno -/
theorem s25 : 0.4226182 ≤ sin (st 25) ∧ sin (st 25) ≤ 0.4226183 := sin_meja 25 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem c25 : 0.9063077 ≤ cos (st 25) ∧ cos (st 25) ≤ 0.9063078 := cos_meja 25 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem o25 : 0 ≤ st 25 ∧ st 25 < π / 2 := by have := pi_pos; unfold st; constructor <;> linarith
/-- pomozno -/
theorem zab (α G P F N : ℝ) : Rav α (P, -G) F N ↔ F + P * cos α - G * sin α = 0 ∧ N = G * cos α + P * sin α := by
  rw [rav_iff]; constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by simp only [] at h1 ⊢; linarith, by simp only [] at h2 ⊢; linarith⟩
/-- Najmanjša in največja vodoravna sila P proti klancu, pri kateri telo miruje: spodnja in zgornja meja območja.
pomozno -/
theorem zab_mir (μ α G P : ℝ) (hμ : 0 < μ) (hs : 0 ≤ sin α) (hc : 0 < cos α) (h : 0 < cos α - μ * sin α) :
    Miruje μ α (P, -G) ↔ G * ((sin α - μ * cos α) / (cos α + μ * sin α)) ≤ P ∧ P ≤ G * ((sin α + μ * cos α) / (cos α - μ * sin α)) := by
  have h' : 0 < cos α + μ * sin α := by positivity
  rw [mir_iff, mul_div_assoc', mul_div_assoc', div_le_iff₀ h', le_div_iff₀ h, abs_le]
  simp only []
  constructor
  · rintro ⟨-, h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩
    have k : 0 ≤ μ * (P * sin α - -G * cos α) := by linarith
    exact ⟨by by_contra hn; push Not at hn; nlinarith, by linarith, by linarith⟩

/-- Brez sile P zaboj ne miruje.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-brez
besedilo: »Brez $P$ velja pogoj $\tan\alpha \le \mu_\mathrm{l}$. Ker je $\tan 25^\circ \approx 0{,}466 > 0{,}3$, zaboj zdrsne navzdol.« -/
theorem zaboj_brez (μ G : ℝ) (hG : 0 < G) : (Miruje μ (st 25) (0, -G) ↔ tan (st 25) ≤ μ) ∧ |tan (st 25) - 0.466| < 0.0005 ∧ (0.466 : ℝ) > 0.3 ∧ ¬ Miruje 0.3 (st 25) (0, -G) := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  have c0 : 0 < cos (st 25) := by linarith
  refine ⟨mirk _ _ _ hG o25.1 o25.2, ?_, by norm_num, ?_⟩
  · rw [tan_eq_sin_div_cos, abs_lt]
    exact ⟨by rw [lt_sub_iff_add_lt, lt_div_iff₀ c0]; linarith, by rw [sub_lt_iff_lt_add, div_lt_iff₀ c0]; linarith⟩
  · rw [mirk _ _ _ hG o25.1 o25.2, tan_eq_sin_div_cos, div_le_iff₀ c0, not_le]; linarith
example := zaboj_brez 0.3 600 (by norm_num)

/-- Ravnotežje z vodoravno silo P; pri P > 0 in sin α > 0 je normalna sila večja kot brez nje.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-ravnotezje
besedilo: »Vzdolž klanca: $F + P\cos\alpha - G\sin\alpha = 0$. Pravokotno na klanec: $N = G\cos\alpha + P\sin\alpha$. Vodoravna sila poveča normalno silo.« -/
theorem zaboj_ravnotezje (α G P F N : ℝ) : (Rav α (P, -G) F N ↔ F + P * cos α - G * sin α = 0 ∧ N = G * cos α + P * sin α) ∧
    (0 < P → 0 < sin α → G * cos α < G * cos α + P * sin α) := ⟨zab α G P F N, fun h1 h2 => by linarith [mul_pos h1 h2]⟩
example := (zaboj_ravnotezje (π / 2) 600 1 599 1).2 (by norm_num) (by norm_num)

/-- Najmanjša sila: pri F = μ N velja enačba, iz nje P_min; za manjši P telo ne miruje, pri P_min miruje.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-min
besedilo: »Najmanjša sila: zaboj teži navzdol, lepenje kaže navzgor in je na meji, $F = \mu_\mathrm{l} N$. Iz $G\sin\alpha - P\cos\alpha = \mu_\mathrm{l}(G\cos\alpha + P\sin\alpha)$ sledi $P_\mathrm{min} = G\,\dfrac{\sin\alpha - \mu_\mathrm{l}\cos\alpha}{\cos\alpha + \mu_\mathrm{l}\sin\alpha}$.« -/
theorem zaboj_min (μ α G P : ℝ) (hG : 0 ≤ G) (hμ : 0 < μ) (hs : 0 ≤ sin α) (hc : 0 < cos α) (h : 0 < cos α - μ * sin α) :
    (Rav α (P, -G) (μ * (G * cos α + P * sin α)) (G * cos α + P * sin α) ↔ G * sin α - P * cos α = μ * (G * cos α + P * sin α)) ∧
      (G * sin α - P * cos α = μ * (G * cos α + P * sin α) ↔ P = G * ((sin α - μ * cos α) / (cos α + μ * sin α))) ∧
      (P < G * ((sin α - μ * cos α) / (cos α + μ * sin α)) → ¬ Miruje μ α (P, -G)) ∧ Miruje μ α (G * ((sin α - μ * cos α) / (cos α + μ * sin α)), -G) := by
  have h' : 0 < cos α + μ * sin α := by positivity
  refine ⟨?_, ?_, fun hP hm => absurd ((zab_mir μ α G P hμ hs hc h).1 hm).1 (not_le.2 hP), (zab_mir μ α G _ hμ hs hc h).2 ⟨le_rfl, mul_le_mul_of_nonneg_left ?_ hG⟩⟩
  · rw [zab]; constructor
    · rintro ⟨h1, -⟩; linarith
    · intro h1; exact ⟨by linarith, rfl⟩
  · rw [mul_div_assoc', eq_div_iff h'.ne']; constructor <;> intro h <;> linarith
  · rw [div_le_div_iff₀ h' h]; nlinarith [sin_sq_add_cos_sq α]
example := (zaboj_min 1 0 5 (-6) (by norm_num) (by norm_num) (by simp) (by simp) (by simp)).2.2.1 (by simp; norm_num)

/-- pomozno -/
theorem pmin : 87.538 < 600 * ((sin (st 25) - 0.3 * cos (st 25)) / (cos (st 25) + 0.3 * sin (st 25))) ∧
    600 * ((sin (st 25) - 0.3 * cos (st 25)) / (cos (st 25) + 0.3 * sin (st 25))) < 87.540 := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  have h : 0 < cos (st 25) + 0.3 * sin (st 25) := by linarith
  rw [mul_div_assoc']
  exact ⟨by rw [lt_div_iff₀ h]; linarith, by rw [div_lt_iff₀ h]; linarith⟩
/-- pomozno -/
theorem pmax : 534.565 < 600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25))) ∧
    600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25))) < 534.567 := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  have h : 0 < cos (st 25) - 0.3 * sin (st 25) := by linarith
  rw [mul_div_assoc']
  exact ⟨by rw [lt_div_iff₀ h]; linarith, by rw [div_lt_iff₀ h]; linarith⟩

/-- Najmanjša sila, številsko.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-min-vrednost
besedilo: »Vstavimo $\sin 25^\circ \approx 0{,}4226$ in $\cos 25^\circ \approx 0{,}9063$: $P_\mathrm{min} = 600\,\mathrm{N} \cdot \dfrac{0{,}1507}{1{,}0331} \approx 87{,}5\,\mathrm{N}$.« -/
theorem zaboj_min_vrednost : |sin (st 25) - 0.4226| < 0.00005 ∧ |cos (st 25) - 0.9063| < 0.00005 ∧ |sin (st 25) - 0.3 * cos (st 25) - 0.1507| < 0.00005 ∧
    |cos (st 25) + 0.3 * sin (st 25) - 1.0331| < 0.00005 ∧ |(600 : ℝ) * (0.1507 / 1.0331) - 87.5| < 0.05 ∧
    |600 * ((sin (st 25) - 0.3 * cos (st 25)) / (cos (st 25) + 0.3 * sin (st 25))) - 87.5| < 0.05 := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25; obtain ⟨e, f⟩ := pmin
  refine ⟨?_, ?_, ?_, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Največja sila: F = −μ N; za večji P telo ne miruje.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-max
besedilo: »Največja sila: zaboj teži navzgor, lepenje kaže navzdol, $F = -\mu_\mathrm{l} N$. Dobimo $P_\mathrm{max} = G\,\dfrac{\sin\alpha + \mu_\mathrm{l}\cos\alpha}{\cos\alpha - \mu_\mathrm{l}\sin\alpha} = 600\,\mathrm{N} \cdot \dfrac{0{,}6945}{0{,}7795} \approx 534{,}6\,\mathrm{N}$.« -/
theorem zaboj_max (P : ℝ) : (Rav (st 25) (P, -600) (-(0.3 * (600 * cos (st 25) + P * sin (st 25)))) (600 * cos (st 25) + P * sin (st 25)) ↔
      P = 600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25)))) ∧
    (600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25))) < P → ¬ Miruje 0.3 (st 25) (P, -600)) ∧
    |sin (st 25) + 0.3 * cos (st 25) - 0.6945| < 0.00005 ∧ |cos (st 25) - 0.3 * sin (st 25) - 0.7795| < 0.00005 ∧ |(600 : ℝ) * (0.6945 / 0.7795) - 534.6| < 0.05 ∧
    |600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25))) - 534.6| < 0.05 := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25; obtain ⟨e, f⟩ := pmax
  have h : 0 < cos (st 25) - 0.3 * sin (st 25) := by linarith
  refine ⟨?_, fun hP hm => absurd ((zab_mir _ _ _ P (by norm_num) (by linarith) (by linarith) h).1 hm).2 (not_le.2 hP), ?_, ?_,
    by norm_num [abs_lt], ?_⟩
  · rw [zab, mul_div_assoc', eq_div_iff h.ne']
    constructor
    · rintro ⟨h1, -⟩; linarith
    · intro h1; exact ⟨by linarith, rfl⟩
  all_goals rw [abs_lt]; constructor <;> linarith
example := (zaboj_max 600).2.1 (by linarith [pmax.2])

/-- pomozno -/
theorem tan_vs (α μ G : ℝ) : G * ((sin α - μ * cos α) / (cos α + μ * sin α)) = G * tan (α - arctan μ) ∧
    G * ((sin α + μ * cos α) / (cos α - μ * sin α)) = G * tan (α + arctan μ) := by
  have k : 0 < cos (arctan μ) := cos_arctan_pos μ
  have e : sin (arctan μ) = μ * cos (arctan μ) := by nth_rw 2 [← tan_arctan μ]; rw [tan_mul_cos k.ne']
  constructor
  · rw [tan_eq_sin_div_cos, sin_sub, cos_sub, e, ← mul_div_mul_right _ _ k.ne']; congr 2 <;> ring
  · rw [tan_eq_sin_div_cos, sin_add, cos_add, e, ← mul_div_mul_right _ _ k.ne']; congr 2 <;> ring
/-- pomozno -/
theorem tan_oc (θ lo hi : ℝ) (sl su cl cu : ℝ) (h1 : sl ≤ sin (st θ) ∧ sin (st θ) ≤ su) (h2 : cl ≤ cos (st θ) ∧ cos (st θ) ≤ cu) (h0 : 0 < cl) (hl0 : 0 ≤ lo) (hh0 : 0 ≤ hi)
    (hl : lo * cu < sl) (hh : su < hi * cl) : lo < tan (st θ) ∧ tan (st θ) < hi := by
  have c0 : 0 < cos (st θ) := by linarith [h2.1]
  rw [tan_eq_sin_div_cos]
  exact ⟨by rw [lt_div_iff₀ c0]; nlinarith [h2.2, h1.1], by rw [div_lt_iff₀ c0]; nlinarith [h2.1, h1.2]⟩

/-- Kontrola: izraza sta G tan(α ∓ φ_l), φ_l = arctan 0,3; številsko tudi z zaokroženima kotoma 8,3° in 41,7°.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-kontrola
besedilo: »Kontrola z mejnim kotom lepenja $\varphi_\mathrm{l} = \arctan 0{,}3 \approx 16{,}7^\circ$: izraza sta enaka $G\tan(\alpha - \varphi_\mathrm{l}) = 600\,\mathrm{N} \cdot \tan 8{,}3^\circ \approx 87{,}5\,\mathrm{N}$ in $G\tan(\alpha + \varphi_\mathrm{l}) = 600\,\mathrm{N} \cdot \tan 41{,}7^\circ \approx 534{,}6\,\mathrm{N}$. Ujema se.« -/
theorem zaboj_kontrola : |arctan 0.3 * 180 / π - 16.7| < 0.05 ∧
    600 * ((sin (st 25) - 0.3 * cos (st 25)) / (cos (st 25) + 0.3 * sin (st 25))) = 600 * tan (st 25 - arctan 0.3) ∧
    600 * ((sin (st 25) + 0.3 * cos (st 25)) / (cos (st 25) - 0.3 * sin (st 25))) = 600 * tan (st 25 + arctan 0.3) ∧
    |600 * tan (st 25 - arctan 0.3) - 87.5| < 0.05 ∧ |600 * tan (st 25 + arctan 0.3) - 534.6| < 0.05 ∧
    (25 - 16.7 : ℝ) = 8.3 ∧ (25 + 16.7 : ℝ) = 41.7 ∧ |600 * tan (st 8.3) - 87.5| < 0.05 ∧ |600 * tan (st 41.7) - 534.6| < 0.05 := by
  obtain ⟨e1, e2⟩ := tan_vs (st 25) 0.3 600
  have a := tan_oc 8.3 0.1458 0.1459 _ _ _ _ (sin_meja 8.3 0.144356 0.144357 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (cos_meja 8.3 0.989525 0.989526 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := tan_oc 41.7 0.89095 0.89099 _ _ _ _ (sin_meja 41.7 0.665230 0.665231 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (cos_meja 41.7 0.746638 0.746639 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨kotm _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), e1, e2, ?_, ?_, by norm_num, by norm_num, ?_, ?_⟩
  · rw [← e1]; exact zaboj_min_vrednost.2.2.2.2.2
  · rw [← e2]; exact (zaboj_max 0).2.2.2.2.2
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [abs_lt]; constructor <;> linarith [b.1, b.2]

/-- P = 400: F je negativna (navzdol po klancu), F ≈ −108,95; normalna sila, meja in mirovanje.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-400
besedilo: »Negativni predznak pomeni, da lepenje kaže navzdol po klancu. $N \approx 543{,}8\,\mathrm{N} + 169{,}0\,\mathrm{N} = 712{,}8\,\mathrm{N}$, meja $\mu_\mathrm{l} N \approx 213{,}8\,\mathrm{N}$. Ker je $108{,}9\,\mathrm{N} < 213{,}8\,\mathrm{N}$, zaboj miruje.« -/
theorem zaboj_400 (F N : ℝ) (h : Rav (st 25) (400, -600) F N) : F = 600 * sin (st 25) - 400 * cos (st 25) ∧ |F - -108.95| < 0.005 ∧ F < 0 ∧
    |600 * cos (st 25) - 543.8| < 0.05 ∧ |400 * sin (st 25) - 169.0| < 0.05 ∧ |N - 712.8| < 0.05 ∧ |0.3 * N - 213.8| < 0.05 ∧ (108.9 : ℝ) < 213.8 ∧
    Miruje 0.3 (st 25) (400, -600) := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  obtain ⟨h1, h2⟩ := (zab _ _ _ _ _).1 h
  have e1 : F = 600 * sin (st 25) - 400 * cos (st 25) := by linarith
  refine ⟨e1, ?_, by linarith, ?_, ?_, ?_, ?_, by norm_num, (postopek _ _ _ _ _ h).2 ⟨by linarith, ?_⟩⟩ <;> first | rw [abs_lt] | rw [abs_le]
  all_goals constructor <;> linarith
example := zaboj_400 (600 * sin (st 25) - 400 * cos (st 25)) (600 * cos (st 25) + 400 * sin (st 25)) ((zab _ _ _ _ _).2 ⟨by ring, rfl⟩)

/-- Lepenje ni potrebno (F = 0) natanko pri P = G tan α.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-nic
besedilo: »Lepenje ni potrebno, ko je $F = 0$: $P = G\tan\alpha = 600\,\mathrm{N} \cdot 0{,}4663 \approx 279{,}8\,\mathrm{N}$.« -/
theorem zaboj_nic (P : ℝ) : (Rav (st 25) (P, -600) 0 (600 * cos (st 25) + P * sin (st 25)) ↔ P = 600 * tan (st 25)) ∧ |tan (st 25) - 0.4663| < 0.00005 ∧
    |(600 : ℝ) * 0.4663 - 279.8| < 0.05 ∧ |600 * tan (st 25) - 279.8| < 0.05 := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  have c0 : 0 < cos (st 25) := by linarith
  have t : 0.466305 < tan (st 25) ∧ tan (st 25) < 0.46631 := tan_oc 25 _ _ _ _ _ _ s25 c25 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [t.1, t.2], by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [t.1, t.2]⟩
  rw [zab, tan_eq_sin_div_cos, mul_div_assoc', eq_div_iff c0.ne']
  constructor
  · rintro ⟨h, -⟩; linarith
  · intro h; exact ⟨by linarith, rfl⟩

/-- Odgovor: natančni meji območja mirovanja sta ≈ 87,5 in ≈ 534,6; pod P = G tan α kaže lepenje navzgor, nad njim navzdol.
trditev: UNI-ULFS-STATKIN/trenje#zaboj-odgovor
besedilo: »Odgovor: zaboj miruje za $87{,}5\,\mathrm{N} \le P \le 534{,}6\,\mathrm{N}$. Pri $400\,\mathrm{N}$ je sila lepenja približno $109\,\mathrm{N}$ navzdol po klancu, pri $279{,}8\,\mathrm{N}$ je nič. Smer lepenja se torej znotraj območja mirovanja obrne.« -/
theorem zaboj_odgovor : (∃ lo hi : ℝ, |lo - 87.5| < 0.05 ∧ |hi - 534.6| < 0.05 ∧ ∀ P, Miruje 0.3 (st 25) (P, -600) ↔ lo ≤ P ∧ P ≤ hi) ∧
    (∀ F N, Rav (st 25) (400, -600) F N → F < 0 ∧ |(|F|) - 109| < 0.5) ∧
    ∀ P F N, Rav (st 25) (P, -600) F N → (F = 0 ↔ P = 600 * tan (st 25)) ∧ (0 < F ↔ P < 600 * tan (st 25)) := by
  obtain ⟨a, b⟩ := s25; obtain ⟨c, d⟩ := c25
  have c0 : 0 < cos (st 25) := by linarith
  refine ⟨⟨_, _, zaboj_min_vrednost.2.2.2.2.2, (zaboj_max 0).2.2.2.2.2, fun P => zab_mir _ _ _ P (by norm_num) (by linarith) c0 (by linarith)⟩,
    fun F N h => ?_, fun P F N h => ?_⟩
  · obtain ⟨-, h2, h3, -⟩ := zaboj_400 F N h
    rw [abs_lt] at h2; rw [abs_of_neg h3, abs_lt]; exact ⟨h3, by linarith [h2.2], by linarith [h2.1]⟩
  · have h1 := ((zab _ _ _ _ _).1 h).1
    rw [tan_eq_sin_div_cos, mul_div_assoc', eq_div_iff c0.ne', lt_div_iff₀ c0]
    constructor <;> constructor <;> intro h <;> linarith
example := zaboj_odgovor.2.1 _ _ ((zab (st 25) 600 400 (600 * sin (st 25) - 400 * cos (st 25)) _).2 ⟨by ring, rfl⟩)
example := zaboj_odgovor.2.2 _ _ _ ((zab (st 25) 600 400 (600 * sin (st 25) - 400 * cos (st 25)) _).2 ⟨by ring, rfl⟩)

/-! ## Naloga 2: lestev -/

/-- Lestev dolžine L pod kotom θ, A = (0, 0): v A sta N_A navzgor in F proti steni, v B sila stene N_B stran od nje, teža lestve Gl na sredini, človek Gc na razdalji s
vzdolž lestve. Vsota sil je nič in vsota momentov glede na A je nič. -/
def Lestev (L θ Gl Gc s F NA NB : ℝ) : Prop := ((0, NA) : T) + (F, 0) + (-NB, 0) + (0, -Gl) + (0, -Gc) = 0 ∧
  mom (L • tn θ) (-NB, 0) + mom ((L / 2) • tn θ) (0, -Gl) + mom (s • tn θ) (0, -Gc) = 0
/-- pomozno -/
theorem lest (L θ Gl Gc s F NA NB : ℝ) : Lestev L θ Gl Gc s F NA NB ↔ NA = Gl + Gc ∧ F = NB ∧ NB * (L * sin θ) = Gl * (L / 2 * cos θ) + Gc * (s * cos θ) := by
  rw [Lestev, Prod.ext_iff]
  simp only [mom, tn, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero]
  constructor
  · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h1, h2, h3⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith⟩
/-- Lestev iz naloge s človekom na razdalji s. -/
def Les (s F NA NB : ℝ) : Prop := Lestev 4 (st 60) 120 700 s F NA NB
/-- pomozno -/
theorem les (s F NA NB : ℝ) : Les s F NA NB ↔ NA = 820 ∧ F = NB ∧ NB * (2 * √3) = 120 + 350 * s := by
  rw [Les, lest, s60, c60]
  constructor <;> rintro ⟨h1, h2, h3⟩ <;> exact ⟨by linarith, h2, by linarith⟩
/-- pomozno -/
theorem les_ok (s : ℝ) : Les s ((120 + 350 * s) / (2 * √3)) 820 ((120 + 350 * s) / (2 * √3)) := (les _ _ _ _).2 ⟨rfl, rfl, by field_simp⟩

/-- Navpična in vodoravna enačba.
trditev: UNI-ULFS-STATKIN/trenje#lestev-sili
besedilo: »Navpično: $N_A = G_\mathrm{l} + G_\mathrm{č} = 120\,\mathrm{N} + 700\,\mathrm{N} = 820\,\mathrm{N}$. Vodoravno: $F = N_B$.« -/
theorem lestev_sili (s F NA NB : ℝ) (h : Les s F NA NB) : NA = 120 + 700 ∧ (120 : ℝ) + 700 = 820 ∧ F = NB := by
  obtain ⟨h1, h2, -⟩ := (les _ _ _ _).1 h; exact ⟨by rw [h1]; norm_num, by norm_num, h2⟩
example := lestev_sili 0 _ _ _ (les_ok 0)

/-- Momentna enačba; pri večjem s sta N_B in potrebno lepenje F večja (0 < θ < 90°).
trditev: UNI-ULFS-STATKIN/trenje#lestev-moment
besedilo: »Momenti glede na $A$ ($\theta = 60^\circ$): $N_B L\sin\theta = G_\mathrm{l}\,\dfrac{L}{2}\cos\theta + G_\mathrm{č}\,s\cos\theta$. Čim više je človek, tem večja sta $N_B$ in potrebno lepenje.« -/
theorem lestev_moment (L θ Gl Gc s s' F F' NA NA' NB NB' : ℝ) (hL : 0 < L) (hG : 0 < Gc) (h0 : 0 < θ) (h1 : θ < π / 2) (h : Lestev L θ Gl Gc s F NA NB)
    (h' : Lestev L θ Gl Gc s' F' NA' NB') (hs : s < s') : NB * L * sin θ = Gl * (L / 2) * cos θ + Gc * s * cos θ ∧ NB < NB' ∧ F < F' := by
  obtain ⟨-, a2, a3⟩ := (lest _ _ _ _ _ _ _ _).1 h
  obtain ⟨-, b2, b3⟩ := (lest _ _ _ _ _ _ _ _).1 h'
  have c : 0 < cos θ := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have q : 0 < sin θ := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have k : 0 < Gc * cos θ * (s' - s) := mul_pos (by positivity) (by linarith)
  have k2 : 0 < L * sin θ := by positivity
  have e : NB < NB' := lt_of_mul_lt_mul_right (by linarith) k2.le
  exact ⟨by linarith, e, by rw [a2, b2]; exact e⟩
example := lestev_moment 4 (st 60) 120 700 0 1 _ _ _ _ _ _ (by norm_num) (by norm_num) (by unfold st; positivity) (by have := pi_pos; unfold st; linarith) (les_ok 0) (les_ok 1) (by norm_num)

/-- Meja zdrsa.
trditev: UNI-ULFS-STATKIN/trenje#lestev-meja
besedilo: »Meja zdrsa: $F = \mu_\mathrm{l} N_A = 0{,}4 \cdot 820\,\mathrm{N} = 328\,\mathrm{N}$, torej $N_B = 328\,\mathrm{N}$.« -/
theorem lestev_meja (s F NA NB : ℝ) (h : Les s F NA NB) (h1 : F = 0.4 * NA) : F = 0.4 * 820 ∧ (0.4 : ℝ) * 820 = 328 ∧ NB = 328 := by
  obtain ⟨a, b, -⟩ := (les _ _ _ _).1 h
  exact ⟨by rw [h1, a], by norm_num, by rw [← b, h1, a]; norm_num⟩
/-- pomozno -/
theorem les_mejna : Les ((328 * (2 * √3) - 120) / 350) 328 820 328 := (les _ _ _ _).2 ⟨rfl, rfl, by ring⟩
example := lestev_meja _ _ _ _ les_mejna (by norm_num)

/-- Ročici in momentna enačba pri N_B = 328 (3,464 je zaokrožena vrednost 2√3).
trditev: UNI-ULFS-STATKIN/trenje#lestev-rocice
besedilo: »Ročice: $L\sin\theta = 4{,}0\,\mathrm{m} \cdot 0{,}866 \approx 3{,}464\,\mathrm{m}$, $\dfrac{L}{2}\cos\theta = 2{,}0\,\mathrm{m} \cdot 0{,}5 = 1{,}0\,\mathrm{m}$. Momentna enačba: $328\,\mathrm{N} \cdot 3{,}464\,\mathrm{m} = 120\,\mathrm{N\,m} + 350\,\mathrm{N} \cdot s$.« -/
theorem lestev_rocice (s : ℝ) : 4 * sin (st 60) = 2 * √3 ∧ |4 * sin (st 60) - 3.464| < 0.0005 ∧ |(4 * 0.866 : ℝ) - 3.464| < 0.0005 ∧ 4 / 2 * cos (st 60) = 1 ∧
    (Les s 328 820 328 ↔ 328 * (2 * √3) = 120 + 350 * s) := by
  obtain ⟨h1, h2⟩ := k3
  refine ⟨by rw [s60]; ring, by rw [s60, abs_lt]; constructor <;> linarith, by norm_num [abs_lt], by rw [c60]; norm_num, ?_⟩
  rw [les]; simp

/-- Razdalja na meji zdrsa.
trditev: UNI-ULFS-STATKIN/trenje#lestev-s
besedilo: »$s = \dfrac{1136{,}2\,\mathrm{N\,m} - 120\,\mathrm{N\,m}}{350\,\mathrm{N}} \approx 2{,}90\,\mathrm{m}$.« -/
theorem lestev_s (s NB : ℝ) (h : Les s 328 820 NB) : |328 * (2 * √3) - 1136.2| < 0.05 ∧ s = (328 * (2 * √3) - 120) / 350 ∧ |s - 2.90| < 0.005 ∧
    |(1136.2 - 120 : ℝ) / 350 - 2.90| < 0.005 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨-, rfl, c⟩ := (les _ _ _ _).1 h
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by linarith, by rw [abs_lt]; constructor <;> linarith, by norm_num [abs_lt]⟩
example := lestev_s _ _ les_mejna

/-- Človek na vrhu, s = 4: lepenje zadošča natanko pri μ ≥ N_B/820.
trditev: UNI-ULFS-STATKIN/trenje#lestev-vrh
besedilo: »Človek na vrhu ($s = L$): $N_B = \dfrac{120\,\mathrm{N\,m} + 700\,\mathrm{N} \cdot 2{,}0\,\mathrm{m}}{3{,}464\,\mathrm{m}} \approx 438{,}8\,\mathrm{N}$. Potrebni koeficient: $\mu_\mathrm{l} \ge \dfrac{438{,}8\,\mathrm{N}}{820\,\mathrm{N}} \approx 0{,}535$.« -/
theorem lestev_vrh (F NA NB μ : ℝ) (h : Les 4 F NA NB) : NB = (120 + 700 * 2) / (2 * √3) ∧ |NB - 438.8| < 0.05 ∧ |(120 + 700 * 2 : ℝ) / 3.464 - 438.8| < 0.05 ∧
    (F ≤ μ * NA ↔ NB / 820 ≤ μ) ∧ |NB / 820 - 0.535| < 0.0005 ∧ |(438.8 : ℝ) / 820 - 0.535| < 0.0005 := by
  obtain ⟨h1, h2⟩ := k3
  obtain ⟨a, b, c⟩ := (les _ _ _ _).1 h
  have e : NB = (120 + 700 * 2) / (2 * √3) := by rw [eq_div_iff (by positivity)]; linarith
  have l1 : 438.78 < NB := by rw [e, lt_div_iff₀ (by positivity)]; linarith
  have l2 : NB < 438.79 := by rw [e, div_lt_iff₀ (by positivity)]; linarith
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, by norm_num [abs_lt], by rw [a, b, div_le_iff₀ (by norm_num)], ?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith
example := lestev_vrh _ _ _ 0.6 (les_ok 4)

/-- Odgovor: pri μ = 0,4 lestev vzdrži natanko do s₀ ≈ 2,90 (manj kot tri četrtine od 4); pri μ = 0,54 tudi do vrha; prazna lestev (brez človeka) potrebuje le 34,6.
trditev: UNI-ULFS-STATKIN/trenje#lestev-odgovor
besedilo: »Odgovor: lestev zdrsne, ko je človek približno $2{,}90\,\mathrm{m}$ od spodnjega konca (na slabih treh četrtinah lestve). Za vzpon do vrha bi moral biti koeficient lepenja vsaj $0{,}54$. Prazna lestev potrebuje le $F \approx 34{,}6\,\mathrm{N}$, zato miruje; nevarnost naraste šele z višino človeka.« -/
theorem lestev_odgovor : (∃ s₀ : ℝ, |s₀ - 2.90| < 0.005 ∧ s₀ < 3 / 4 * 4 ∧ ∀ s F NA NB, Les s F NA NB → (F ≤ 0.4 * NA ↔ s ≤ s₀)) ∧
    (∀ s F NA NB, s ≤ 4 → Les s F NA NB → F ≤ 0.54 * NA) ∧ ∀ s F NA NB, Lestev 4 (st 60) 120 0 s F NA NB → |F - 34.6| < 0.05 ∧ F ≤ 0.4 * NA := by
  obtain ⟨h1, h2⟩ := k3
  have p : (0 : ℝ) < 2 * √3 := by positivity
  refine ⟨⟨(328 * (2 * √3) - 120) / 350, by rw [abs_lt]; constructor <;> linarith, by linarith, fun s F NA NB h => ?_⟩, fun s F NA NB hs h => ?_, fun s F NA NB h => ?_⟩
  · obtain ⟨rfl, rfl, c⟩ := (les _ _ _ _).1 h
    rw [show (0.4 * 820 : ℝ) = 328 by norm_num, ← mul_le_mul_iff_left₀ p, c]
    constructor <;> intro h <;> linarith
  · obtain ⟨rfl, rfl, c⟩ := (les _ _ _ _).1 h
    refine le_of_mul_le_mul_right ?_ p; rw [c]; linarith
  · obtain ⟨rfl, rfl, c⟩ := (lest _ _ _ _ _ _ _ _).1 h
    rw [s60, c60] at c
    have e : F = 60 / √3 := by rw [eq_div_iff (by positivity)]; linarith
    have l1 : 34.6 < F := by rw [e, lt_div_iff₀ (by positivity)]; linarith
    have l2 : F < 34.65 := by rw [e, div_lt_iff₀ (by positivity)]; linarith
    exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith⟩
example := lestev_odgovor.2.1 4 _ _ _ le_rfl (les_ok 4)
example := lestev_odgovor.2.2 0 (60 / √3) 120 (60 / √3) ((lest _ _ _ _ _ _ _ _).2 ⟨by norm_num, rfl, by rw [s60, c60]; field_simp; norm_num⟩)

/-! ## Naloga 3 in Bolj natančno -/

/-- Lepenje: sila lepenja je tista (edina), ki jo zahteva ravnotežje, in ni večja od μ N.
trditev: UNI-ULFS-STATKIN/trenje#n3-lepenje
besedilo: »je sila lepenja tolikšna, kot zahteva ravnotežje, in omejena z $|F| \le \mu_\mathrm{l} N$.« -/
theorem n3_lepenje (μ α : ℝ) (Z : T) (h : Miruje μ α Z) : ∃! F, ∃ N, Rav α Z F N ∧ |F| ≤ μ * N := by
  obtain ⟨F, N, h, -, h1⟩ := h
  refine ⟨F, ⟨N, h, h1⟩, ?_⟩
  rintro F' ⟨N', h', -⟩
  rw [((rav_iff _ _ _ _).1 h').1, ((rav_iff _ _ _ _).1 h).1]
example := n3_lepenje 0.4 0 (60, -200) p1_pogoj.2

/-- Drsno trenje −s μ N kaže nasproti relativni hitrosti s (μ, N > 0).
trditev: UNI-ULFS-STATKIN/trenje#n3-drsno
besedilo: »je $F = \mu_\mathrm{t} N$ in kaže nasproti relativni hitrosti« -/
theorem n3_drsno (μ N s : ℝ) (hμ : 0 < μ) (hN : 0 < N) (hs : s = 1 ∨ s = -1) : |(-(s * (μ * N)))| = μ * N ∧ -(s * (μ * N)) * s < 0 := by
  have := mul_pos hμ hN
  rcases hs with rfl | rfl
  · exact ⟨by rw [one_mul, abs_neg, abs_of_pos this], by linarith⟩
  · exact ⟨by rw [neg_one_mul, neg_neg, abs_of_pos this], by linarith⟩
example := n3_drsno 0.3 200 1 (by norm_num) (by norm_num) (Or.inl rfl)

/-- Klanec: teža (0, −G), N vzdolž normale, F navzgor po klancu.
trditev: UNI-ULFS-STATKIN/trenje#n3-klanec
besedilo: »Ravnotežje vzdolž klanca da $F = G\sin\alpha$, pravokotno nanj $N = G\cos\alpha$.« -/
theorem n3_klanec (α G F N : ℝ) (h : N • nm α + F • tn α + (0, -G) = 0) : F = G * sin α ∧ N = G * cos α := (klan α G F N).1 h
example := n3_klanec 0 200 0 200 (by ext <;> simp [nm, tn])

/-- Delimo z G cos α > 0; pogoj s kotom.
trditev: UNI-ULFS-STATKIN/trenje#n3-pogoj
besedilo: »Pogoj $F \le \mu_\mathrm{l} N$ postane $G\sin\alpha \le \mu_\mathrm{l} G\cos\alpha$. Delimo z $G\cos\alpha > 0$: $\tan\alpha \le \mu_\mathrm{l}$ oziroma $\alpha \le \varphi_\mathrm{l} = \arctan\mu_\mathrm{l}$.« -/
theorem n3_pogoj (μ α G : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) : 0 < G * cos α ∧ (G * sin α ≤ μ * G * cos α ↔ tan α ≤ μ) ∧ (tan α ≤ μ ↔ α ≤ arctan μ) := by
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  refine ⟨by positivity, ?_, ?_⟩
  · rw [tan_eq_sin_div_cos, div_le_iff₀ c, show μ * G * cos α = G * (μ * cos α) by ring]; exact mul_le_mul_iff_right₀ hG
  · nth_rw 2 [← arctan_tan (by linarith : -(π / 2) < α) h1]; exact arctan_strictMono.le_iff_le.symm
example := n3_pogoj 0.4 0 200 (by norm_num) le_rfl (by positivity)

/-- Drseče telo (navzdol, s = −1): rezultanta vzdolž klanca navzdol −m a.
trditev: UNI-ULFS-STATKIN/trenje#n3-drsece
besedilo: »Drseče telo: zdaj velja $F = \mu_\mathrm{t} N = \mu_\mathrm{t} G\cos\alpha$. Rezultanta vzdolž klanca navzdol je $G\sin\alpha - \mu_\mathrm{t} G\cos\alpha = G\cos\alpha\,(\tan\alpha - \mu_\mathrm{t}) > 0$, ker je $\tan\alpha > \mu_\mathrm{t}$.« -/
theorem n3_drsece (μ α G m a N : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) (h2 : μ < tan α) (h : Drsi μ α (0, -G) m (-1) a N) :
    μ * N = μ * G * cos α ∧ -(m * a) = G * sin α - μ * G * cos α ∧ G * sin α - μ * G * cos α = G * cos α * (tan α - μ) ∧ 0 < G * cos α * (tan α - μ) := by
  have c : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  obtain ⟨rfl, k⟩ := dol_kl h
  refine ⟨by ring, by rw [k]; ring, ?_, mul_pos (by positivity) (by linarith)⟩
  rw [mul_sub, mul_assoc G, mul_comm (cos α) (tan α), tan_mul_cos c.ne']; ring
example := n3_drsece 0 (π / 4) (2 * √2) 2 (-1) 2 (by positivity) (by positivity) (by linarith [pi_pos]) (by rw [tan_pi_div_four]; norm_num) drsi_ok

/-- Odgovor: mirovanje je neodvisno od teže; drseče telo z μ_t < tan α < μ_l pospešuje navzdol (a < 0), mirujoče bi obstalo.
trditev: UNI-ULFS-STATKIN/trenje#n3-odgovor
besedilo: »Odgovor: telo miruje, če je $\tan\alpha \le \mu_\mathrm{l}$, ne glede na težo. Telo, ki že drsi, se pri $\mu_\mathrm{t} < \tan\alpha < \mu_\mathrm{l}$ ne ustavi, ampak pospešuje navzdol, čeprav bi isto telo na istem klancu mirovalo, če bi ga tja položili brez hitrosti.« -/
theorem n3_odgovor (μt μl α m a N G : ℝ) (hm : 0 < m) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) : (∀ G', 0 < G' → (Miruje μl α (0, -G') ↔ tan α ≤ μl)) ∧
    (μt < tan α → tan α < μl → Drsi μt α (0, -G) m (-1) a N → a < 0 ∧ Miruje μl α (0, -G)) :=
  ⟨fun _ h => mirk _ _ _ h h0 h1, fun h2 h3 h => napaka_drsenje μt μl α G m a N hG hm h0 h1 h2 h3 h⟩
example := (n3_odgovor 0 2 (π / 4) 2 (-1) 2 (2 * √2) (by norm_num) (by positivity) (by positivity) (by linarith [pi_pos])).2 (by rw [tan_pi_div_four]; norm_num)
  (by rw [tan_pi_div_four]; norm_num) drsi_ok
example := (n3_odgovor 0 2 (π / 4) 2 (-1) 2 (2 * √2) (by norm_num) (by positivity) (by positivity) (by linarith [pi_pos])).1 5 (by norm_num)

/-- Stožec trenja: reakcija R = N + F i (realna os je normala, N > 0); njen kot z normalo je |arg R|.
trditev: UNI-ULFS-STATKIN/trenje#stozec
besedilo: »Pri lepenju je kot med $\vec R$ in normalo največ $\varphi_\mathrm{l} = \arctan\mu_\mathrm{l}$.« -/
theorem stozec (μ F N : ℝ) (hN : 0 < N) : |F| ≤ μ * N ↔ |Complex.arg ⟨N, F⟩| ≤ arctan μ := by
  have h := abs_lt.1 (Complex.abs_arg_lt_pi_div_two_iff.2 (Or.inl hN : 0 < (⟨N, F⟩ : ℂ).re ∨ _))
  have e : Complex.arg ⟨N, F⟩ = arctan (F / N) := by rw [← arctan_tan h.1 h.2, Complex.tan_arg]
  rw [e, abs_le, abs_le, ← Real.arctan_neg, arctan_strictMono.le_iff_le, arctan_strictMono.le_iff_le, le_div_iff₀ hN, div_le_iff₀ hN]
  simp only [neg_mul]
example := stozec 0.4 60 200 (by norm_num)

/-- Kovček s težo G in polovično širino b, potisk P na višini h; N prijemlje v točki x podporne ploskve. Miruje, dokler sta izpolnjena oba pogoja, torej do
manjše od sil μ G (zdrs) in G b/h (prevrnitev, x = b).
trditev: UNI-ULFS-STATKIN/trenje#prevrnitev
besedilo: »Preveri oba pogoja: zdrs pri $F = \mu_\mathrm{l} N$ in prevrnitev, ko se prijemališče $N$ premakne na rob podporne ploskve. Zgodi se tisto, kar zahteva manjšo silo.« -/
theorem prevrnitev (μ G b h P : ℝ) (hG : 0 < G) (hh : 0 < h) (hP : 0 ≤ P) :
    (∃ F N x : ℝ, Rav 0 (P, -G) (-F) N ∧ |F| ≤ μ * N ∧ |x| ≤ b ∧ mom (x, 0) (0, N) + mom (0, h) (P, 0) + mom (0, h) (0, -G) = 0) ↔ P ≤ min (μ * G) (G * b / h) := by
  rw [le_min_iff, le_div_iff₀ hh]
  constructor
  · rintro ⟨F, N, x, h1, h2, h3, h4⟩
    obtain ⟨rfl, rfl⟩ := (rav0 _ _ _ _).1 h1
    simp only [mom] at h4
    rw [abs_of_nonneg hP] at h2
    exact ⟨h2, by nlinarith [(abs_le.1 h3).2]⟩
  · rintro ⟨h1, h2⟩
    refine ⟨P, G, P * h / G, (rav0 _ _ _ _).2 ⟨rfl, rfl⟩, by rwa [abs_of_nonneg hP], ?_, by simp only [mom]; field_simp; ring⟩
    rw [abs_of_nonneg (by positivity), div_le_iff₀ hG]; linarith
example := prevrnitev 0.4 200 0.2 1 50 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Avtobus na klancu.
trditev: UNI-ULFS-STATKIN/trenje#kviz-avtobus
besedilo: »Avtobus miruje, zato gre za lepenje. Sila lepenja je $G\sin\alpha$, pogoj mirovanja pa $G\sin\alpha \le \mu_\mathrm{l} N$.« -/
theorem kviz_avtobus (μ α G F N : ℝ) (hG : 0 < G) (h0 : 0 ≤ α) (h1 : α < π / 2) (h : Rav α (0, -G) F N) : F = G * sin α ∧ (Miruje μ α (0, -G) ↔ G * sin α ≤ μ * N) := by
  obtain ⟨a, -, c⟩ := avto_formula μ α G F N hG h0 h1 h; exact ⟨a, by rw [c, a]⟩
example := kviz_avtobus 0.4 0 200 0 200 (by norm_num) le_rfl (by positivity) ((klan _ _ _ _).2 (by simp))

/-- Normalna sila na klancu ni enaka teži.
trditev: UNI-ULFS-STATKIN/trenje#kviz-normalna
besedilo: »Normalna sila je pravokotna na cesto, na klancu pa je $N = G\cos\alpha$, ne $G$.« -/
theorem kviz_normalna (α G F N : ℝ) (hG : 0 < G) (h0 : 0 < α) (h1 : α < π / 2) (h : Rav α (0, -G) F N) : inner ℝ (!₂[cos α, sin α]) (!₂[-sin α, cos α]) = (0 : ℝ) ∧
    N = G * cos α ∧ N ≠ G := by
  obtain ⟨-, rfl⟩ := (klan _ _ _ _).1 h
  have : cos α < 1 := by
    have := cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h1.le h0; rwa [cos_zero] at this
  exact ⟨by simp [PiLp.inner_apply]; ring, rfl, fun e => by nlinarith⟩
example := kviz_normalna (π / 4) (2 * √2) _ _ (by positivity) (by positivity) (by linarith [pi_pos]) ((klan _ _ _ _).2 ⟨rfl, rfl⟩)

/-- Trije kovčki: A brez potiska, B s 30 miruje, C s 100 drsi.
trditev: UNI-ULFS-STATKIN/trenje#kviz-kovcki
besedilo: »A: ni sile, ki bi jo bilo treba uravnotežiti. B: miruje, $F = 30\,\mathrm{N} < 80\,\mathrm{N}$. C: $100\,\mathrm{N} > 80\,\mathrm{N}$, drsi, $F = 0{,}3 \cdot 200\,\mathrm{N} = 60\,\mathrm{N}$.« -/
theorem kviz_kovcki (m a N : ℝ) (h : Drsi 0.3 0 (100, -200) m 1 a N) : (∀ F N, Rav 0 (0, -200) (-F) N → F = 0) ∧ (∀ F N, Rav 0 (30, -200) (-F) N → F = 30) ∧
    Miruje 0.4 0 (30, -200) ∧ (30 : ℝ) < 80 ∧ (100 : ℝ) > 80 ∧ ¬ Miruje 0.4 0 (100, -200) ∧ 0.3 * N = 0.3 * 200 ∧ (0.3 : ℝ) * 200 = 60 := by
  refine ⟨fun F N h => ((rav0 _ _ _ _).1 h).2, fun F N h => ((rav0 _ _ _ _).1 h).2, ?_, by norm_num, by norm_num, ?_, by rw [(kovcek_drsi _ _ _ _ h).1]; norm_num, by norm_num⟩
  · rw [mir0 _ _ _ (by norm_num) (by norm_num)]; norm_num
  · rw [mir0 _ _ _ (by norm_num) (by norm_num)]; norm_num
example := kviz_kovcki 20 2 200 ((drsi_iff _ _ _ _ _ _ _).2 (by norm_num))

/-- Napačen odgovor: pri drsenju s potiskom 100 je trenje 60 in ne 100.
trditev: UNI-ULFS-STATKIN/trenje#kviz-c
besedilo: »Pri drsenju sila trenja ni enaka potisku, ampak $\mu_\mathrm{t} N = 60\,\mathrm{N}$.« -/
theorem kviz_c (m a N : ℝ) (h : Drsi 0.3 0 (100, -200) m 1 a N) : 0.3 * N = 60 ∧ (60 : ℝ) ≠ 100 := ⟨(kovcek_drsi _ _ _ _ h).1, by norm_num⟩
example := kviz_c 20 2 200 ((drsi_iff _ _ _ _ _ _ _).2 (by norm_num))

/-- Razmerje potrebne sile in meje je za vsako težo enako.
trditev: UNI-ULFS-STATKIN/trenje#kviz-rezerva
besedilo: »Razmerje med njima ostane enako, pogoj $\tan\alpha \le \mu_\mathrm{l}$ se ne spremeni.« -/
theorem kviz_rezerva (μ α G G' : ℝ) (hG : 0 < G) (hG' : 0 < G') (h0 : 0 ≤ α) (h1 : α < π / 2) : G' * sin α / (μ * (G' * cos α)) = G * sin α / (μ * (G * cos α)) ∧
    (Miruje μ α (0, -G) ↔ tan α ≤ μ) ∧ (Miruje μ α (0, -G') ↔ tan α ≤ μ) := by
  refine ⟨?_, mirk _ _ _ hG h0 h1, mirk _ _ _ hG' h0 h1⟩
  rw [mul_left_comm μ G', mul_left_comm μ G, mul_div_mul_left _ _ hG.ne', mul_div_mul_left _ _ hG'.ne']
example := kviz_rezerva 0.4 0.1 1000 1300 (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- Dodatna teža (prtljaga) ne vpliva na mirovanje.
trditev: UNI-ULFS-STATKIN/trenje#kviz-prtljaga
besedilo: »Pogoj mirovanja $\tan\alpha \le \mu_\mathrm{l}$ ne vsebuje teže, zato dodatna prtljaga ne vpliva na to, ali avto obstane.« -/
theorem kviz_prtljaga (μ α G p : ℝ) (hG : 0 < G) (hp : 0 < p) (h0 : 0 ≤ α) (h1 : α < π / 2) : (Miruje μ α (0, -(G + p)) ↔ tan α ≤ μ) ∧ (Miruje μ α (0, -(G + p)) ↔ Miruje μ α (0, -G)) := by
  have a := mirk μ α (G + p) (by linarith) h0 h1; exact ⟨a, a.trans (mirk μ α G hG h0 h1).symm⟩
example := kviz_prtljaga 0.8 0.1 12000 3000 (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- Nahrbtnik.
trditev: UNI-ULFS-STATKIN/trenje#kviz-nahrbtnik
besedilo: »Iz ravnotežja $F = P = 50\,\mathrm{N}$. Ker je $50\,\mathrm{N} \le 0{,}5 \cdot 150\,\mathrm{N} = 75\,\mathrm{N}$, nahrbtnik res miruje.« -/
theorem kviz_nahrbtnik (F N : ℝ) (h : Rav 0 (50, -150) (-F) N) : F = 50 ∧ (50 : ℝ) ≤ 0.5 * 150 ∧ (0.5 : ℝ) * 150 = 75 ∧ Miruje 0.5 0 (50, -150) :=
  ⟨((rav0 _ _ _ _).1 h).2, by norm_num, by norm_num, by rw [mir0 _ _ _ (by norm_num) (by norm_num)]; norm_num⟩
example := kviz_nahrbtnik 50 150 ((rav0 _ _ _ _).2 (by norm_num))

/-- Napačen odgovor 75: to je meja, dejanska sila je 50.
trditev: UNI-ULFS-STATKIN/trenje#kviz-75
besedilo: »To je meja $\mu_\mathrm{l} N$. Dejanska sila je le toliko, kolikor potiskaš.« -/
theorem kviz_75 (F N : ℝ) (h : Rav 0 (50, -150) (-F) N) : 0.5 * N = 75 ∧ F = 50 ∧ F ≠ 0.5 * N := by
  obtain ⟨rfl, rfl⟩ := (rav0 _ _ _ _).1 h; norm_num
example := kviz_75 50 150 ((rav0 _ _ _ _).2 (by norm_num))

/-- Napačen odgovor 25 je μ P.
trditev: UNI-ULFS-STATKIN/trenje#kviz-25
besedilo: »To je $\mu_\mathrm{l} \cdot P$. Koeficient se množi z normalno silo, in še to le za mejo.« -/
theorem kviz_25 (F N : ℝ) (h : Rav 0 (50, -150) (-F) N) : (0.5 : ℝ) * 50 = 25 ∧ F ≠ 25 ∧ 0.5 * N ≠ 25 := by
  obtain ⟨rfl, rfl⟩ := (rav0 _ _ _ _).1 h; norm_num
example := kviz_25 50 150 ((rav0 _ _ _ _).2 (by norm_num))

/-- pomozno – meje za sin 20° in cos 20°, navedene že v razlagah 307 in 310 -/
theorem k20 : (0.342020 ≤ sin (st 20) ∧ sin (st 20) ≤ 0.342021) ∧ 0.939692 ≤ cos (st 20) ∧ cos (st 20) ≤ 0.939693 :=
  ⟨sin_meja 20 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num), cos_meja 20 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
/-- pomozno – ocena tan 20°, ki jo razlaga 313 navaja le na dve mesti -/
theorem t20 : 0.3639 < tan (st 20) ∧ tan (st 20) < 0.3640 := tan_oc 20 _ _ _ _ _ _ k20.1 k20.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Najmanjši koeficient lepenja za mirovanje na klančini 20°.
trditev: UNI-ULFS-STATKIN/trenje#kviz-20
besedilo: »$\mu_\mathrm{l} \ge \tan 20^\circ \approx 0{,}36$.« -/
theorem kviz_20 (μ G : ℝ) (hG : 0 < G) : (Miruje μ (st 20) (0, -G) ↔ tan (st 20) ≤ μ) ∧ |tan (st 20) - 0.36| < 0.005 := by
  refine ⟨mirk _ _ _ hG (by unfold st; positivity) (by have := pi_pos; unfold st; linarith), ?_⟩
  rw [abs_lt]; constructor <;> linarith [t20.1, t20.2]
example := kviz_20 0.4 200 (by norm_num)

/-- Napačen odgovor 0,34 je sin 20°, manj od potrebnega tan 20°.
trditev: UNI-ULFS-STATKIN/trenje#kviz-sin
besedilo: »To je $\sin 20^\circ$. Pogoj je razmerje $\dfrac{\sin\alpha}{\cos\alpha} = \tan\alpha$.« -/
theorem kviz_sin : |sin (st 20) - 0.34| < 0.005 ∧ sin (st 20) / cos (st 20) = tan (st 20) ∧ sin (st 20) < tan (st 20) := by
  obtain ⟨⟨a, b⟩, -⟩ := k20
  exact ⟨by rw [abs_lt]; constructor <;> linarith, (tan_eq_sin_div_cos _).symm, by linarith [t20.1]⟩

/-- Napačen odgovor 0,94 je cos 20° = N/G.
trditev: UNI-ULFS-STATKIN/trenje#kviz-cos
besedilo: »To je $\cos 20^\circ$, normalna komponenta na enoto teže, ne pogoj za lepenje.« -/
theorem kviz_cos (G F N : ℝ) (hG : 0 < G) (h : Rav (st 20) (0, -G) F N) : |cos (st 20) - 0.94| < 0.005 ∧ N / G = cos (st 20) ∧ cos (st 20) ≠ tan (st 20) := by
  obtain ⟨-, rfl⟩ := (klan _ _ _ _).1 h
  obtain ⟨-, a, b⟩ := k20
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by field_simp, fun e => by linarith [t20.2]⟩
example := kviz_cos 200 _ _ (by norm_num) ((klan _ _ _ _).2 ⟨rfl, rfl⟩)

/-- Napačen odgovor 0,20: naklon 20° je 100 tan 20° ≈ 36 %, ne 20 %.
trditev: UNI-ULFS-STATKIN/trenje#kviz-odstotki
besedilo: »$20^\circ$ ni $20\,\%$.« -/
theorem kviz_odstotki : |100 * tan (st 20) - 36| < 0.5 ∧ 100 * tan (st 20) ≠ 20 :=
  ⟨by rw [abs_lt]; constructor <;> linarith [t20.1, t20.2], fun h => by linarith [t20.1]⟩
end Evklid.Lekcije.UNI_ULFS_STATKIN.Trenje
