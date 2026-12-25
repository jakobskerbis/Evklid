/-
vir: content/lessons/UNI-ULFKKT-NUMVAR/numericno-integriranje.md
sha256: a4aef8bfb5c487caf15dc19ee3ef7d653677557d9dd078b87c9385049f380cf8
Model: `Td h y n` in `Sd h y n` sta trapezno in Simpsonovo pravilo za odčitke y₀, …, yₙ, `T f a b n` in `Sn f a b n` približka za funkcijo f na [a; b]. f'' in f⁽⁴⁾ na
[a; b] sta `iteratedDerivWithin` (na robu enostranski odvod), »k-krat zvezno odvedljiva na [a; b]« je `ContDiffOn`. »Približno sorazmerna« in Rungejevi oceni »≈« so
dokazane kot limite, ko gre n → ∞ (za razmerja je pogoj ∫f'' ≠ 0 oziroma ∫f⁽⁴⁾ ≠ 0). Številski približki so meje za pol zadnje zapisane decimalke, razen
kjer trditev pove drugače. Enote so izpuščene.
Ni v Leanu: da e^(−x²) nima elementarne primitivne funkcije, zgodbe in enote, meritve z neenakim korakom in vpliv šuma, sodba »Simpson praviloma natančnejši«, reda
napak pri √x v skici, uporaba v stroki, preglednice kot navodila, risbe in skica.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoIntegriranje

open Real Filter Topology Set Polynomial
open scoped Nat

/-- pomozno -/
theorem pol_glad (r : ℝ[X]) (k : ℕ) : ContDiff ℝ k fun t => r.eval t := by simpa [coe_aeval_eq_eval] using contDiff_aeval (𝕜 := ℝ) r k

/-- pomozno – k-ti odvod polinoma stopnje največ k -/
theorem pol_odv (k : ℕ) (r : ℝ[X]) : iteratedDeriv k (fun t => r.eval t) = fun t => (derivative^[k] r).eval t := by
  induction k generalizing r with
  | zero => simp
  | succ k ih =>
    have : deriv (fun t => r.eval t) = fun t => (derivative r).eval t := funext fun t => r.deriv
    rw [iteratedDeriv_succ', this, ih, Function.iterate_succ_apply]

/-- pomozno -/
theorem pol_vod {k : ℕ} {r : ℝ[X]} (hr : r.natDegree ≤ k) (x : ℝ) : (derivative^[k] r).eval x = k ! * r.coeff k := by
  have h : (derivative^[k] r).natDegree ≤ 0 := (natDegree_iterate_derivative r k).trans (by omega)
  rw [eq_C_of_natDegree_le_zero h, eval_C, coeff_iterate_derivative, zero_add, Nat.descFactorial_self, nsmul_eq_mul]

/-- pomozno -/
theorem odv_razl {a b : ℝ} (hab : a < b) {k : ℕ} {f : ℝ → ℝ} (hf : ContDiffOn ℝ k f (Icc a b)) {r : ℝ[X]} (hr : r.natDegree ≤ k)
    {ξ : ℝ} (hξ : ξ ∈ Icc a b) :
    iteratedDerivWithin k (fun t => f t - r.eval t) (Icc a b) ξ = iteratedDerivWithin k f (Icc a b) ξ - k ! * r.coeff k := by
  have hu := uniqueDiffOn_Icc hab
  have hc : ContDiff ℝ k fun t => r.eval t := pol_glad r k
  have := iteratedDerivWithin_sub hξ hu (hf ξ hξ) hc.contDiffAt.contDiffWithinAt
  rw [iteratedDerivWithin_eq_iteratedDeriv hu hc.contDiffAt hξ, pol_odv] at this
  rw [← pol_vod hr ξ]; exact this

/-- pomozno – Rolleov izrek med zaporednimi ničlami; nove ničle odvoda niso med starimi -/
theorem rolle_korak {a b u w : ℝ} (hs : Icc u w ⊆ Icc a b) (n : ℕ) (g : ℝ → ℝ) (hg : ContinuousOn g (Icc a b)) (Z : Finset ℝ)
    (hZ : ∀ z ∈ Z, z ∈ Icc u w ∧ g z = 0) (hc : Z.card = n + 2) :
    ∃ Y : Finset ℝ, Y.card = n + 1 ∧ (∀ y ∈ Y, y ∉ Z) ∧ ∀ y ∈ Y, y ∈ Icc u w ∧ derivWithin g (Icc a b) y = 0 := by
  let e := Z.orderEmbOfFin hc
  have he : ∀ i, e i ∈ Icc u w ∧ g (e i) = 0 := fun i => hZ _ (Z.orderEmbOfFin_mem hc i)
  have key : ∀ i : Fin (n + 1), ∃ c ∈ Ioo (e i.castSucc) (e i.succ), derivWithin g (Icc a b) c = 0 := fun i => by
    have hsub : Icc (e i.castSucc) (e i.succ) ⊆ Icc u w := Icc_subset_Icc (he _).1.1 (he _).1.2
    obtain ⟨c, hc, h⟩ := exists_deriv_eq_zero (e.strictMono (Fin.castSucc_lt_succ (i := i)))
      (hg.mono (hsub.trans hs)) ((he _).2.trans (he _).2.symm)
    refine ⟨c, hc, ?_⟩
    rw [derivWithin_of_mem_nhds, h]
    exact mem_of_superset (Icc_mem_nhds hc.1 hc.2) (hsub.trans hs)
  choose c hc hc0 using key
  have hm : StrictMono c := fun i j hij => (hc i).2.trans_le ((e.monotone (by
    rw [Fin.le_def]; simp only [Fin.val_succ, Fin.val_castSucc]; exact hij)).trans (hc j).1.le)
  refine ⟨Finset.univ.image c, by rw [Finset.card_image_of_injective _ hm.injective]; simp, fun y hy hyZ => ?_, fun y hy => ?_⟩
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hy
    have : c i ∈ Set.range e := by rw [Finset.range_orderEmbOfFin]; exact hyZ
    obtain ⟨j, hj⟩ := this
    have h1 := hc i
    rw [← hj] at h1
    have h2 := e.lt_iff_lt.mp h1.1
    have h3 := e.lt_iff_lt.mp h1.2
    rw [Fin.lt_def] at h2 h3
    simp only [Fin.val_succ, Fin.val_castSucc] at h2 h3
    omega
  · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hy
    exact ⟨⟨(he _).1.1.trans (hc i).1.le, (hc i).2.le.trans (he _).1.2⟩, hc0 i⟩

/-- pomozno – Rolleov izrek, uporabljen n-krat; ničle in ξ so v [u; w] ⊆ [a; b] -/
theorem rolle_n {a b u w : ℝ} (hab : a < b) (hs : Icc u w ⊆ Icc a b) : ∀ (n : ℕ) (g : ℝ → ℝ), ContDiffOn ℝ n g (Icc a b) → ∀ Z : Finset ℝ,
    (∀ z ∈ Z, z ∈ Icc u w ∧ g z = 0) → Z.card = n + 1 → ∃ ξ ∈ Icc u w, iteratedDerivWithin n g (Icc a b) ξ = 0
  | 0, g, _, Z, hZ, hc => by
    obtain ⟨z, hz⟩ := Finset.card_pos.mp (by omega : 0 < Z.card)
    exact ⟨z, (hZ z hz).1, by rw [iteratedDerivWithin_zero]; exact (hZ z hz).2⟩
  | n + 1, g, hg, Z, hZ, hc => by
    obtain ⟨Y, h1, -, h3⟩ := rolle_korak hs n g hg.continuousOn Z hZ hc
    rw [iteratedDerivWithin_succ']
    exact rolle_n hab hs n _ (hg.derivWithin (uniqueDiffOn_Icc hab) (by norm_cast)) Y h3 h1

/-- pomozno – spodnja in zgornja meja za exp r, 0 ≤ r ≤ 1 -/
noncomputable def elo (r : ℝ) : ℝ := ∑ m ∈ Finset.range 9, r ^ m / m !
/-- pomozno -/
noncomputable def ehi (r : ℝ) : ℝ := elo r + r ^ 9 * 10 / (9 ! * 9)

/-- pomozno -/
theorem emeje (r : ℝ) (h0 : 0 ≤ r) (h1 : r ≤ 1) (k : ℕ) : elo r ^ k ≤ exp (k * r) ∧ exp (k * r) ≤ ehi r ^ k := by
  have hl : elo r ≤ exp r := Real.sum_le_exp_of_nonneg h0 9
  have hu : exp r ≤ ehi r := by have := Real.exp_bound' h0 h1 (n := 9) (by norm_num); norm_num [ehi, elo] at this ⊢; linarith
  have hp : 0 ≤ elo r := Finset.sum_nonneg fun _ _ => by positivity
  rw [Real.exp_nat_mul]
  exact ⟨pow_le_pow_left₀ hp hl k, pow_le_pow_left₀ (Real.exp_pos r).le hu k⟩

/-- pomozno -/
theorem lmeje (z A B : ℝ) (hz : 0 < z) (hA : 0 ≤ A) (hA' : A ≤ 4) (hB : 0 ≤ B) (hB' : B ≤ 4) (h1 : ehi (A / 4) ^ 4 < z) (h2 : z < elo (B / 4) ^ 4) :
    A < Real.log z ∧ Real.log z < B := by
  have a := (emeje (A / 4) (by linarith) (by linarith) 4).2
  have b := (emeje (B / 4) (by linarith) (by linarith) 4).1
  rw [show ((4 : ℕ) : ℝ) * (A / 4) = A by push_cast; ring] at a
  rw [show ((4 : ℕ) : ℝ) * (B / 4) = B by push_cast; ring] at b
  exact ⟨(Real.lt_log_iff_exp_lt hz).mpr (a.trans_lt h1), (Real.log_lt_iff_lt_exp hz).mpr (h2.trans_le b)⟩

/-- pomozno -/
theorem q5 (a b c d e u w : ℝ) : ∫ x in u..w, (a + b * x + c * x ^ 2 + d * x ^ 3 + e * x ^ 4) =
    a * (w - u) + b * (w ^ 2 - u ^ 2) / 2 + c * (w ^ 3 - u ^ 3) / 3 + d * (w ^ 4 - u ^ 4) / 4 + e * (w ^ 5 - u ^ 5) / 5 := by
  have h : ∀ x : ℝ, HasDerivAt (fun x => (C a * X + C (b / 2) * X ^ 2 + C (c / 3) * X ^ 3 + C (d / 4) * X ^ 4 + C (e / 5) * X ^ 5 : ℝ[X]).eval x)
      (a + b * x + c * x ^ 2 + d * x ^ 3 + e * x ^ 4) x := fun x => by
    convert Polynomial.hasDerivAt _ x using 1
    simp; ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x) (Continuous.intervalIntegrable (by fun_prop) _ _)]
  simp; ring

/-- pomozno -/
theorem pol4 (a b c d e : ℝ) : (∀ x, (derivative (C a + C b * X + C c * X ^ 2 + C d * X ^ 3 + C e * X ^ 4 : ℝ[X])).eval x = b + 2 * c * x + 3 * d * x ^ 2 + 4 * e * x ^ 3) ∧
    (C a + C b * X + C c * X ^ 2 + C d * X ^ 3 + C e * X ^ 4 : ℝ[X]).natDegree ≤ 4 ∧ (C a + C b * X + C c * X ^ 2 + C d * X ^ 3 + C e * X ^ 4 : ℝ[X]).coeff 4 = e :=
  ⟨fun x => by simp; ring, by compute_degree, by simp⟩

/-- pomozno -/
theorem pol3 (a b c d x : ℝ) : (derivative (C a + C b * X + C c * X ^ 2 + C d * X ^ 3 : ℝ[X])).eval x = b + 2 * c * x + 3 * d * x ^ 2 := by
  simp; ring

/-- pomozno -/
theorem pol2 (a b c : ℝ) : (C a + C b * X + C c * X ^ 2 : ℝ[X]).coeff 2 = c := by simp

/-- pomozno – utežena povprečna vrednost za nepozitivno utež -/
theorem utezeno {u w : ℝ} (huw : u ≤ w) {g D W : ℝ → ℝ} (hg : ContinuousOn g (Icc u w)) (hD : ContinuousOn D (Icc u w)) (hW : ContinuousOn W (Icc u w))
    (hW0 : ∀ x ∈ Icc u w, W x ≤ 0) (h : ∀ x ∈ Icc u w, ∃ ξ ∈ Icc u w, D x = g ξ * W x) :
    ∃ ξ ∈ Icc u w, ∫ x in u..w, D x = g ξ * ∫ x in u..w, W x := by
  obtain ⟨p, hp, hpm⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr huw) hg
  obtain ⟨q, hq, hqm⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr huw) hg
  have iW : IntervalIntegrable W MeasureTheory.volume u w := ContinuousOn.intervalIntegrable_of_Icc huw hW
  have iD : IntervalIntegrable D MeasureTheory.volume u w := ContinuousOn.intervalIntegrable_of_Icc huw hD
  have h1 : ∫ x in u..w, D x ≤ g p * ∫ x in u..w, W x := by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_mono_on huw iD (iW.const_mul _) fun x hx => ?_
    obtain ⟨ξ, hξ, e⟩ := h x hx
    rw [e]; exact mul_le_mul_of_nonpos_right (hpm hξ) (hW0 x hx)
  have h2 : g q * ∫ x in u..w, W x ≤ ∫ x in u..w, D x := by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_mono_on huw (iW.const_mul _) iD fun x hx => ?_
    obtain ⟨ξ, hξ, e⟩ := h x hx
    rw [e]; exact mul_le_mul_of_nonpos_right (hqm hξ) (hW0 x hx)
  have h0 : ∫ x in u..w, W x ≤ 0 := by
    have := intervalIntegral.integral_mono_on huw iW (intervalIntegrable_const (c := (0 : ℝ))) hW0
    simpa using this
  rcases h0.lt_or_eq with h0 | h0
  · obtain ⟨ξ, hξ, e⟩ := isPreconnected_Icc.intermediate_value hp hq hg
      (show (∫ x in u..w, D x) / ∫ x in u..w, W x ∈ Icc (g p) (g q) from ⟨(le_div_iff_of_neg h0).mpr h1, (div_le_iff_of_neg h0).mpr h2⟩)
    exact ⟨ξ, hξ, by rw [e, div_mul_cancel₀ _ h0.ne]⟩
  · exact ⟨p, hp, by rw [h0, mul_zero] at h1 h2 ⊢; exact le_antisymm h1 h2⟩

/-- pomozno – povprečje vrednosti zvezne funkcije je njena vrednost -/
theorem povp {a b : ℝ} {g : ℝ → ℝ} (hg : ContinuousOn g (Icc a b)) {n : ℕ} (hn : 0 < n) (ξ : ℕ → ℝ) (hξ : ∀ i < n, ξ i ∈ Icc a b) :
    ∃ t ∈ Icc a b, ∑ i ∈ Finset.range n, g (ξ i) = n * g t := by
  have hne : (Icc a b).Nonempty := ⟨_, hξ 0 hn⟩
  obtain ⟨p, hp, hpm⟩ := isCompact_Icc.exists_isMinOn hne hg
  obtain ⟨q, hq, hqm⟩ := isCompact_Icc.exists_isMaxOn hne hg
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 : (n : ℝ) * g p ≤ ∑ i ∈ Finset.range n, g (ξ i) := by
    have := Finset.card_nsmul_le_sum (Finset.range n) (fun i => g (ξ i)) (g p) fun i hi => hpm (hξ i (Finset.mem_range.mp hi))
    simpa using this
  have h2 : ∑ i ∈ Finset.range n, g (ξ i) ≤ n * g q := by
    have := Finset.sum_le_card_nsmul (Finset.range n) (fun i => g (ξ i)) (g q) fun i hi => hqm (hξ i (Finset.mem_range.mp hi))
    simpa using this
  obtain ⟨t, ht, e⟩ := isPreconnected_Icc.intermediate_value hp hq hg
    (show (∑ i ∈ Finset.range n, g (ξ i)) / n ∈ Icc (g p) (g q) from ⟨(le_div_iff₀ hN).mpr (by linarith), (div_le_iff₀ hN).mpr (by linarith)⟩)
  exact ⟨t, ht, by rw [e]; field_simp⟩

/-- Trapezno pravilo za odčitke y₀, …, yₙ s korakom h. -/
noncomputable def Td (h : ℝ) (y : ℕ → ℝ) (n : ℕ) : ℝ := h * ((y 0 + y n) / 2 + ∑ i ∈ Finset.Ico 1 n, y i)

/-- Trapezni približek T_n za integral funkcije f na [a; b]. -/
noncomputable def T (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : ℝ := Td ((b - a) / n) (fun i => f (a + i * ((b - a) / n))) n

/-- Simpsonove uteži 1, 4, 2, 4, …, 4, 1. -/
def ut (n i : ℕ) : ℝ := if i = 0 ∨ i = n then 1 else if i % 2 = 1 then 4 else 2

/-- Simpsonovo pravilo za odčitke y₀, …, yₙ s korakom h. -/
noncomputable def Sd (h : ℝ) (y : ℕ → ℝ) (n : ℕ) : ℝ := h / 3 * ∑ i ∈ Finset.range (n + 1), ut n i * y i

/-- Simpsonov približek S_n za integral funkcije f na [a; b]. -/
noncomputable def Sn (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) : ℝ := Sd ((b - a) / n) (fun i => f (a + i * ((b - a) / n))) n

/-- Trapezno pravilo: vsota ploščin trapezov.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#trapezno
besedilo: »$$T_n = h\left(\frac{y_0 + y_n}{2} + y_1 + y_2 + \dots + y_{n-1}\right)$$« -/
theorem trapezno (h : ℝ) (y : ℕ → ℝ) (n : ℕ) (hn : 1 ≤ n) :
    ∑ i ∈ Finset.range n, h * ((y i + y (i + 1)) / 2) = h * ((y 0 + y n) / 2 + ∑ i ∈ Finset.Ico 1 n, y i) := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih => rw [Finset.sum_range_succ, ih, Finset.sum_Ico_succ_top hn]; ring

example := trapezno 1 (fun _ => 1) 1 le_rfl

/-- pomozno -/
theorem uteziv (y : ℕ → ℝ) (n : ℕ) (hn : 1 ≤ n) (he : n % 2 = 0) : ∑ i ∈ Finset.range (n + 1), ut n i * y i =
    ∑ i ∈ Finset.range (n + 1), (if i % 2 = 1 then 4 else 2) * y i - y 0 - y n := by
  have h : ∀ i ∈ Finset.range (n + 1), ut n i * y i = (if i % 2 = 1 then 4 else 2) * y i - (if i = 0 then y i else 0) - (if i = n then y i else 0) := by
    intro i _
    by_cases h0 : i = 0
    · subst h0; have : (0 : ℕ) ≠ n := by omega
      simp [ut, this]; ring
    · by_cases h1 : i = n
      · subst h1; simp [ut, h0, he]; ring
      · simp [ut, h0, h1]
  rw [Finset.sum_congr rfl h, Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  simp

/-- Sestavljeno Simpsonovo pravilo: vsota po parih pasov da uteži 1, 4, 2, 4, …, 4, 1 (n = 2m).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#simpsonovo
besedilo: »$$S_n = \frac{h}{3}\left(y_0 + 4y_1 + 2y_2 + 4y_3 + \dots + 4y_{n-1} + y_n\right)$$« -/
theorem simpsonovo (h : ℝ) (y : ℕ → ℝ) (m : ℕ) (hm : 1 ≤ m) :
    ∑ j ∈ Finset.range m, h / 3 * (y (2 * j) + 4 * y (2 * j + 1) + y (2 * j + 2)) = h / 3 * ∑ i ∈ Finset.range (2 * m + 1), ut (2 * m) i * y i := by
  rw [uteziv y (2 * m) (by omega) (by omega)]
  clear hm
  induction m with
  | zero => simp; ring_nf; simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih, show 2 * (m + 1) + 1 = 2 * m + 1 + 1 + 1 by ring, Finset.sum_range_succ _ (2 * m + 1 + 1), Finset.sum_range_succ _ (2 * m + 1),
      ite_eq_left (by omega : (2 * m + 1) % 2 = 1), ite_eq_right (by omega : ¬ (2 * m + 1 + 1) % 2 = 1), show 2 * (m + 1) = 2 * m + 1 + 1 by ring]
    ring

example := simpsonovo 1 (fun _ => 1) 1 le_rfl

/-- Uteži: robova 1, lihi indeksi 4, notranji sodi 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#utezi
besedilo: »Lihi indeksi dobijo $4$, notranji sodi $2$, robova $1$.« -/
theorem utezi (n i : ℕ) (he : Even n) : ut n 0 = 1 ∧ ut n n = 1 ∧ (Odd i → ut n i = 4) ∧ (Even i → i ≠ 0 → i ≠ n → ut n i = 2) := by
  have := Nat.even_iff.mp he
  refine ⟨by simp [ut], by simp [ut], fun ho => ?_, fun hi h0 h1 => ?_⟩
  · have h := Nat.odd_iff.mp ho
    rw [ut, ite_eq_right (by omega), ite_eq_left h]
  · have h := Nat.even_iff.mp hi
    rw [ut, ite_eq_right (by omega), ite_eq_right (by omega)]

example := utezi 4 1 (by decide)
example := (utezi 4 1 (by decide)).2.2.1 (by decide)
example := (utezi 4 2 (by decide)).2.2.2 (by decide) (by decide) (by decide)

/-- pomozno – napaka premice na pasu [u; w] ⊆ [a; b] -/
theorem lin_tocka {a b u w : ℝ} (hab : a < b) (huw : u < w) (hs : Icc u w ⊆ Icc a b) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 2 f (Icc a b)) (x : ℝ) (hx : x ∈ Icc u w) :
    ∃ ξ ∈ Icc u w, f x - (f u + (f w - f u) / (w - u) * (x - u)) = 1 / 2 * iteratedDerivWithin 2 f (Icc a b) ξ * (x - u) * (x - w) := by
  have hn : w - u ≠ 0 := sub_ne_zero.mpr huw.ne'
  by_cases h1 : x = u
  · exact ⟨u, ⟨le_rfl, huw.le⟩, by rw [h1]; ring⟩
  by_cases h2 : x = w
  · exact ⟨u, ⟨le_rfl, huw.le⟩, by rw [h2]; field_simp; ring⟩
  have k1 := sub_ne_zero.mpr h1
  have k2 := sub_ne_zero.mpr h2
  set s := (f w - f u) / (w - u) with hsd
  set K := (f x - (f u + s * (x - u))) / ((x - u) * (x - w)) with hK
  let r : ℝ[X] := C (f u - s * u + K * u * w) + C (s - K * (u + w)) * X + C K * X ^ 2
  have hr : ∀ t, r.eval t = f u + s * (t - u) + K * ((t - u) * (t - w)) := fun t => by simp [r]; ring
  have hrd : r.natDegree ≤ 2 := by simp only [r]; compute_degree
  have hrc : r.coeff 2 = K := pol2 _ _ _
  obtain ⟨ξ, hξ, h⟩ := rolle_n hab hs 2 (fun t => f t - r.eval t) (hf.sub (pol_glad r 2).contDiffOn) {u, w, x} (fun z hz => by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl
    · exact ⟨⟨le_rfl, huw.le⟩, by rw [hr]; ring⟩
    · exact ⟨⟨huw.le, le_rfl⟩, by rw [hr, hsd]; field_simp; ring⟩
    · exact ⟨hx, by rw [hr, hK]; field_simp; ring⟩) (Finset.card_eq_three.mpr ⟨u, w, x, huw.ne, Ne.symm h1, Ne.symm h2, rfl⟩)
  rw [odv_razl hab hf hrd (hs hξ), hrc] at h
  refine ⟨ξ, hξ, ?_⟩
  rw [show iteratedDerivWithin 2 f (Icc a b) ξ = 2 * K by norm_num [Nat.factorial] at h; linarith, hK]
  field_simp

/-- pomozno – napaka enega trapeza -/
theorem en_pas {a b u w : ℝ} (hab : a < b) (huw : u < w) (hs : Icc u w ⊆ Icc a b) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 2 f (Icc a b)) :
    ∃ ξ ∈ Icc u w, (∫ x in u..w, f x) - (w - u) * ((f u + f w) / 2) = -((w - u) ^ 3 / 12) * iteratedDerivWithin 2 f (Icc a b) ξ := by
  have hn : w - u ≠ 0 := sub_ne_zero.mpr huw.ne'
  have hfc : ContinuousOn f (Icc u w) := hf.continuousOn.mono hs
  obtain ⟨ξ, hξ, h⟩ := utezeno (W := fun x => 1 / 2 * ((x - u) * (x - w))) (D := fun x => f x - (f u + (f w - f u) / (w - u) * (x - u))) huw.le
    ((hf.continuousOn_iteratedDerivWithin (m := 2) le_rfl (uniqueDiffOn_Icc hab)).mono hs)
    (hfc.sub (g := fun x => f u + (f w - f u) / (w - u) * (x - u)) (by fun_prop)) (by fun_prop)
    (fun x hx => by nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)])
    (fun x hx => by
      obtain ⟨ξ, hξ, e⟩ := lin_tocka hab huw hs hf x hx
      exact ⟨ξ, hξ, by rw [e]; ring⟩)
  refine ⟨ξ, hξ, ?_⟩
  have i1 : ∫ x in u..w, 1 / 2 * ((x - u) * (x - w)) = -((w - u) ^ 3 / 12) := by
    rw [show (fun x => 1 / 2 * ((x - u) * (x - w))) = fun x => u * w / 2 + (-(u + w) / 2) * x + 1 / 2 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]; ring
  have i2 : ∫ x in u..w, (f u + (f w - f u) / (w - u) * (x - u)) = (w - u) * ((f u + f w) / 2) := by
    rw [show (fun x => f u + (f w - f u) / (w - u) * (x - u)) = fun x => (f u - (f w - f u) / (w - u) * u) + (f w - f u) / (w - u) * x + 0 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]
    field_simp; ring
  rw [i1, intervalIntegral.integral_sub (ContinuousOn.intervalIntegrable_of_Icc huw.le hfc) (Continuous.intervalIntegrable (by fun_prop) _ _), i2] at h
  rw [h]; ring

/-- pomozno – pas i je v [a; b] -/
theorem pas {a b : ℝ} (hab : a < b) {n i : ℕ} (hi : i < n) : a + i * ((b - a) / n) < a + (i + 1 : ℕ) * ((b - a) / n) ∧
    Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n)) ⊆ Icc a b := by
  have hN : (0 : ℝ) < n := by exact_mod_cast (Nat.zero_le i).trans_lt hi
  have hh : 0 < (b - a) / n := div_pos (sub_pos.mpr hab) hN
  have hi' : ((i + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hi
  refine ⟨by push_cast; linarith, Icc_subset_Icc (by linarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) i) hh.le]) ?_⟩
  have : ((i + 1 : ℕ) : ℝ) * ((b - a) / n) ≤ n * ((b - a) / n) := by gcongr
  rw [mul_div_cancel₀ _ hN.ne'] at this; linarith

/-- pomozno – integral kot vsota po pasovih -/
theorem int_pasovi {a b : ℝ} (hab : a < b) {n : ℕ} (hn : 0 < n) {f : ℝ → ℝ} (hf : ContinuousOn f (Icc a b)) :
    ∑ i ∈ Finset.range n, ∫ x in (a + i * ((b - a) / n))..(a + (i + 1 : ℕ) * ((b - a) / n)), f x = ∫ x in a..b, f x := by
  have hN : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have := intervalIntegral.sum_integral_adjacent_intervals (μ := MeasureTheory.volume) (f := f) (a := fun i : ℕ => a + i * ((b - a) / n)) (n := n)
    fun i hi => ContinuousOn.intervalIntegrable_of_Icc (pas hab hi).1.le (hf.mono (pas hab hi).2)
  rw [this, mul_div_cancel₀ _ hN]; simp

/-- pomozno – napaka trapeznega pravila kot vsota po pasovih -/
theorem trap_vsota {a b : ℝ} (hab : a < b) {n : ℕ} (hn : 0 < n) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 2 f (Icc a b)) :
    ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n))) ∧
      (∫ x in a..b, f x) - T f a b n = -(((b - a) / n) ^ 3 / 12) * ∑ i ∈ Finset.range n, iteratedDerivWithin 2 f (Icc a b) (ξ i) := by
  have key : ∀ i : ℕ, ∃ ξ : ℝ, i < n → ξ ∈ Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n)) ∧
      (∫ x in (a + i * ((b - a) / n))..(a + (i + 1 : ℕ) * ((b - a) / n)), f x) - (b - a) / n * ((f (a + i * ((b - a) / n)) + f (a + (i + 1 : ℕ) * ((b - a) / n))) / 2) =
        -(((b - a) / n) ^ 3 / 12) * iteratedDerivWithin 2 f (Icc a b) ξ := fun i => by
    by_cases hi : i < n
    · obtain ⟨ξ, h1, h2⟩ := en_pas hab (pas hab hi).1 (pas hab hi).2 hf
      rw [show a + (i + 1 : ℕ) * ((b - a) / n) - (a + i * ((b - a) / n)) = (b - a) / n by push_cast; ring] at h2
      exact ⟨ξ, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose ξ hξ using key
  refine ⟨ξ, fun i hi => (hξ i hi).1, ?_⟩
  have hT : T f a b n = _ := (trapezno ((b - a) / n) (fun i => f (a + i * ((b - a) / n))) n hn).symm
  rw [hT, ← int_pasovi hab hn hf.continuousOn, ← Finset.sum_sub_distrib, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i hi => (hξ i (Finset.mem_range.mp hi)).2

/-- Izrek o napaki trapeznega pravila (odvod na robu [a; b] je enostranski).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#napaka-trapezna
besedilo: »$$\int_a^b f(x)\,dx - T_n = -\frac{b - a}{12}\,h^2 f''(\xi)$$« -/
theorem napaka_T (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) :
    ∃ ξ ∈ Icc a b, (∫ x in a..b, f x) - T f a b n = -((b - a) / 12) * ((b - a) / n) ^ 2 * iteratedDerivWithin 2 f (Icc a b) ξ := by
  obtain ⟨ξ, h1, h2⟩ := trap_vsota hab hn hf
  obtain ⟨t, ht, h3⟩ := povp (hf.continuousOn_iteratedDerivWithin (m := 2) le_rfl (uniqueDiffOn_Icc hab)) hn ξ fun i hi => (pas hab hi).2 (h1 i hi)
  have hN : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  exact ⟨t, ht, by rw [h2, h3]; field_simp⟩

example := napaka_T 0 1 one_pos 1 one_pos (fun _ => 0) contDiffOn_const

/-- Ocena napake trapeznega pravila.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#ocena-trapezna
besedilo: »$$\left|\int_a^b f(x)\,dx - T_n\right| \le \frac{(b-a)\,M_2}{12}\,h^2$$« -/
theorem ocena_T (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (M₂ : ℝ)
    (hM : ∀ x ∈ Icc a b, |iteratedDerivWithin 2 f (Icc a b) x| ≤ M₂) :
    |(∫ x in a..b, f x) - T f a b n| ≤ (b - a) * M₂ / 12 * ((b - a) / n) ^ 2 := by
  obtain ⟨ξ, h1, h2⟩ := napaka_T a b hab n hn f hf
  have h0 : 0 < b - a := sub_pos.mpr hab
  rw [h2, abs_mul, abs_mul, abs_neg, abs_of_pos (by positivity : 0 < (b - a) / 12), abs_of_nonneg (by positivity : 0 ≤ ((b - a) / n) ^ 2)]
  calc _ ≤ (b - a) / 12 * ((b - a) / n) ^ 2 * M₂ := by gcongr; exact hM ξ h1
    _ = _ := by ring

example := ocena_T 0 1 one_pos 1 one_pos (fun _ => 0) contDiffOn_const 0 (fun x _ => by simp)

/-- pomozno – Simpsonova izpeljava, napaka v točki (dvojna ničla v sredini c) -/
theorem kub_tocka {a b c h : ℝ} (hab : a < b) (hh : 0 < h) (hs : Icc (c - h) (c + h) ⊆ Icc a b) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 4 f (Icc a b))
    (q : ℝ[X]) (hq : q.natDegree ≤ 3) (q1 : q.eval (c - h) = f (c - h)) (q2 : q.eval c = f c) (q3 : q.eval (c + h) = f (c + h))
    (q4 : (derivative q).eval c = derivWithin f (Icc a b) c) (x : ℝ) (hx : x ∈ Icc (c - h) (c + h)) :
    ∃ ξ ∈ Icc (c - h) (c + h), f x - q.eval x = iteratedDerivWithin 4 f (Icc a b) ξ / 24 * (x - c) ^ 2 * ((x - c) ^ 2 - h ^ 2) := by
  have hcI : c ∈ Icc (c - h) (c + h) := ⟨by linarith, by linarith⟩
  by_cases h1 : x = c - h
  · exact ⟨c, hcI, by rw [h1, q1]; ring⟩
  by_cases h2 : x = c
  · exact ⟨c, hcI, by rw [h2, q2]; ring⟩
  by_cases h3 : x = c + h
  · exact ⟨c, hcI, by rw [h3, q3]; ring⟩
  have k1 : x - c ≠ 0 := sub_ne_zero.mpr h2
  have k2 : (x - c) ^ 2 - h ^ 2 ≠ 0 := by
    rw [show (x - c) ^ 2 - h ^ 2 = (x - (c - h)) * (x - (c + h)) by ring]
    exact mul_ne_zero (sub_ne_zero.mpr h1) (sub_ne_zero.mpr h3)
  set K := (f x - q.eval x) / ((x - c) ^ 2 * ((x - c) ^ 2 - h ^ 2)) with hK
  let e : ℝ[X] := C (c ^ 4 - c ^ 2 * h ^ 2) + C (-4 * c ^ 3 + 2 * c * h ^ 2) * X + C (6 * c ^ 2 - h ^ 2) * X ^ 2 + C (-4 * c) * X ^ 3 + C 1 * X ^ 4
  have he : ∀ t, e.eval t = (t - c) ^ 2 * ((t - c) ^ 2 - h ^ 2) := fun t => by simp [e]; ring
  have hed : (derivative e).eval c = 0 := by rw [(pol4 _ _ _ _ _).1]; ring
  have hedeg : e.natDegree ≤ 4 := (pol4 _ _ _ _ _).2.1
  have hec : e.coeff 4 = 1 := (pol4 _ _ _ _ _).2.2
  let r : ℝ[X] := q + C K * e
  have hr : ∀ t, r.eval t = q.eval t + K * ((t - c) ^ 2 * ((t - c) ^ 2 - h ^ 2)) := fun t => by simp [r, he]
  have hrd : r.natDegree ≤ 4 := (natDegree_add_le _ _).trans (max_le (by omega) ((natDegree_C_mul_le _ _).trans hedeg))
  have hrc : r.coeff 4 = K := by simp only [r, coeff_add, coeff_C_mul, hec, coeff_eq_zero_of_natDegree_lt (show q.natDegree < 4 by omega)]; ring
  have hG : ContDiffOn ℝ 4 (fun t => f t - r.eval t) (Icc a b) := hf.sub (pol_glad r 4).contDiffOn
  have hZc : ({c - h, c, c + h, x} : Finset ℝ).card = 4 := by
    rw [Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_insert_of_notMem, Finset.card_singleton]
    · simpa using Ne.symm h3
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]; exact ⟨by linarith, Ne.symm h2⟩
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]; exact ⟨by linarith, by linarith, Ne.symm h1⟩
  obtain ⟨Y, y1, y2, y3⟩ := rolle_korak hs 2 _ hG.continuousOn {c - h, c, c + h, x} (fun z hz => by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hz
    rcases hz with rfl | rfl | rfl | rfl
    · exact ⟨⟨le_rfl, by linarith⟩, by rw [hr, q1]; ring⟩
    · exact ⟨hcI, by rw [hr, q2]; ring⟩
    · exact ⟨⟨by linarith, le_rfl⟩, by rw [hr, q3]; ring⟩
    · exact ⟨hx, by rw [hr, hK]; field_simp; ring⟩) hZc
  have hcY : c ∉ Y := fun hc => y2 c hc (by simp)
  have hu := uniqueDiffOn_Icc hab
  have hdc : derivWithin (fun t => f t - r.eval t) (Icc a b) c = 0 := by
    rw [derivWithin_fun_sub (hf.differentiableOn (by norm_num) c (hs hcI)) r.differentiable.differentiableAt.differentiableWithinAt,
      r.differentiable.differentiableAt.derivWithin (hu c (hs hcI)), Polynomial.deriv]
    simp only [r, derivative_add, derivative_C_mul, eval_add, eval_mul, eval_C, hed, q4]; ring
  obtain ⟨ξ, hξ, h4⟩ := rolle_n hab hs 3 _ (hG.derivWithin hu (by norm_num)) (insert c Y) (fun z hz => by
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact ⟨hcI, hdc⟩
    · exact y3 z hz) (by rw [Finset.card_insert_of_notMem hcY, y1])
  rw [← iteratedDerivWithin_succ'] at h4
  have h5 := odv_razl hab hf hrd (hs hξ)
  rw [hrc] at h5
  refine ⟨ξ, hξ, ?_⟩
  rw [show iteratedDerivWithin 4 f (Icc a b) ξ = 24 * K by rw [h4] at h5; norm_num [Nat.factorial] at h5; linarith, hK]
  field_simp

/-- pomozno – polinom q obstaja -/
theorem kub_obstaja (c h : ℝ) (hh : 0 < h) (f0 f1 f2 d : ℝ) : ∃ q : ℝ[X], q.natDegree ≤ 3 ∧ q.eval (c - h) = f0 ∧ q.eval c = f1 ∧ q.eval (c + h) = f2 ∧
    (derivative q).eval c = d ∧ ∫ x in (c - h)..(c + h), q.eval x = h / 3 * (f0 + 4 * f1 + f2) := by
  have hn := hh.ne'
  obtain ⟨A, hA⟩ : ∃ A, A = (f0 + f2 - 2 * f1) / (2 * h ^ 2) := ⟨_, rfl⟩
  obtain ⟨B, hB⟩ : ∃ B, B = ((f2 - f0) / (2 * h) - d) / h ^ 2 := ⟨_, rfl⟩
  have eA : A * h ^ 2 = (f0 + f2 - 2 * f1) / 2 := by rw [hA]; field_simp
  have eB : B * h ^ 3 + d * h = (f2 - f0) / 2 := by rw [hB]; field_simp; ring
  let q : ℝ[X] := C (f1 - d * c + A * c ^ 2 - B * c ^ 3) + C (d - 2 * A * c + 3 * B * c ^ 2) * X + C (A - 3 * B * c) * X ^ 2 + C B * X ^ 3
  have hq : ∀ t, q.eval t = f1 + d * (t - c) + A * (t - c) ^ 2 + B * (t - c) ^ 3 := fun t => by simp [q]; ring
  refine ⟨q, by simp only [q]; compute_degree, ?_, ?_, ?_, by rw [pol3]; ring, ?_⟩
  · rw [hq]; linear_combination eA - eB
  · rw [hq]; ring
  · rw [hq]; linear_combination eA + eB
  · rw [show (fun x => q.eval x) = fun x => (f1 - d * c + A * c ^ 2 - B * c ^ 3) + (d - 2 * A * c + 3 * B * c ^ 2) * x + (A - 3 * B * c) * x ^ 2 + B * x ^ 3 + 0 * x ^ 4 by
      ext x; simp [q], q5]
    linear_combination (2 / 3) * h * eA

/-- pomozno – napaka na enem paru pasov -/
theorem en_par {a b c h : ℝ} (hab : a < b) (hh : 0 < h) (hs : Icc (c - h) (c + h) ⊆ Icc a b) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 4 f (Icc a b)) :
    ∃ ξ ∈ Icc (c - h) (c + h), (∫ x in (c - h)..(c + h), f x) - h / 3 * (f (c - h) + 4 * f c + f (c + h)) =
      -(h ^ 5 / 90) * iteratedDerivWithin 4 f (Icc a b) ξ := by
  obtain ⟨q, q0, q1, q2, q3, q4, q5'⟩ := kub_obstaja c h hh (f (c - h)) (f c) (f (c + h)) (derivWithin f (Icc a b) c)
  have hle : c - h ≤ c + h := by linarith
  have hfc : ContinuousOn f (Icc (c - h) (c + h)) := hf.continuousOn.mono hs
  obtain ⟨ξ, hξ, e⟩ := utezeno (W := fun x => 1 / 24 * ((x - c) ^ 2 * ((x - c) ^ 2 - h ^ 2))) (D := fun x => f x - q.eval x) hle
    ((hf.continuousOn_iteratedDerivWithin (m := 4) le_rfl (uniqueDiffOn_Icc hab)).mono hs) (hfc.sub q.continuous.continuousOn) (by fun_prop)
    (fun x hx => by
      have : (x - c) ^ 2 - h ^ 2 ≤ 0 := by nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]
      nlinarith [mul_nonpos_of_nonneg_of_nonpos (sq_nonneg (x - c)) this])
    (fun x hx => by
      obtain ⟨ξ, hξ, e⟩ := kub_tocka hab hh hs hf q q0 q1 q2 q3 q4 x hx
      exact ⟨ξ, hξ, by rw [e]; ring⟩)
  refine ⟨ξ, hξ, ?_⟩
  rw [intervalIntegral.integral_sub (ContinuousOn.intervalIntegrable_of_Icc hle hfc) (q.continuous.intervalIntegrable _ _), q5'] at e
  rw [e, show (fun x => 1 / 24 * ((x - c) ^ 2 * ((x - c) ^ 2 - h ^ 2))) = fun x => (c ^ 4 - c ^ 2 * h ^ 2) / 24 + (-4 * c ^ 3 + 2 * c * h ^ 2) / 24 * x +
    (6 * c ^ 2 - h ^ 2) / 24 * x ^ 2 + (-4 * c) / 24 * x ^ 3 + 1 / 24 * x ^ 4 by ext x; ring, q5]
  ring

/-- pomozno – napaka Simpsonovega pravila kot vsota po parih, n = 2m -/
theorem simp_vsota {a b : ℝ} (hab : a < b) {m : ℕ} (hm : 0 < m) {f : ℝ → ℝ} (hf : ContDiffOn ℝ 4 f (Icc a b)) :
    ∃ ξ : ℕ → ℝ, (∀ i < m, ξ i ∈ Icc (a + i * ((b - a) / m)) (a + (i + 1 : ℕ) * ((b - a) / m))) ∧
      (∫ x in a..b, f x) - Sn f a b (2 * m) = -(((b - a) / (2 * m)) ^ 5 / 90) * ∑ i ∈ Finset.range m, iteratedDerivWithin 4 f (Icc a b) (ξ i) := by
  have hN : (0 : ℝ) < m := by exact_mod_cast hm
  set h := (b - a) / (2 * m) with hhd
  have hh : 0 < h := div_pos (sub_pos.mpr hab) (by positivity)
  have hH : (b - a) / m = 2 * h := by rw [hhd]; field_simp
  have key : ∀ i : ℕ, ∃ ξ : ℝ, i < m → ξ ∈ Icc (a + i * ((b - a) / m)) (a + (i + 1 : ℕ) * ((b - a) / m)) ∧
      (∫ x in (a + i * ((b - a) / m))..(a + (i + 1 : ℕ) * ((b - a) / m)), f x) -
        h / 3 * (f (a + (2 * i : ℕ) * h) + 4 * f (a + (2 * i + 1 : ℕ) * h) + f (a + (2 * i + 2 : ℕ) * h)) =
        -(h ^ 5 / 90) * iteratedDerivWithin 4 f (Icc a b) ξ := fun i => by
    by_cases hi : i < m
    · have e1 : a + i * ((b - a) / m) = a + (2 * i + 1 : ℕ) * h - h := by rw [hH]; push_cast; ring
      have e2 : a + (i + 1 : ℕ) * ((b - a) / m) = a + (2 * i + 1 : ℕ) * h + h := by rw [hH]; push_cast; ring
      have hs := (pas hab hi).2
      rw [e1, e2] at hs ⊢
      obtain ⟨ξ, h1, h2⟩ := en_par hab hh hs hf
      rw [show a + (2 * i : ℕ) * h = a + (2 * i + 1 : ℕ) * h - h by push_cast; ring, show a + (2 * i + 2 : ℕ) * h = a + (2 * i + 1 : ℕ) * h + h by push_cast; ring]
      exact ⟨ξ, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨0, fun h => absurd h hi⟩
  choose ξ hξ using key
  refine ⟨ξ, fun i hi => (hξ i hi).1, ?_⟩
  have hS : Sn f a b (2 * m) = _ := (simpsonovo ((b - a) / (2 * m : ℕ)) (fun i => f (a + i * ((b - a) / (2 * m : ℕ)))) m hm).symm
  rw [hS, ← int_pasovi hab hm hf.continuousOn, ← Finset.sum_sub_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  have := (hξ i (Finset.mem_range.mp hi)).2
  rw [show (b - a) / ((2 * m : ℕ) : ℝ) = h by rw [hhd]; push_cast; rfl]
  exact this

/-- Izrek o napaki Simpsonovega pravila.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#napaka-simpsonova
besedilo: »$$\int_a^b f(x)\,dx - S_n = -\frac{b - a}{180}\,h^4 f^{(4)}(\xi)$$« -/
theorem napaka_S (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (he : Even n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc a b)) :
    ∃ ξ ∈ Icc a b, (∫ x in a..b, f x) - Sn f a b n = -((b - a) / 180) * ((b - a) / n) ^ 4 * iteratedDerivWithin 4 f (Icc a b) ξ := by
  obtain ⟨m, rfl⟩ := he.two_dvd
  have hm : 0 < m := by omega
  obtain ⟨ξ, h1, h2⟩ := simp_vsota hab hm hf
  obtain ⟨t, ht, h3⟩ := povp (hf.continuousOn_iteratedDerivWithin (m := 4) le_rfl (uniqueDiffOn_Icc hab)) hm ξ fun i hi => (pas hab hi).2 (h1 i hi)
  have hN : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  exact ⟨t, ht, by rw [h2, h3]; push_cast; field_simp; ring⟩

example := napaka_S 0 1 one_pos 2 two_pos even_two (fun _ => 0) contDiffOn_const

/-- Ocena napake Simpsonovega pravila.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#ocena-simpsonova
besedilo: »$$\frac{(b-a)\,M_4}{180}\,h^4$$« -/
theorem ocena_S (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (he : Even n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc a b)) (M₄ : ℝ)
    (hM : ∀ x ∈ Icc a b, |iteratedDerivWithin 4 f (Icc a b) x| ≤ M₄) :
    |(∫ x in a..b, f x) - Sn f a b n| ≤ (b - a) * M₄ / 180 * ((b - a) / n) ^ 4 := by
  obtain ⟨ξ, h1, h2⟩ := napaka_S a b hab n hn he f hf
  have h0 : 0 < b - a := sub_pos.mpr hab
  rw [h2, abs_mul, abs_mul, abs_neg, abs_of_pos (by positivity : 0 < (b - a) / 180), abs_of_nonneg (by positivity : 0 ≤ ((b - a) / n) ^ 4)]
  calc _ ≤ (b - a) / 180 * ((b - a) / n) ^ 4 * M₄ := by gcongr; exact hM ξ h1
    _ = _ := by ring

example := ocena_S 0 1 one_pos 2 two_pos even_two (fun _ => 0) contDiffOn_const 0 (fun x _ => by simp)

/-- pomozno – Riemannove vsote zvezne funkcije -/
theorem rie {a b : ℝ} (hab : a < b) {g : ℝ → ℝ} (hg : ContinuousOn g (Icc a b)) (ξ : ℕ → ℕ → ℝ)
    (hξ : ∀ n : ℕ, ∀ i : ℕ, i < n → ξ n i ∈ Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n))) :
    Tendsto (fun n : ℕ => (b - a) / n * ∑ i ∈ Finset.range n, g (ξ n i)) atTop (𝓝 (∫ x in a..b, g x)) := by
  have h0 : 0 < b - a := sub_pos.mpr hab
  rw [Metric.tendsto_atTop]
  intro ε hε
  have hu := isCompact_Icc.uniformContinuousOn_of_continuous hg
  rw [Metric.uniformContinuousOn_iff] at hu
  obtain ⟨δ, hδ, hu⟩ := hu (ε / (2 * (b - a))) (by positivity)
  obtain ⟨N, hN⟩ := exists_nat_gt ((b - a) / δ)
  refine ⟨N + 1, fun n hn => ?_⟩
  have hn0 : 0 < n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  have hH : 0 < (b - a) / n := div_pos h0 hnR
  have hHδ : (b - a) / n < δ := by
    rw [div_lt_iff₀ hnR]
    have h1 : (N : ℝ) < n := by exact_mod_cast hn
    have := (div_lt_iff₀ hδ).mp (hN.trans h1); linarith
  rw [Real.dist_eq, ← int_pasovi hab hn0 hg, Finset.mul_sum, ← Finset.sum_sub_distrib]
  calc |∑ i ∈ Finset.range n, ((b - a) / n * g (ξ n i) - ∫ x in (a + i * ((b - a) / n))..(a + (i + 1 : ℕ) * ((b - a) / n)), g x)|
      ≤ ∑ i ∈ Finset.range n, ε / (2 * (b - a)) * ((b - a) / n) := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i hi => ?_)
        have hi' := Finset.mem_range.mp hi
        have hp := pas hab hi'
        have hw : a + (i + 1 : ℕ) * ((b - a) / n) - (a + i * ((b - a) / n)) = (b - a) / n := by push_cast; ring
        have hint : (b - a) / n * g (ξ n i) = ∫ _x in (a + i * ((b - a) / n))..(a + (i + 1 : ℕ) * ((b - a) / n)), g (ξ n i) := by
          rw [intervalIntegral.integral_const, hw, smul_eq_mul]
        rw [hint, ← intervalIntegral.integral_sub intervalIntegrable_const (ContinuousOn.intervalIntegrable_of_Icc hp.1.le (hg.mono hp.2))]
        have := intervalIntegral.norm_integral_le_of_norm_le_const (a := a + i * ((b - a) / n)) (b := a + (i + 1 : ℕ) * ((b - a) / n))
          (f := fun x => g (ξ n i) - g x) (C := ε / (2 * (b - a))) fun x hx => by
            rw [uIoc_of_le hp.1.le] at hx
            have hξi := hξ n i hi'
            refine (hu _ (hp.2 hξi) _ (hp.2 ⟨hx.1.le, hx.2⟩) ?_).le
            rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hξi.1, hξi.2, hx.1, hx.2]
        rwa [hw, abs_of_pos hH] at this
    _ = ε / 2 := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; field_simp
    _ < ε := by linarith

/-- Red metode, trapez: razmerje napake in h² ima limito K = −(1/12)∫f''.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#red-trapezna
besedilo: »$I - T_n \approx K h^2$« -/
theorem red_T (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) :
    Tendsto (fun n : ℕ => ((∫ x in a..b, f x) - T f a b n) / ((b - a) / n) ^ 2) atTop (𝓝 (-(1 / 12) * ∫ x in a..b, iteratedDerivWithin 2 f (Icc a b) x)) := by
  have key : ∀ n : ℕ, ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n))) ∧
      (0 < n → (∫ x in a..b, f x) - T f a b n = -(((b - a) / n) ^ 3 / 12) * ∑ i ∈ Finset.range n, iteratedDerivWithin 2 f (Icc a b) (ξ i)) := fun n => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact ⟨0, by simp, by simp⟩
    · obtain ⟨ξ, h1, h2⟩ := trap_vsota hab hn hf; exact ⟨ξ, h1, fun _ => h2⟩
  choose ξ h1 h2 using key
  have h := (rie hab (hf.continuousOn_iteratedDerivWithin (m := 2) le_rfl (uniqueDiffOn_Icc hab)) ξ h1).const_mul (-(1 / 12))
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have h0 : 0 < b - a := sub_pos.mpr hab
  rw [h2 n hn]; field_simp

example := red_T 0 1 one_pos (fun _ => 0) contDiffOn_const

/-- Red metode, Simpson (n = 2m): razmerje napake in h⁴ ima limito.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#red-simpsonova
besedilo: »trapezna napaka približno sorazmerna s $h^2$ (drugi red), Simpsonova s $h^4$ (četrti red).« -/
theorem red_S (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc a b)) :
    Tendsto (fun m : ℕ => ((∫ x in a..b, f x) - Sn f a b (2 * m)) / ((b - a) / (2 * m)) ^ 4) atTop (𝓝 (-(1 / 180) * ∫ x in a..b, iteratedDerivWithin 4 f (Icc a b) x)) := by
  have key : ∀ n : ℕ, ∃ ξ : ℕ → ℝ, (∀ i < n, ξ i ∈ Icc (a + i * ((b - a) / n)) (a + (i + 1 : ℕ) * ((b - a) / n))) ∧
      (0 < n → (∫ x in a..b, f x) - Sn f a b (2 * n) = -(((b - a) / (2 * n)) ^ 5 / 90) * ∑ i ∈ Finset.range n, iteratedDerivWithin 4 f (Icc a b) (ξ i)) := fun n => by
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact ⟨0, by simp, by simp⟩
    · obtain ⟨ξ, h1, h2⟩ := simp_vsota hab hn hf; exact ⟨ξ, h1, fun _ => h2⟩
  choose ξ h1 h2 using key
  have h := (rie hab (hf.continuousOn_iteratedDerivWithin (m := 4) le_rfl (uniqueDiffOn_Icc hab)) ξ h1).const_mul (-(1 / 180))
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have h0 : 0 < b - a := sub_pos.mpr hab
  rw [h2 n hn]; field_simp; ring

example := red_S 0 1 one_pos (fun _ => 0) contDiffOn_const

/-- pomozno – razmerje in Rungejeva ocena iz limite E(n)/(H/n)^p → K ≠ 0 -/
theorem runge_lim {H K : ℝ} (hH : H ≠ 0) (hK : K ≠ 0) (p : ℕ) (hp : 0 < p) (E : ℕ → ℝ) (h : Tendsto (fun n : ℕ => E n / (H / n) ^ p) atTop (𝓝 K)) :
    Tendsto (fun n : ℕ => E n / E (2 * n)) atTop (𝓝 (2 ^ p)) ∧
    Tendsto (fun n : ℕ => E (2 * n) / ((E n - E (2 * n)) / (2 ^ p - 1))) atTop (𝓝 1) := by
  have h2 : Tendsto (fun n : ℕ => E (2 * n) / (H / (2 * n : ℕ)) ^ p) atTop (𝓝 K) := h.comp (tendsto_id.const_mul_atTop' two_pos)
  have hP : (1 : ℝ) < 2 ^ p := one_lt_pow₀ one_lt_two hp.ne'
  have a1 : Tendsto (fun n : ℕ => E n / E (2 * n)) atTop (𝓝 (2 ^ p)) := by
    have := (h.div h2 hK).mul_const ((2 : ℝ) ^ p)
    rw [div_self hK, one_mul] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    have hN : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
    by_cases hE : E (2 * n) = 0
    · simp [hE]
    · have e : (H / (2 * n : ℕ)) ^ p = (H / n) ^ p / 2 ^ p := by rw [← div_pow]; push_cast; congr 1; field_simp
      simp only [Pi.div_apply]; rw [e]; field_simp
  refine ⟨a1, ?_⟩
  have hn2 := h2.eventually_ne hK
  have := (tendsto_const_nhds (x := (2 : ℝ) ^ p - 1)).div (a1.sub_const 1) (by linarith)
  rw [div_self (by linarith)] at this
  refine this.congr' ?_
  filter_upwards [hn2, a1.eventually (lt_mem_nhds hP)] with n hn hn1
  have hE : E (2 * n) ≠ 0 := fun h0 => hn (by rw [h0, zero_div])
  have h3 : E n / E (2 * n) - 1 ≠ 0 := by linarith
  have h4 : E n - E (2 * n) ≠ 0 := fun h0 => h3 (by rw [sub_eq_zero.mp h0, div_self hE, sub_self])
  have h5 : (2 : ℝ) ^ p - 1 ≠ 0 := by linarith
  simp only [Pi.div_apply]
  rw [div_eq_div_iff h3 (div_ne_zero h4 h5)]; field_simp

/-- pomozno – razpisano trapezno pravilo za 2, 4, 5 in 8 pasov -/
theorem td (h : ℝ) (y : ℕ → ℝ) : Td h y 2 = h * ((y 0 + y 2) / 2 + y 1) ∧ Td h y 4 = h * ((y 0 + y 4) / 2 + (y 1 + y 2 + y 3)) ∧
    Td h y 8 = h * ((y 0 + y 8) / 2 + (y 1 + y 2 + y 3 + y 4 + y 5 + y 6 + y 7)) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Td, Finset.sum_Ico_eq_sum_range, Finset.sum_range_succ]

/-- pomozno – razpisano Simpsonovo pravilo -/
theorem sd (h : ℝ) (y : ℕ → ℝ) : Sd h y 2 = h / 3 * (y 0 + 4 * y 1 + y 2) ∧ Sd h y 4 = h / 3 * (y 0 + 4 * y 1 + 2 * y 2 + 4 * y 3 + y 4) ∧
    Sd h y 8 = h / 3 * (y 0 + 4 * y 1 + 2 * y 2 + 4 * y 3 + 2 * y 4 + 4 * y 5 + 2 * y 6 + 4 * y 7 + y 8) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [Sd, ut, Finset.sum_range_succ]

/-- Odčitki 0, 6, 10, 12, 12 iz uvoda. -/
def zic (i : ℕ) : ℝ := ([0, 6, 10, 12, 12] : List ℝ).getD i 0

/-- Krivulja sile f(x) = 7x − x². -/
noncomputable def zf (x : ℝ) : ℝ := 7 * x - x ^ 2

/-- Mamljiva bližnjica: povprečje odčitkov krat dolžina.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bliznjica
besedilo: »$\frac{0 + 6 + 10 + 12 + 12}{5} \cdot 4 = 32$« -/
theorem bliznjica : ((0 + 6 + 10 + 12 + 12) / 5 * 4 : ℝ) = 32 := by norm_num

/-- Popravek: robna odčitka s polovično težo, to je trapezno pravilo s h = 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#popravek
besedilo: »$1 \cdot \left(\frac{0}{2} + 6 + 10 + 12 + \frac{12}{2}\right) = 34$« -/
theorem popravek : Td 1 zic 4 = 1 * (0 / 2 + 6 + 10 + 12 + 12 / 2) ∧ (1 * (0 / 2 + 6 + 10 + 12 + 12 / 2) : ℝ) = 34 := by
  rw [(td _ _).2.1]; norm_num [zic]

/-- Točke delitve x_i = a + ih: prva je a, zadnja b, razmik je h; vrednosti je n + 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#oznake
besedilo: »Vrednosti je torej $n + 1$.« -/
theorem oznake (a b : ℝ) (n : ℕ) (hn : 0 < n) : a + (0 : ℕ) * ((b - a) / n) = a ∧ a + n * ((b - a) / n) = b ∧ (Finset.range (n + 1)).card = n + 1 := by
  have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  exact ⟨by simp, by field_simp; ring, by simp⟩

example := oznake 0 1 1 one_pos

/-- Ploščina pod premico skozi krajišči pasu širine h.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#ploscina-trapeza
besedilo: »Lik pod premico je trapez s ploščino $h \cdot \frac{y_i + y_{i+1}}{2}$.« -/
theorem trapez (c h y₀ y₁ : ℝ) (hh : h ≠ 0) : ∫ x in c..(c + h), (y₀ + (y₁ - y₀) / h * (x - c)) = h * ((y₀ + y₁) / 2) := by
  rw [show (fun x => y₀ + (y₁ - y₀) / h * (x - c)) = fun x => (y₀ - (y₁ - y₀) / h * c) + (y₁ - y₀) / h * x + 0 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]
  field_simp; ring

example := trapez 0 1 0 1 one_ne_zero

/-- Prava vrednost za krivuljo skozi odčitke.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#zica-integral
besedilo: »$\int_0^4 (7x - x^2)\,dx = \frac{104}{3} \approx 34{,}67$.« -/
theorem zica_integral : (∫ x in (0 : ℝ)..4, zf x) = 104 / 3 ∧ |(104 / 3 : ℝ) - 34.67| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [show zf = fun x => 0 + 7 * x + (-1) * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; rw [zf]; ring, q5]; norm_num

/-- Odčitki ležijo na krivulji.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#zica-tocke
besedilo: »Naših pet odčitkov leži na krivulji $f(x) = 7x - x^2$.« -/
theorem zica_tocke : zf 0 = 0 ∧ zf 1 = 6 ∧ zf 2 = 10 ∧ zf 3 = 12 ∧ zf 4 = 12 := by norm_num [zf]

/-- pomozno – drugi odvod krivulje sile je −2 -/
theorem zf2 (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 4) : iteratedDerivWithin 2 zf (Icc 0 4) x = -2 := by
  have e : zf = fun x => (C 0 + C 7 * X + C (-1) * X ^ 2 : ℝ[X]).eval x := by ext x; simp [zf]; ring
  rw [e, iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc (by norm_num)) (pol_glad _ 2).contDiffAt hx, pol_odv]
  beta_reduce
  rw [pol_vod (by compute_degree), pol2]
  norm_num [Nat.factorial]

/-- pomozno -/
theorem zfg : ContDiffOn ℝ 2 zf (Icc 0 4) := by unfold zf; fun_prop

/-- Trapezi za krivuljo sile: pri n = 2 in n = 4, vrzel 32/(3n²) se ob podvojitvi zmanjša na četrtino.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#zica-stirinka
besedilo: »pri $n = 2$ dobiš $32$, pri $n = 4$ pa $34$. Vrzel med trapezi in krivuljo se ob podvojitvi števila pasov zmanjša na četrtino.« -/
theorem zica_T : T zf 0 4 2 = 32 ∧ T zf 0 4 4 = 34 ∧ (∀ n : ℕ, 0 < n → 104 / 3 - T zf 0 4 n = 32 / (3 * n ^ 2)) ∧
    ∀ n : ℕ, 0 < n → 104 / 3 - T zf 0 4 (2 * n) = (104 / 3 - T zf 0 4 n) / 4 := by
  have h : ∀ n : ℕ, 0 < n → 104 / 3 - T zf 0 4 n = 32 / (3 * n ^ 2) := fun n hn => by
    obtain ⟨ξ, h1, h2⟩ := napaka_T 0 4 (by norm_num) n hn zf zfg
    rw [zica_integral.1, zf2 ξ h1] at h2
    rw [h2]; field_simp; norm_num
  refine ⟨?_, ?_, h, fun n hn => ?_⟩
  · rw [T, (td _ _).1]; norm_num [zf]
  · rw [T, (td _ _).2.1]; norm_num [zf]
  · rw [h n hn, h (2 * n) (by omega)]; push_cast; field_simp; norm_num

example := zica_T.2.2.1 1 one_pos
example := zica_T.2.2.2 1 one_pos

/-- Premisli: pri f'' > 0 je trapezna vrednost prevelika za vsak n.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#premisli-konveksna
besedilo: »Tetiva konveksne krivulje leži nad njo, zato je vsak trapez prevelik.« -/
theorem konveksna (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (h2 : ∀ x ∈ Icc a b, 0 < iteratedDerivWithin 2 f (Icc a b) x) :
    ∀ n : ℕ, 0 < n → ∫ x in a..b, f x < T f a b n := fun n hn => by
  obtain ⟨ξ, h1, e⟩ := napaka_T a b hab n hn f hf
  have h0 : 0 < b - a := sub_pos.mpr hab
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have : 0 < (b - a) / 12 * ((b - a) / n) ^ 2 * iteratedDerivWithin 2 f (Icc a b) ξ := mul_pos (by positivity) (h2 ξ h1)
  linarith

/-- pomozno -/
theorem kv2 (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) : iteratedDerivWithin 2 (fun x : ℝ => x ^ 2) (Icc 0 1) x = 2 := by
  have e : (fun x : ℝ => x ^ 2) = fun x => (C 0 + C 0 * X + C 1 * X ^ 2 : ℝ[X]).eval x := by ext x; simp
  rw [e, iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc one_pos) (pol_glad _ 2).contDiffAt hx, pol_odv]
  beta_reduce
  rw [pol_vod (by compute_degree), pol2]
  norm_num [Nat.factorial]

example := konveksna 0 1 one_pos (fun x => x ^ 2) (by fun_prop) (fun x hx => by rw [kv2 x hx]; norm_num) 1 one_pos

/-- Dokaz, napaka linearne interpolacije na pasu (p je premica skozi krajišči).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#dokaz-linearna-napaka
besedilo: »$$f(x) - p(x) = \frac{1}{2} f''(\xi_x)(x - x_i)(x - x_{i+1})$$« -/
theorem dokaz_formula (a b u w : ℝ) (hab : a < b) (huw : u < w) (hs : Icc u w ⊆ Icc a b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (x : ℝ) (hx : x ∈ Icc u w) :
    ∃ ξ ∈ Icc u w, f x - (f u + (f w - f u) / (w - u) * (x - u)) = 1 / 2 * iteratedDerivWithin 2 f (Icc a b) ξ * (x - u) * (x - w) :=
  lin_tocka hab huw hs hf x hx

example := dokaz_formula 0 1 0 1 one_pos one_pos subset_rfl (fun _ => 0) contDiffOn_const 0 (by norm_num)

/-- Dokaz: predznak in integral zmnožka oklepajev.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#dokaz-zmnozek
besedilo: »Zmnožek oklepajev na pasu ni nikoli pozitiven, njegov integral pa je $-\frac{h^3}{6}$.« -/
theorem dokaz_zmnozek (c h : ℝ) : (∀ x ∈ Icc c (c + h), (x - c) * (x - (c + h)) ≤ 0) ∧ ∫ x in c..(c + h), (x - c) * (x - (c + h)) = -(h ^ 3 / 6) := by
  refine ⟨fun x hx => mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hx.1) (sub_nonpos.mpr hx.2), ?_⟩
  rw [show (fun x => (x - c) * (x - (c + h))) = fun x => c * (c + h) + (-(2 * c + h)) * x + 1 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]; ring

example := (dokaz_zmnozek 0 1).1 0 (by norm_num)

/-- Dokaz: napaka na enem pasu.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#dokaz-en-pas
besedilo: »Napaka $E_i$ na enem pasu zato leži med $-\frac{M h^3}{12}$ in $-\frac{m h^3}{12}$.« -/
theorem dokaz_pas (a b u w : ℝ) (hab : a < b) (huw : u < w) (hs : Icc u w ⊆ Icc a b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (m M : ℝ)
    (hM : ∀ x ∈ Icc a b, m ≤ iteratedDerivWithin 2 f (Icc a b) x ∧ iteratedDerivWithin 2 f (Icc a b) x ≤ M) :
    -(M * (w - u) ^ 3 / 12) ≤ (∫ x in u..w, f x) - (w - u) * ((f u + f w) / 2) ∧ (∫ x in u..w, f x) - (w - u) * ((f u + f w) / 2) ≤ -(m * (w - u) ^ 3 / 12) := by
  obtain ⟨ξ, h1, h2⟩ := en_pas hab huw hs hf
  have h0 : 0 < (w - u) ^ 3 / 12 := by have := sub_pos.mpr huw; positivity
  have h3 := hM ξ (hs h1)
  rw [h2]; constructor <;> nlinarith

example := dokaz_pas 0 1 0 1 one_pos one_pos subset_rfl (fun _ => 0) contDiffOn_const 0 0 (fun x _ => by simp)

/-- Dokaz: skupna napaka vseh n pasov.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#dokaz-skupna-napaka
besedilo: »celotna napaka $E$ leži med $-\frac{(b-a)h^2}{12} M$ in $-\frac{(b-a)h^2}{12} m$.« -/
theorem dokaz_skupaj (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (m M : ℝ)
    (hM : ∀ x ∈ Icc a b, m ≤ iteratedDerivWithin 2 f (Icc a b) x ∧ iteratedDerivWithin 2 f (Icc a b) x ≤ M) :
    -((b - a) * ((b - a) / n) ^ 2 / 12 * M) ≤ (∫ x in a..b, f x) - T f a b n ∧ (∫ x in a..b, f x) - T f a b n ≤ -((b - a) * ((b - a) / n) ^ 2 / 12 * m) := by
  obtain ⟨ξ, h1, h2⟩ := napaka_T a b hab n hn f hf
  have h0 : 0 ≤ (b - a) / 12 * ((b - a) / n) ^ 2 := by have := sub_pos.mpr hab; positivity
  have h3 := hM ξ h1
  rw [h2]; constructor <;> nlinarith

example := dokaz_skupaj 0 1 one_pos 1 one_pos (fun _ => 0) contDiffOn_const 0 0 (fun x _ => by simp)

/-- Preizkus formule za napako na žici.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#zica-preizkus
besedilo: »zato formula napove napako $\frac{4}{12} \cdot 2 = \frac{2}{3}$. Res je $\frac{104}{3} - 34 = \frac{2}{3}$.« -/
theorem zica_preizkus : (∀ x ∈ Icc (0 : ℝ) 4, iteratedDerivWithin 2 zf (Icc 0 4) x = -2) ∧ (-(4 / 12) * 1 ^ 2 * (-2) : ℝ) = 4 / 12 * 2 ∧ (4 / 12 * 2 : ℝ) = 2 / 3 ∧ (104 / 3 - 34 : ℝ) = 2 / 3 :=
  ⟨zf2, by norm_num, by norm_num, by norm_num⟩

example := zica_preizkus.1 0 (by norm_num)

/-- Izpeljava: integral parabole od −h do h.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#parabola-integral
besedilo: »Integral parabole od $-h$ do $h$ je $\frac{2Ah^3}{3} + 2Ch$, saj lihi člen odpade.« -/
theorem parabola_integral (A B C h : ℝ) : (∫ x in (-h)..h, (A * x ^ 2 + B * x + C)) = 2 * A * h ^ 3 / 3 + 2 * C * h ∧ ∫ x in (-h)..h, B * x = 0 := by
  constructor
  · rw [show (fun x => A * x ^ 2 + B * x + C) = fun x => C + B * x + A * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]; ring
  · rw [show (fun x => B * x) = fun x => 0 + B * x + 0 * x ^ 2 + 0 * x ^ 3 + 0 * x ^ 4 by ext x; ring, q5]; ring

/-- Izpeljava: koeficienti parabole skozi tri točke.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#parabola-koeficienti
besedilo: »Iz točk preberemo $C = y_1$ in $y_0 + y_2 = 2Ah^2 + 2C$, torej $2Ah^2 = y_0 - 2y_1 + y_2$.« -/
theorem parabola_koef (A B C h y₀ y₁ y₂ : ℝ) (h0 : A * (-h) ^ 2 + B * (-h) + C = y₀) (h1 : A * 0 ^ 2 + B * 0 + C = y₁) (h2 : A * h ^ 2 + B * h + C = y₂) :
    C = y₁ ∧ y₀ + y₂ = 2 * A * h ^ 2 + 2 * C ∧ 2 * A * h ^ 2 = y₀ - 2 * y₁ + y₂ :=
  ⟨by linarith, by linarith, by linarith⟩

example := parabola_koef 1 0 0 1 1 0 1 (by norm_num) (by norm_num) (by norm_num)

/-- Simpsonovo pravilo za en par pasov.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#simpson-en-par
besedilo: »$$\int_{-h}^{h} p(x)\,dx = \frac{h}{3}(y_0 + 4y_1 + y_2)$$« -/
theorem parabola (A B C h y₀ y₁ y₂ : ℝ) (h0 : A * (-h) ^ 2 + B * (-h) + C = y₀) (h1 : A * 0 ^ 2 + B * 0 + C = y₁) (h2 : A * h ^ 2 + B * h + C = y₂) :
    ∫ x in (-h)..h, (A * x ^ 2 + B * x + C) = h / 3 * (y₀ + 4 * y₁ + y₂) := by
  rw [(parabola_integral A B C h).1, ← h0, ← h1, ← h2]; ring

example := parabola 1 0 0 1 1 0 1 (by norm_num) (by norm_num) (by norm_num)

/-- Simpson za žico je natančen.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#zica-simpson
besedilo: »$$S_4 = \frac{1}{3}(0 + 24 + 20 + 48 + 12) = \frac{104}{3}$$« -/
theorem zica_S : Sn zf 0 4 4 = 1 / 3 * (0 + 24 + 20 + 48 + 12) ∧ (1 / 3 * (0 + 24 + 20 + 48 + 12) : ℝ) = 104 / 3 ∧ Sn zf 0 4 4 = ∫ x in (0 : ℝ)..4, zf x := by
  have h : Sn zf 0 4 4 = 1 / 3 * (0 + 24 + 20 + 48 + 12) := by rw [Sn, (sd _ _).2.1]; norm_num [zf]
  refine ⟨h, by norm_num, by rw [h, zica_integral.1]; norm_num⟩

/-- pomozno -/
theorem pol_konst {a b : ℝ} (hab : a < b) {k : ℕ} {p : ℝ[X]} (hp : p.natDegree < k) {x : ℝ} (hx : x ∈ Icc a b) :
    iteratedDerivWithin k (fun x => p.eval x) (Icc a b) x = 0 := by
  rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc hab) (pol_glad p k).contDiffAt hx, pol_odv]
  beta_reduce
  rw [pol_vod hp.le, coeff_eq_zero_of_natDegree_lt hp, mul_zero]

/-- Simpsonovo pravilo je natančno za polinome do tretje stopnje.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tocnost-simpson
besedilo: »zato je Simpsonovo pravilo natančno za vse polinome do tretje stopnje, čeprav uporablja le parabole.« -/
theorem tocnost_S (p : ℝ[X]) (hp : p.natDegree ≤ 3) (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (he : Even n) :
    Sn (fun x => p.eval x) a b n = ∫ x in a..b, p.eval x := by
  obtain ⟨ξ, h1, h2⟩ := napaka_S a b hab n hn he _ (pol_glad p 4).contDiffOn
  rw [pol_konst hab (by omega) h1, mul_zero] at h2; linarith

example := tocnost_S X (natDegree_X_le.trans (by norm_num)) 0 1 one_pos 2 two_pos even_two

/-- Trapezno pravilo je natančno do prve stopnje, pri x² pa za noben n.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tocnost-trapez
besedilo: »Trapezno pravilo je natančno le do prve stopnje.« -/
theorem tocnost_T : (∀ (p : ℝ[X]), p.natDegree ≤ 1 → ∀ (a b : ℝ), a < b → ∀ n : ℕ, 0 < n → T (fun x => p.eval x) a b n = ∫ x in a..b, p.eval x) ∧
    ∀ n : ℕ, 0 < n → T (fun x => x ^ 2) 0 1 n ≠ ∫ x in (0 : ℝ)..1, x ^ 2 := by
  refine ⟨fun p hp a b hab n hn => ?_, fun n hn => ?_⟩
  · obtain ⟨ξ, h1, h2⟩ := napaka_T a b hab n hn _ (pol_glad p 2).contDiffOn
    rw [pol_konst hab (by omega) h1, mul_zero] at h2; linarith
  · exact (konveksna 0 1 one_pos (fun x => x ^ 2) (by fun_prop) (fun x hx => by rw [kv2 x hx]; norm_num) n hn).ne'

example := tocnost_T.1 X natDegree_X_le 0 1 one_pos 1 one_pos
example := tocnost_T.2 1 one_pos

/-- Razpolovitev koraka: h² se zmanjša 4-krat, h⁴ 16-krat; razmerji napak imata limiti 4 in 16, če limita K oziroma K' ni 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#faktorja-4-in-16
besedilo: »Ko korak razpoloviš, se prva zmanjša približno $4$-krat, druga $16$-krat.« -/
theorem faktorja (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc a b)) (h2 : ∫ x in a..b, iteratedDerivWithin 2 f (Icc a b) x ≠ 0)
    (h4 : ∫ x in a..b, iteratedDerivWithin 4 f (Icc a b) x ≠ 0) :
    Tendsto (fun n : ℕ => ((∫ x in a..b, f x) - T f a b n) / ((∫ x in a..b, f x) - T f a b (2 * n))) atTop (𝓝 4) ∧
    Tendsto (fun m : ℕ => ((∫ x in a..b, f x) - Sn f a b (2 * m)) / ((∫ x in a..b, f x) - Sn f a b (2 * (2 * m)))) atTop (𝓝 16) := by
  have h0 := (sub_pos.mpr hab).ne'
  have t1 := (runge_lim h0 (mul_ne_zero (by norm_num) h2) 2 two_pos (fun n => (∫ x in a..b, f x) - T f a b n) (red_T a b hab f (hf.of_le (by norm_num)))).1
  have t2 := (runge_lim (H := (b - a) / 2) (by simpa using h0) (mul_ne_zero (by norm_num) h4) 4 four_pos (fun n => (∫ x in a..b, f x) - Sn f a b (2 * n))
    ((red_S a b hab f hf).congr fun m => by rw [div_div])).1
  norm_num at t1 t2
  exact ⟨t1, t2⟩

/-- pomozno – odvodi eksponentne funkcije na intervalu -/
theorem expW (k : ℕ) (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) : iteratedDerivWithin k Real.exp (Icc 0 1) x = Real.exp x := by
  rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc one_pos) Real.contDiff_exp.contDiffAt hx, iteratedDeriv_eq_iterate, Real.iter_deriv_exp]

/-- pomozno -/
theorem expI (k : ℕ) : ∫ x in (0 : ℝ)..1, iteratedDerivWithin k Real.exp (Icc 0 1) x ≠ 0 := by
  rw [intervalIntegral.integral_congr (g := Real.exp) fun x hx => expW k x (by rwa [uIcc_of_le zero_le_one] at hx), integral_exp, Real.exp_zero]
  have := Real.add_one_lt_exp one_ne_zero
  intro h; linarith

example := faktorja 0 1 one_pos Real.exp Real.contDiff_exp.contDiffOn (expI 2) (expI 4)

/-- pomozno – q = e^(1/8) -/
theorem q8 : (11331484530667/10^13 : ℝ) < Real.exp (1 / 8) ∧ Real.exp (1 / 8) < 11331484530670/10^13 := by
  have a := emeje (1 / 8) (by norm_num) (by norm_num) 1
  rw [Nat.cast_one, one_mul, pow_one, pow_one] at a
  exact ⟨lt_of_lt_of_le (by norm_num [elo, Finset.sum_range_succ, Nat.factorial]) a.1, a.2.trans_lt (by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial])⟩

/-- pomozno -/
theorem nes (x v d : ℝ) (h : x < 0) (h1 : |(-x - v)| < d) : |(|x| - v)| < d := by rwa [abs_of_neg h]

/-- pomozno – vrednosti e^(i/8) kot potence -/
theorem qpot (i : ℕ) (x : ℝ) (h : x = i * (1 / 8)) : Real.exp x = Real.exp (1 / 8) ^ i := by rw [h, Real.exp_nat_mul]

/-- Tabela napak za ∫₀¹eˣdx, n = 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-exp-2
besedilo: »| 2 | $3{,}6 \cdot 10^{-2}$ | $5{,}8 \cdot 10^{-4}$ |« -/
theorem tabela_2 : |(|(∫ x in (0 : ℝ)..1, Real.exp x) - T Real.exp 0 1 2| - 0.036)| < 0.0005 ∧
    |(|(∫ x in (0 : ℝ)..1, Real.exp x) - Sn Real.exp 0 1 2| - 0.00058)| < 0.000005 := by
  have hI : ∫ x in (0 : ℝ)..1, Real.exp x = Real.exp (1 / 8) ^ 8 - 1 := by rw [integral_exp, Real.exp_zero, qpot 8 1 (by norm_num)]
  have hT := (td ((1 - 0) / (2 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (2 : ℕ))))).1
  have hS := (sd ((1 - 0) / (2 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (2 : ℕ))))).1
  have e0 : Real.exp (0 + (0 : ℕ) * ((1 - 0) / (2 : ℕ))) = 1 := by simp
  have e1 : Real.exp (0 + (1 : ℕ) * ((1 - 0) / (2 : ℕ))) = Real.exp (1 / 8) ^ 4 := qpot 4 _ (by norm_num)
  have e2 : Real.exp (0 + (2 : ℕ) * ((1 - 0) / (2 : ℕ))) = Real.exp (1 / 8) ^ 8 := qpot 8 _ (by norm_num)
  simp only [e0, e1, e2] at hT hS
  rw [T, Sn, hI, hT, hS]
  obtain ⟨a, b⟩ := q8
  have hq : 0 < Real.exp (1 / 8) := Real.exp_pos _
  generalize Real.exp (1 / 8) = q at *
  have a2 : (128402541667/10^11 : ℝ) < q ^ 2 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b2 : q ^ 2 < (128402541670/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a3 : (145499141460/10^11 : ℝ) < q ^ 3 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b3 : q ^ 3 < (145499141463/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a4 : (164872127069/10^11 : ℝ) < q ^ 4 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b4 : q ^ 4 < (164872127072/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a5 : (186824595742/10^11 : ℝ) < q ^ 5 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b5 : q ^ 5 < (186824595745/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a6 : (211700001660/10^11 : ℝ) < q ^ 6 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b6 : q ^ 6 < (211700001663/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a7 : (239887529395/10^11 : ℝ) < q ^ 7 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b7 : q ^ 7 < (239887529398/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a8 : (271828182844/10^11 : ℝ) < q ^ 8 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b8 : q ^ 8 < (271828182847/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  norm_num at a b a2 a3 a4 a5 a6 a7 a8 b2 b3 b4 b5 b6 b7 b8
  push_cast
  refine ⟨nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith), nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith)⟩

/-- Tabela napak za ∫₀¹eˣdx, n = 4.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-exp-4
besedilo: »| 4 | $8{,}9 \cdot 10^{-3}$ | $3{,}7 \cdot 10^{-5}$ |« -/
theorem tabela_4 : |(|(∫ x in (0 : ℝ)..1, Real.exp x) - T Real.exp 0 1 4| - 0.0089)| < 0.00005 ∧
    |(|(∫ x in (0 : ℝ)..1, Real.exp x) - Sn Real.exp 0 1 4| - 0.000037)| < 0.0000005 := by
  have hI : ∫ x in (0 : ℝ)..1, Real.exp x = Real.exp (1 / 8) ^ 8 - 1 := by rw [integral_exp, Real.exp_zero, qpot 8 1 (by norm_num)]
  have hT := (td ((1 - 0) / (4 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (4 : ℕ))))).2.1
  have hS := (sd ((1 - 0) / (4 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (4 : ℕ))))).2.1
  have e0 : Real.exp (0 + (0 : ℕ) * ((1 - 0) / (4 : ℕ))) = 1 := by simp
  have e1 : Real.exp (0 + (1 : ℕ) * ((1 - 0) / (4 : ℕ))) = Real.exp (1 / 8) ^ 2 := qpot 2 _ (by norm_num)
  have e2 : Real.exp (0 + (2 : ℕ) * ((1 - 0) / (4 : ℕ))) = Real.exp (1 / 8) ^ 4 := qpot 4 _ (by norm_num)
  have e3 : Real.exp (0 + (3 : ℕ) * ((1 - 0) / (4 : ℕ))) = Real.exp (1 / 8) ^ 6 := qpot 6 _ (by norm_num)
  have e4 : Real.exp (0 + (4 : ℕ) * ((1 - 0) / (4 : ℕ))) = Real.exp (1 / 8) ^ 8 := qpot 8 _ (by norm_num)
  simp only [e0, e1, e2, e3, e4] at hT hS
  rw [T, Sn, hI, hT, hS]
  obtain ⟨a, b⟩ := q8
  have hq : 0 < Real.exp (1 / 8) := Real.exp_pos _
  generalize Real.exp (1 / 8) = q at *
  have a2 : (128402541667/10^11 : ℝ) < q ^ 2 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b2 : q ^ 2 < (128402541670/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a3 : (145499141460/10^11 : ℝ) < q ^ 3 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b3 : q ^ 3 < (145499141463/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a4 : (164872127069/10^11 : ℝ) < q ^ 4 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b4 : q ^ 4 < (164872127072/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a5 : (186824595742/10^11 : ℝ) < q ^ 5 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b5 : q ^ 5 < (186824595745/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a6 : (211700001660/10^11 : ℝ) < q ^ 6 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b6 : q ^ 6 < (211700001663/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a7 : (239887529395/10^11 : ℝ) < q ^ 7 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b7 : q ^ 7 < (239887529398/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a8 : (271828182844/10^11 : ℝ) < q ^ 8 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b8 : q ^ 8 < (271828182847/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  norm_num at a b a2 a3 a4 a5 a6 a7 a8 b2 b3 b4 b5 b6 b7 b8
  push_cast
  refine ⟨nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith), nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith)⟩

/-- Tabela napak za ∫₀¹eˣdx, n = 8.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-exp-8
besedilo: »| 8 | $2{,}2 \cdot 10^{-3}$ | $2{,}3 \cdot 10^{-6}$ |« -/
theorem tabela_8 : |(|(∫ x in (0 : ℝ)..1, Real.exp x) - T Real.exp 0 1 8| - 0.0022)| < 0.00005 ∧
    |(|(∫ x in (0 : ℝ)..1, Real.exp x) - Sn Real.exp 0 1 8| - 0.0000023)| < 0.00000005 := by
  have hI : ∫ x in (0 : ℝ)..1, Real.exp x = Real.exp (1 / 8) ^ 8 - 1 := by rw [integral_exp, Real.exp_zero, qpot 8 1 (by norm_num)]
  have hT := (td ((1 - 0) / (8 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (8 : ℕ))))).2.2
  have hS := (sd ((1 - 0) / (8 : ℕ)) (fun i : ℕ => Real.exp (0 + i * ((1 - 0) / (8 : ℕ))))).2.2
  have e0 : Real.exp (0 + (0 : ℕ) * ((1 - 0) / (8 : ℕ))) = 1 := by simp
  have e1 : Real.exp (0 + (1 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 1 := qpot 1 _ (by norm_num)
  have e2 : Real.exp (0 + (2 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 2 := qpot 2 _ (by norm_num)
  have e3 : Real.exp (0 + (3 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 3 := qpot 3 _ (by norm_num)
  have e4 : Real.exp (0 + (4 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 4 := qpot 4 _ (by norm_num)
  have e5 : Real.exp (0 + (5 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 5 := qpot 5 _ (by norm_num)
  have e6 : Real.exp (0 + (6 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 6 := qpot 6 _ (by norm_num)
  have e7 : Real.exp (0 + (7 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 7 := qpot 7 _ (by norm_num)
  have e8 : Real.exp (0 + (8 : ℕ) * ((1 - 0) / (8 : ℕ))) = Real.exp (1 / 8) ^ 8 := qpot 8 _ (by norm_num)
  simp only [e0, e1, e2, e3, e4, e5, e6, e7, e8] at hT hS
  rw [T, Sn, hI, hT, hS]
  obtain ⟨a, b⟩ := q8
  have hq : 0 < Real.exp (1 / 8) := Real.exp_pos _
  generalize Real.exp (1 / 8) = q at *
  have a2 : (128402541667/10^11 : ℝ) < q ^ 2 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b2 : q ^ 2 < (128402541670/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a3 : (145499141460/10^11 : ℝ) < q ^ 3 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b3 : q ^ 3 < (145499141463/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a4 : (164872127069/10^11 : ℝ) < q ^ 4 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b4 : q ^ 4 < (164872127072/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a5 : (186824595742/10^11 : ℝ) < q ^ 5 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b5 : q ^ 5 < (186824595745/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a6 : (211700001660/10^11 : ℝ) < q ^ 6 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b6 : q ^ 6 < (211700001663/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a7 : (239887529395/10^11 : ℝ) < q ^ 7 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b7 : q ^ 7 < (239887529398/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  have a8 : (271828182844/10^11 : ℝ) < q ^ 8 := lt_trans (by norm_num) (pow_lt_pow_left₀ a (by norm_num) (by norm_num))
  have b8 : q ^ 8 < (271828182847/10^11 : ℝ) := (pow_lt_pow_left₀ b hq.le (by norm_num)).trans (by norm_num)
  norm_num at a b a2 a3 a4 a5 a6 a7 a8 b2 b3 b4 b5 b6 b7 b8
  push_cast
  refine ⟨nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith), nes _ _ _ (by linarith) (by rw [abs_lt]; constructor <;> linarith)⟩

/-- Integral eksponentne funkcije.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#integral-exp
besedilo: »$\int_0^1 e^x\,dx = e - 1$« -/
theorem exp_int : ∫ x in (0 : ℝ)..1, Real.exp x = Real.exp 1 - 1 := by rw [integral_exp, Real.exp_zero]

/-- Premisli: šest odčitkov je pet pasov, liho število; na prvih štirih Simpson, na zadnjem trapez da natančno vrednost pri premici.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#premisli-sest-odcitkov
besedilo: »Šest odčitkov pomeni pet pasov, liho število, pasov pa ne moreš razdeliti v pare.« -/
theorem sest : 6 - 1 = 5 ∧ Odd 5 ∧ ¬ ∃ m : ℕ, 5 = 2 * m := ⟨rfl, by decide, by omega⟩

/-- Rungejeva ocena: s polovičnim korakom ostane četrtina napake.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#runge-cetrtina
besedilo: »$I - T_{2n} \approx K \frac{h^2}{4}$, torej četrtina prve napake.« -/
theorem cetrtina (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) :
    Tendsto (fun n : ℕ => ((∫ x in a..b, f x) - T f a b (2 * n)) / (((b - a) / n) ^ 2 / 4)) atTop (𝓝 (-(1 / 12) * ∫ x in a..b, iteratedDerivWithin 2 f (Icc a b) x)) := by
  refine ((red_T a b hab f hf).comp (tendsto_id.const_mul_atTop' two_pos)).congr fun n => ?_
  simp only [Function.comp, id]; push_cast; congr 1; ring

example := cetrtina 0 1 one_pos (fun _ => 0) contDiffOn_const

/-- Rungejeva ocena: odštevanje enačb, če približka veljata natanko; (3/4)Kh² je trikratnik napake Kh²/4.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#runge-odstevanje
besedilo: »Ko enačbi odštejemo, dobimo $T_{2n} - T_n \approx \frac{3}{4} K h^2$. To je trikratnik napake, ki je še ostala v $T_{2n}$.« -/
theorem odstej (I T₁ T₂ K h : ℝ) (h1 : I - T₁ = K * h ^ 2) (h2 : I - T₂ = K * (h ^ 2 / 4)) : T₂ - T₁ = 3 / 4 * (K * h ^ 2) ∧ T₂ - T₁ = 3 * (I - T₂) ∧ I - T₂ = (T₂ - T₁) / 3 :=
  ⟨by linarith, by linarith, by linarith⟩

example := odstej 4 0 3 1 2 (by norm_num) (by norm_num)

/-- Rungejeva ocena: razmerje prave napake in ocene gre proti 1, če ∫f'' ≠ 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#rungejeva-ocena
besedilo: »$$I - T_{2n} \approx \frac{T_{2n} - T_n}{3}$$« -/
theorem runge_T (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (h2 : ∫ x in a..b, iteratedDerivWithin 2 f (Icc a b) x ≠ 0) :
    Tendsto (fun n : ℕ => ((∫ x in a..b, f x) - T f a b (2 * n)) / ((T f a b (2 * n) - T f a b n) / 3)) atTop (𝓝 1) := by
  have := (runge_lim (sub_pos.mpr hab).ne' (mul_ne_zero (by norm_num) h2) 2 two_pos (fun n => (∫ x in a..b, f x) - T f a b n) (red_T a b hab f hf)).2
  refine this.congr fun n => ?_
  norm_num

example := runge_T 0 1 one_pos Real.exp Real.contDiff_exp.contDiffOn (expI 2)

/-- Rungejeva ocena za Simpsonovo pravilo (pasov je 2m in 4m), če ∫f⁗ ≠ 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#rungejeva-ocena-simpson
besedilo: »$$I - S_{2n} \approx \frac{S_{2n} - S_n}{15}$$« -/
theorem runge_S (a b : ℝ) (hab : a < b) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc a b)) (h4 : ∫ x in a..b, iteratedDerivWithin 4 f (Icc a b) x ≠ 0) :
    Tendsto (fun m : ℕ => ((∫ x in a..b, f x) - Sn f a b (2 * (2 * m))) / ((Sn f a b (2 * (2 * m)) - Sn f a b (2 * m)) / 15)) atTop (𝓝 1) := by
  have h0 := (sub_pos.mpr hab).ne'
  have := (runge_lim (H := (b - a) / 2) (by simpa using h0) (mul_ne_zero (by norm_num) h4) 4 four_pos (fun n => (∫ x in a..b, f x) - Sn f a b (2 * n))
    ((red_S a b hab f hf).congr fun m => by rw [div_div])).2
  refine this.congr fun n => ?_
  norm_num

example := runge_S 0 1 one_pos Real.exp Real.contDiff_exp.contDiffOn (expI 4)

/-- Richardsonova ekstrapolacija trapeznega pravila je Simpsonovo pravilo; enaka je T₂ₙ + (T₂ₙ − Tₙ)/3.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#richardson
besedilo: »$$S_{2n} = \frac{4T_{2n} - T_n}{3}$$« -/
theorem richardson (f : ℝ → ℝ) (a b : ℝ) (n : ℕ) (hn : 0 < n) : Sn f a b (2 * n) = (4 * T f a b (2 * n) - T f a b n) / 3 ∧
    T f a b (2 * n) + (T f a b (2 * n) - T f a b n) / 3 = (4 * T f a b (2 * n) - T f a b n) / 3 := by
  refine ⟨?_, by ring⟩
  have hN : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  set h := (b - a) / ((2 * n : ℕ) : ℝ) with hh
  have hH : (b - a) / n = 2 * h := by rw [hh]; push_cast; field_simp
  have hS : Sn f a b (2 * n) = _ := (simpsonovo h (fun i => f (a + i * h)) n hn).symm
  have h1 : T f a b (2 * n) = _ := (trapezno h (fun i => f (a + i * h)) (2 * n) (by omega)).symm
  have h2 : T f a b n = _ := (trapezno ((b - a) / n) (fun i => f (a + i * ((b - a) / n))) n hn).symm
  have h3 : ∀ (g : ℕ → ℝ) (m : ℕ), ∑ i ∈ Finset.range (2 * m), g i = ∑ j ∈ Finset.range m, (g (2 * j) + g (2 * j + 1)) := fun g m => by
    induction m with
    | zero => simp
    | succ m ih => rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ, ih, Finset.sum_range_succ]; ring
  rw [hS, h1, h2, h3, Finset.mul_sum, ← Finset.sum_sub_distrib, Finset.sum_div]
  refine Finset.sum_congr rfl fun j _ => ?_
  have k1 : a + (j : ℝ) * ((b - a) / n) = a + (2 * j : ℕ) * h := by rw [hH]; push_cast; ring
  have k2 : a + ((j + 1 : ℕ) : ℝ) * ((b - a) / n) = a + (2 * j + 2 : ℕ) * h := by rw [hH]; push_cast; ring
  simp only [k1, k2]
  rw [hH, show 2 * j + 1 + 1 = 2 * j + 2 by ring]; ring

example := richardson (fun x => x) 0 1 1 one_pos

/-- Odčitki moči iz primera 1. -/
def moc (i : ℕ) : ℝ := ([1.2, 2.0, 3.6, 2.8, 1.6] : List ℝ).getD i 0

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-1-robna
besedilo: »$\frac{1{,}2 + 1{,}6}{2} = 1{,}4$« -/
theorem p1_robna : ((1.2 + 1.6) / 2 : ℝ) = 1.4 := by norm_num

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-1-notranji
besedilo: »Notranji odčitki: $2{,}0 + 3{,}6 + 2{,}8 = 8{,}4$.« -/
theorem p1_notranji : (2.0 + 3.6 + 2.8 : ℝ) = 8.4 := by norm_num

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-1-t4
besedilo: »$T_4 = 0{,}5 \cdot (1{,}4 + 8{,}4) = 4{,}9$.« -/
theorem p1_T : Td 0.5 moc 4 = 0.5 * (1.4 + 8.4) ∧ (0.5 * (1.4 + 8.4) : ℝ) = 4.9 := by rw [(td _ _).2.1]; norm_num [moc]

/-- Primer 1, korak 4.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-1-povprecna
besedilo: »Povprečna moč je energija, deljena s časom: $\frac{4{,}9}{2} = 2{,}45$.« -/
theorem p1_povprecna : (4.9 / 2 : ℝ) = 2.45 := by norm_num

/-- Funkcija iz primera 2. -/
noncomputable def gau (z : ℝ) : ℝ := Real.exp (-z ^ 2 / 2)

/-- pomozno – p = e^(−1/32) -/
theorem p32 : (9692332344762/10^13 : ℝ) < Real.exp (-(1 / 32)) ∧ Real.exp (-(1 / 32)) < 9692332344765/10^13 := by
  have a := emeje (1 / 32) (by norm_num) (by norm_num) 1
  rw [Nat.cast_one, one_mul, pow_one, pow_one] at a
  have h0 := Real.exp_pos (1 / 32)
  rw [Real.exp_neg, ← one_div, lt_div_iff₀ h0, div_lt_iff₀ h0]
  have h1 := lt_of_lt_of_le (show (1.0315752 : ℝ) < _ by norm_num [elo, Finset.sum_range_succ, Nat.factorial]) a.1
  constructor
  · calc _ ≤ (9692332344762/10^13 : ℝ) * ehi (1 / 32) := by gcongr; exact a.2
      _ < 1 := by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]
  · calc (1 : ℝ) < 9692332344765/10^13 * elo (1 / 32) := by norm_num [elo, Finset.sum_range_succ, Nat.factorial]
      _ ≤ _ := by gcongr; exact a.1

/-- pomozno -/
theorem gp (i : ℕ) (z : ℝ) (h : z ^ 2 / 2 = i * (1 / 32)) : gau z = Real.exp (-(1 / 32)) ^ i := by
  rw [gau, ← Real.exp_nat_mul]; congr 1; linarith

/-- pomozno -/
theorem gvr : gau 0 = 1 ∧ (0.96923323 < gau 0.25 ∧ gau 0.25 < 0.96923324) ∧ (0.88249690 < gau 0.5 ∧ gau 0.5 < 0.88249691) ∧ (0.75483960 < gau 0.75 ∧ gau 0.75 < 0.75483961) ∧
    (0.60653065 < gau 1 ∧ gau 1 < 0.60653066) := by
  rw [gp 0 0 (by norm_num), gp 1 0.25 (by norm_num), gp 4 0.5 (by norm_num), gp 9 0.75 (by norm_num), gp 16 1 (by norm_num)]
  obtain ⟨pl, pu⟩ := p32
  have p0 := Real.exp_pos (-(1 / 32))
  generalize Real.exp (-(1 / 32)) = p at *
  have a4 : (88249690257/10^11 : ℝ) < p ^ 4 := lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) (by norm_num))
  have b4 : p ^ 4 < (88249690260/10^11 : ℝ) := (pow_lt_pow_left₀ pu p0.le (by norm_num)).trans (by norm_num)
  have a9 : (75483960197/10^11 : ℝ) < p ^ 9 := lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) (by norm_num))
  have b9 : p ^ 9 < (75483960200/10^11 : ℝ) := (pow_lt_pow_left₀ pu p0.le (by norm_num)).trans (by norm_num)
  have a16 : (60653065970/10^11 : ℝ) < p ^ 16 := lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) (by norm_num))
  have b16 : p ^ 16 < (60653065973/10^11 : ℝ) := (pow_lt_pow_left₀ pu p0.le (by norm_num)).trans (by norm_num)
  norm_num at pl pu a4 a9 a16 b4 b9 b16 ⊢
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-korak
besedilo: »Korak: $h = \frac{1 - 0}{4} = 0{,}25$.« -/
theorem p2_korak : ((1 - 0) / 4 : ℝ) = 0.25 := by norm_num

/-- Primer 2, korak 2: vrednosti funkcije.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-vrednosti
besedilo: »so $1$; $0{,}969233$; $0{,}882497$; $0{,}754840$; $0{,}606531$.« -/
theorem p2_vrednosti : gau 0 = 1 ∧ |gau 0.25 - 0.969233| < 0.0000005 ∧ |gau 0.5 - 0.882497| < 0.0000005 ∧ |gau 0.75 - 0.754840| < 0.0000005 ∧ |gau 1 - 0.606531| < 0.0000005 := by
  obtain ⟨h0, ⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩, d1, d2⟩ := gvr
  simp only [abs_lt]
  refine ⟨h0, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-- Primer 2, korak 3.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-lihi
besedilo: »$$4 \cdot (0{,}969233 + 0{,}754840) = 6{,}896292$$« -/
theorem p2_lihi : (4 * (0.969233 + 0.754840) : ℝ) = 6.896292 := by norm_num

/-- Primer 2, korak 3, sodi notranji indeks.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-sodi
besedilo: »Sodi notranji indeks: $2 \cdot 0{,}882497 = 1{,}764994$.« -/
theorem p2_sodi : (2 * 0.882497 : ℝ) = 1.764994 := by norm_num

/-- Primer 2, korak 4.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-vsota
besedilo: »$$6{,}896292 + 1{,}764994 + 1 + 0{,}606531 = 10{,}267817$$« -/
theorem p2_vsota : (6.896292 + 1.764994 + 1 + 0.606531 : ℝ) = 10.267817 := by norm_num

/-- Primer 2, korak 4: S₄ iz zaokroženih in iz točnih vrednosti.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-s4
besedilo: »Sledi $S_4 = \frac{0{,}25}{3} \cdot 10{,}267817 \approx 0{,}855651$.« -/
theorem p2_S : |(0.25 / 3 * 10.267817 : ℝ) - 0.855651| < 0.0000005 ∧ |Sn gau 0 1 4 - 0.855651| < 0.0000005 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  obtain ⟨h0, ⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩, d1, d2⟩ := gvr
  have h := (sd ((1 - 0) / (4 : ℕ)) (fun i : ℕ => gau (0 + i * ((1 - 0) / (4 : ℕ))))).2.1
  rw [Sn, h, show (0 : ℝ) + (0 : ℕ) * ((1 - 0) / (4 : ℕ)) = 0 by norm_num, show (0 : ℝ) + (1 : ℕ) * ((1 - 0) / (4 : ℕ)) = 0.25 by norm_num,
    show (0 : ℝ) + (2 : ℕ) * ((1 - 0) / (4 : ℕ)) = 0.5 by norm_num, show (0 : ℝ) + (3 : ℕ) * ((1 - 0) / (4 : ℕ)) = 0.75 by norm_num,
    show (0 : ℝ) + (4 : ℕ) * ((1 - 0) / (4 : ℕ)) = 1 by norm_num, h0]
  push_cast
  rw [abs_lt]; constructor <;> linarith

/-- pomozno – faktor pred integralom -/
theorem fak : 0.3989422 < 1 / √(2 * π) ∧ 1 / √(2 * π) < 0.3989424 := by
  have h0 : 0 < √(2 * π) := Real.sqrt_pos.mpr (by positivity)
  have a : 2.506628 < √(2 * π) := Real.lt_sqrt_of_sq_lt (by linarith [Real.pi_gt_d6])
  have b : √(2 * π) < 2.5066285 := (Real.sqrt_lt' (by norm_num)).mpr (by linarith [Real.pi_lt_d6])
  rw [lt_div_iff₀ h0, div_lt_iff₀ h0]; constructor <;> linarith

/-- Primer 2, korak 5: množenje s faktorjem.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-p
besedilo: »Pomnožimo s faktorjem pred integralom $0{,}398942$: $P \approx 0{,}34136$.« -/
theorem p2_P : |1 / √(2 * π) - 0.398942| < 0.0000005 ∧ |(0.398942 * 0.855651 : ℝ) - 0.34136| < 0.000005 ∧ |1 / √(2 * π) * Sn gau 0 1 4 - 0.34136| < 0.000005 := by
  have a := abs_lt.mp p2_S.2
  have f := fak
  have h1 : 0.3989422 * 0.8556505 < 1 / √(2 * π) * Sn gau 0 1 4 := mul_lt_mul'' f.1 (by linarith) (by norm_num) (by norm_num)
  have h2 : 1 / √(2 * π) * Sn gau 0 1 4 < 0.3989424 * 0.8556515 := mul_lt_mul'' f.2 (by linarith) (by linarith) (by linarith)
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 2, odgovor: točna vrednost integrala in velikost napake.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-2-tocna
besedilo: »Točna vrednost je $0{,}341345$, zato se motimo šele na peti decimalki.« -/
theorem p2_tocna : |1 / √(2 * π) * (∫ z in (0 : ℝ)..1, Real.exp (-z ^ 2 / 2)) - 0.341345| < 0.0000005 ∧ |(0.34136 - 0.341345 : ℝ)| < 0.00005 ∧ |(0.34136 : ℝ) - 0.341| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  let s : ℝ → ℝ := fun z => ∑ m ∈ Finset.range 8, (-1 / 2) ^ m / m ! * z ^ (2 * m)
  have hs : ∫ z in (0 : ℝ)..1, s z = ∑ m ∈ Finset.range 8, (-1 / 2) ^ m / m ! * (1 / (2 * m + 1 : ℝ)) := by
    rw [intervalIntegral.integral_finsetSum fun i _ => Continuous.intervalIntegrable (by fun_prop) _ _]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [intervalIntegral.integral_const_mul, integral_pow]; simp
  have hd : |(∫ z in (0 : ℝ)..1, Real.exp (-z ^ 2 / 2)) - ∫ z in (0 : ℝ)..1, s z| ≤ 0.00000012 := by
    rw [← intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by simp only [s]; fun_prop) _ _)]
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0 : ℝ)) (b := 1) (f := fun z => Real.exp (-z ^ 2 / 2) - s z) (C := 0.00000012) fun z hz => by
      rw [uIoc_of_le zero_le_one] at hz
      have hz2 : z ^ 2 ≤ 1 := pow_le_one₀ hz.1.le hz.2
      have hab : |(-z ^ 2 / 2)| ≤ 1 / 2 := by rw [abs_le]; constructor <;> nlinarith [sq_nonneg z]
      have e := Real.exp_bound (x := -z ^ 2 / 2) (hab.trans (by norm_num)) (n := 8) (by norm_num)
      have hs' : s z = ∑ m ∈ Finset.range 8, (-z ^ 2 / 2) ^ m / m ! := Finset.sum_congr rfl fun m _ => by
        rw [show -z ^ 2 / 2 = -1 / 2 * z ^ 2 by ring, mul_pow, ← pow_mul]; ring
      rw [Real.norm_eq_abs, hs']
      refine e.trans ?_
      calc _ ≤ (1 / 2 : ℝ) ^ 8 * ((Nat.succ 8 : ℕ) / ((8 ! : ℕ) * (8 : ℕ))) := by gcongr
        _ ≤ _ := by norm_num [Nat.factorial]
    simpa using this
  rw [hs] at hd
  norm_num [Finset.sum_range_succ, Nat.factorial] at hd
  have hd := abs_le.mp hd
  have f := fak
  set J := ∫ z in (0 : ℝ)..1, Real.exp (-z ^ 2 / 2)
  have j1 : 0.8556242 < J := by linarith [hd.1]
  have j2 : J < 0.8556246 := by linarith [hd.2]
  have h1 : 0.3989422 * 0.8556242 < 1 / √(2 * π) * J := mul_lt_mul'' f.1 j1 (by norm_num) (by norm_num)
  have h2 : 1 / √(2 * π) * J < 0.3989424 * 0.8556246 := mul_lt_mul'' f.2 j2 (by linarith) (by linarith)
  rw [abs_lt]; constructor <;> linarith

/-- Funkcija 1/(1 + u) iz primera 3. -/
noncomputable def pal (u : ℝ) : ℝ := (1 + u)⁻¹

/-- pomozno -/
theorem pal_odv (k : ℕ) (u : ℝ) : iteratedDeriv k pal u = (-1 : ℝ) ^ k * (k ! : ℝ) * (1 + u) ^ (-1 - k : ℤ) := by
  have h := congrFun (iteratedDeriv_comp_const_add k (fun x : ℝ => x⁻¹) 1) u
  rw [show pal = fun u => (1 + u)⁻¹ from rfl, h, iteratedDeriv_eq_iterate]
  exact congrFun (iter_deriv_inv' (𝕜 := ℝ) k) (1 + u)

/-- pomozno -/
theorem pal_gl (k : ℕ) : ContDiffOn ℝ k pal (Icc 0 1) := by
  unfold pal
  exact (contDiffOn_const.add contDiffOn_id).inv fun x hx => by have := hx.1; simp only [id]; positivity

/-- pomozno -/
theorem palW (k : ℕ) (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1) : iteratedDerivWithin k pal (Icc 0 1) u = iteratedDeriv k pal u := by
  have h : ContDiffAt ℝ k pal u := by unfold pal; exact (contDiffAt_const.add contDiffAt_id).inv (by have := hu.1; simp only [id]; positivity)
  exact iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc one_pos) h hu

/-- Primer 3, korak 1: zamenjava u = x/L.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-zamenjava
besedilo: »$\Delta L = \frac{FL}{E A_0} \int_0^1 \frac{du}{1+u}$.« -/
theorem p3_u (F E A₀ L : ℝ) (hL : L ≠ 0) : ∫ x in (0 : ℝ)..L, F / (E * (A₀ * (1 + x / L))) = F * L / (E * A₀) * ∫ u in (0 : ℝ)..1, 1 / (1 + u) := by
  have h := intervalIntegral.integral_comp_div (a := 0) (b := L) (fun u => F / (E * (A₀ * (1 + u)))) hL
  rw [h, zero_div, div_self hL, smul_eq_mul, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun u _ => ?_
  simp only [div_eq_mul_inv, mul_inv]; ring

example := p3_u 1 1 1 1 one_ne_zero

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-faktor
besedilo: »$\frac{4 \cdot 10^4 \cdot 1}{2 \cdot 10^{11} \cdot 2 \cdot 10^{-4}} = 10^{-3}$ (m), torej $1\,\mathrm{mm}$.« -/
theorem p3_faktor : (4 * 10 ^ 4 * 1 / (2 * 10 ^ 11 * (2 * 10⁻¹ ^ 4)) : ℝ) = 10⁻¹ ^ 3 ∧ (10⁻¹ ^ 3 * 1000 : ℝ) = 1 := by norm_num

/-- Primer 3, korak 3: odvoda.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-odvoda
besedilo: »$f''(u) = \frac{2}{(1+u)^3}$ in $f^{(4)}(u) = \frac{24}{(1+u)^5}$.« -/
theorem p3_odvoda (u : ℝ) : iteratedDeriv 2 pal u = 2 / (1 + u) ^ 3 ∧ iteratedDeriv 4 pal u = 24 / (1 + u) ^ 5 := by
  rw [pal_odv, pal_odv]
  constructor <;> norm_num [Nat.factorial, zpow_neg, div_eq_mul_inv]

/-- Primer 3, korak 3: odvoda na [0; 1] padata, največji vrednosti pri u = 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-meji
besedilo: »Oba na $[0;\ 1]$ padata, zato največjo vrednost dosežeta pri $u = 0$: $M_2 = 2$, $M_4 = 24$.« -/
theorem p3_M : (StrictAntiOn (fun u : ℝ => 2 / (1 + u) ^ 3) (Icc 0 1) ∧ StrictAntiOn (fun u : ℝ => 24 / (1 + u) ^ 5) (Icc 0 1)) ∧
    ((2 / (1 + 0) ^ 3 : ℝ) = 2 ∧ (24 / (1 + 0) ^ 5 : ℝ) = 24) ∧
    (∀ u ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 2 pal (Icc 0 1) u| ≤ 2) ∧ ∀ u ∈ Icc (0 : ℝ) 1, |iteratedDerivWithin 4 pal (Icc 0 1) u| ≤ 24 := by
  refine ⟨⟨fun x hx y _ hxy => ?_, fun x hx y _ hxy => ?_⟩, by norm_num, fun u hu => ?_, fun u hu => ?_⟩
  · have := hx.1; simp only; gcongr
  · have := hx.1; simp only; gcongr
  · have h0 : 1 ≤ 1 + u := by linarith [hu.1]
    rw [palW 2 u hu, (p3_odvoda u).1, abs_of_pos (by positivity)]
    exact div_le_self (by norm_num) (one_le_pow₀ h0)
  · have h0 : 1 ≤ 1 + u := by linarith [hu.1]
    rw [palW 4 u hu, (p3_odvoda u).2, abs_of_pos (by positivity)]
    exact div_le_self (by norm_num) (one_le_pow₀ h0)

example := p3_M.2.2.1 0 (by norm_num)
example := p3_M.2.2.2 0 (by norm_num)

/-- Primer 3, korak 4: ocena zadošča natanko za n ≥ 41.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-trapezno
besedilo: »$\frac{2}{12 n^2} \le 10^{-4}$ da $n^2 \ge 1666{,}7$, torej $n \ge 40{,}8$. Vzamemo $n = 41$.« -/
theorem p3_trapezno (n : ℕ) (hn : 0 < n) : ((2 / (12 * n ^ 2) : ℝ) ≤ 10⁻¹ ^ 4 ↔ (5000 / 3 : ℝ) ≤ n ^ 2) ∧ ((2 / (12 * n ^ 2) : ℝ) ≤ 10⁻¹ ^ 4 ↔ 41 ≤ n) ∧
    |(5000 / 3 : ℝ) - 1666.7| < 0.05 ∧ |√(5000 / 3) - 40.8| < 0.05 := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have e : ((2 / (12 * n ^ 2) : ℝ) ≤ 10⁻¹ ^ 4) ↔ (5000 / 3 : ℝ) ≤ n ^ 2 := by
    rw [div_le_iff₀ (by positivity)]; constructor <;> intro h <;> norm_num at * <;> linarith
  refine ⟨e, e.trans ⟨fun h => ?_, fun h => ?_⟩, by norm_num [abs_lt], ?_⟩
  · by_contra hc
    have : (n : ℝ) ≤ 40 := by exact_mod_cast (by omega : n ≤ 40)
    nlinarith
  · have : (41 : ℝ) ≤ n := by exact_mod_cast h
    nlinarith
  · have a : 40.75 < √(5000 / 3) := Real.lt_sqrt_of_sq_lt (by norm_num)
    have b : √(5000 / 3) < 40.85 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := p3_trapezno 1 one_pos

/-- Primer 3, korak 5: med sodimi n ocena zadošča natanko za n ≥ 8.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-simpson
besedilo: »Ker mora biti $n$ sod in $6$ ne zadošča ($6^4 = 1296$), vzamemo $n = 8$.« -/
theorem p3_simpson (n : ℕ) (hn : 0 < n) (he : Even n) : ((24 / (180 * n ^ 4) : ℝ) ≤ 10⁻¹ ^ 4 ↔ (4000 / 3 : ℝ) ≤ n ^ 4) ∧ ((24 / (180 * n ^ 4) : ℝ) ≤ 10⁻¹ ^ 4 ↔ 8 ≤ n) ∧
    |(4000 / 3 : ℝ) - 1333.3| < 0.05 ∧ 6 ^ 4 = 1296 ∧ ((6.035 : ℝ) ^ 4 < 4000 / 3 ∧ (4000 / 3 : ℝ) < 6.045 ^ 4) := by
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have e : ((24 / (180 * n ^ 4) : ℝ) ≤ 10⁻¹ ^ 4) ↔ (4000 / 3 : ℝ) ≤ n ^ 4 := by
    rw [div_le_iff₀ (by positivity)]; constructor <;> intro h <;> norm_num at * <;> linarith
  refine ⟨e, e.trans ⟨fun h => ?_, fun h => ?_⟩, by norm_num [abs_lt], by norm_num, by norm_num⟩
  · by_contra hc
    obtain ⟨k, rfl⟩ := he
    have : ((k + k : ℕ) : ℝ) ≤ 6 := by exact_mod_cast (by omega : k + k ≤ 6)
    have := pow_le_pow_left₀ hN.le this 4
    norm_num at this h; linarith
  · have : (8 : ℝ) ≤ n := by exact_mod_cast h
    have := pow_le_pow_left₀ (by norm_num) this 4
    norm_num at this; linarith

example := p3_simpson 2 two_pos even_two

/-- Primer 3, korak 6: vsoti vrednosti f(i/8) = 8/(8 + i).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-vsoti
besedilo: »$\frac{8}{9} + \frac{8}{11} + \frac{8}{13} + \frac{8}{15} \approx 2{,}764880$. Vsota notranjih sodih: $\frac{8}{10} + \frac{8}{12} + \frac{8}{14} \approx 2{,}038095$.« -/
theorem p3_vsoti : (pal (1 / 8) + pal (3 / 8) + pal (5 / 8) + pal (7 / 8) = 8 / 9 + 8 / 11 + 8 / 13 + 8 / 15 ∧ |(8 / 9 + 8 / 11 + 8 / 13 + 8 / 15 : ℝ) - 2.764880| < 0.0000005) ∧
    pal (2 / 8) + pal (4 / 8) + pal (6 / 8) = 8 / 10 + 8 / 12 + 8 / 14 ∧ |(8 / 10 + 8 / 12 + 8 / 14 : ℝ) - 2.038095| < 0.0000005 := by norm_num [pal, abs_lt]

/-- Primer 3, korak 7: utežena vsota.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-utezena
besedilo: »Z utežema $4$ in $2$ dobimo $11{,}059520$ in $4{,}076190$, z robnima vrednostma $1$ in $0{,}5$ skupaj $16{,}635710$.« -/
theorem p3_utezena : (4 * 2.764880 : ℝ) = 11.059520 ∧ (2 * 2.038095 : ℝ) = 4.076190 ∧ pal 0 = 1 ∧ pal 1 = 0.5 ∧ (11.059520 + 4.076190 + 1 + 0.5 : ℝ) = 16.635710 := by norm_num [pal]

/-- Primer 3, vrednost S₈.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-s8
besedilo: »$$S_8 = \frac{0{,}125}{3} \cdot 16{,}635710 \approx 0{,}693155$$« -/
theorem p3_S8 : |(0.125 / 3 * 16.635710 : ℝ) - 0.693155| < 0.0000005 ∧ |Sn pal 0 1 8 - 0.693155| < 0.0000005 := by
  rw [Sn, (sd _ _).2.2]; norm_num [pal, abs_lt]

/-- pomozno -/
theorem pal_int : ∫ u in (0 : ℝ)..1, pal u = Real.log 2 := by
  have h := intervalIntegral.integral_comp_add_left (a := 0) (b := 1) (fun x : ℝ => x⁻¹) 1
  rw [show pal = fun u => (1 + u)⁻¹ from rfl, h, integral_inv_of_pos (by norm_num) (by norm_num)]; norm_num

/-- Primer 3, odgovor: 41 oziroma 8 pasov zagotovi napako največ 10⁻⁴ (po izrekih o napaki).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-odgovor
besedilo: »po oceni napake zahtevano natančnost zagotavlja $41$ pasov pri trapeznem in $8$ pri Simpsonovem pravilu.« -/
theorem p3_odgovor : |(∫ u in (0 : ℝ)..1, pal u) - T pal 0 1 41| ≤ 10⁻¹ ^ 4 ∧ |(∫ u in (0 : ℝ)..1, pal u) - Sn pal 0 1 8| ≤ 10⁻¹ ^ 4 :=
  ⟨(ocena_T 0 1 one_pos 41 (by norm_num) pal (pal_gl 2) 2 p3_M.2.2.1).trans (by norm_num),
    (ocena_S 0 1 one_pos 8 (by norm_num) (by decide) pal (pal_gl 4) 24 p3_M.2.2.2).trans (by norm_num)⟩

/-- Primer 3, točna vrednost.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-3-ln2
besedilo: »Točna vrednost je $\ln 2 \approx 0{,}693147$ milimetra, napaka je krepko pod dovoljeno.« -/
theorem p3_ln2 : (∫ u in (0 : ℝ)..1, pal u) = Real.log 2 ∧ |Real.log 2 - 0.693147| < 0.0000005 ∧ |Real.log 2 - Sn pal 0 1 8| < 10⁻¹ ^ 5 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have c := abs_lt.mp p3_S8.2
  refine ⟨pal_int, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at * <;> linarith

/-- Odčitki sile iz primera 4: vsi in vsak drugi. -/
def sun (i : ℕ) : ℝ := ([0, 5, 8, 9, 8] : List ℝ).getD i 0

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-4-t2
besedilo: »$T_2 = 4 \cdot \left(\frac{0 + 8}{2} + 8\right) = 48$.« -/
theorem p4_T2 : Td 4 (fun i => sun (2 * i)) 2 = 4 * ((0 + 8) / 2 + 8) ∧ (4 * ((0 + 8) / 2 + 8) : ℝ) = 48 := by rw [(td _ _).1]; norm_num [sun]

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-4-t4
besedilo: »$$T_4 = 2 \cdot (4 + 5 + 8 + 9) = 52$$« -/
theorem p4_T4 : Td 2 sun 4 = 2 * (4 + 5 + 8 + 9) ∧ (2 * (4 + 5 + 8 + 9) : ℝ) = 52 := by rw [(td _ _).2.1]; norm_num [sun]

/-- Primer 4: Rungejeva ocena in izboljšana vrednost.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-4-ocena
besedilo: »Ocena napake je $\frac{52 - 48}{3} \approx 1{,}33$. Izboljšani sunek je $52 + 1{,}33 = 53{,}33$« -/
theorem p4_ocena : |((52 - 48) / 3 : ℝ) - 1.33| < 0.005 ∧ (52 + 1.33 : ℝ) = 53.33 ∧ |(52 + (52 - 48) / 3 : ℝ) - 53.33| < 0.005 := by norm_num [abs_lt]

/-- Primer 4: Simpson da isto.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#primer-4-simpson
besedilo: »utežena vsota je $0 + 20 + 16 + 36 + 8 = 80$ in $S_4 = \frac{2}{3} \cdot 80 \approx 53{,}33$.« -/
theorem p4_S : (0 + 20 + 16 + 36 + 8 : ℝ) = 80 ∧ Sd 2 sun 4 = 2 / 3 * 80 ∧ |(2 / 3 * 80 : ℝ) - 53.33| < 0.005 ∧ Sd 2 sun 4 = 52 + (52 - 48) / 3 := by
  rw [(sd _ _).2.1]; norm_num [sun, abs_lt]

/-- pomozno – oblika (A + Bt)e^(−t) in njen odvod -/
theorem gor_d (A B : ℝ) : deriv (fun t : ℝ => (A + B * t) * Real.exp (-t)) = fun t => ((B - A) + (-B) * t) * Real.exp (-t) := by
  ext t
  have h : HasDerivAt (fun t : ℝ => (A + B * t) * Real.exp (-t)) (B * Real.exp (-t) + (A + B * t) * (Real.exp (-t) * -1)) t := by
    have h1 : HasDerivAt (fun t : ℝ => A + B * t) B t := by simpa using ((hasDerivAt_id t).const_mul B).const_add A
    exact h1.mul (hasDerivAt_neg t).exp
  rw [h.deriv]; ring

/-- Funkcija f(t) = te^(−t) iz naloge 1. -/
noncomputable def gor (t : ℝ) : ℝ := t * Real.exp (-t)

/-- pomozno -/
theorem gor_e : gor = fun t => (0 + 1 * t) * Real.exp (-t) := by ext t; rw [gor]; ring

/-- pomozno -/
theorem gor_gl (k : ℕ) : ContDiff ℝ k gor := by unfold gor; fun_prop

/-- pomozno -/
theorem gorW (k : ℕ) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 2) : iteratedDerivWithin k gor (Icc 0 2) t = iteratedDeriv k gor t :=
  iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc two_pos) (gor_gl k).contDiffAt ht

/-- pomozno – p = e^(−1/2) in potence -/
theorem pol_e : 0.60653064 < Real.exp (-(1 / 2)) ∧ Real.exp (-(1 / 2)) < 0.60653067 ∧ 0.36787941 < Real.exp (-1) ∧ Real.exp (-1) < 0.36787948 ∧
    0.22313013 < Real.exp (-1.5) ∧ Real.exp (-1.5) < 0.22313020 ∧ 0.13533526 < Real.exp (-2) ∧ Real.exp (-2) < 0.13533532 := by
  have a := emeje (1 / 2) (by norm_num) (by norm_num) 1
  rw [Nat.cast_one, one_mul, pow_one, pow_one] at a
  have h0 := Real.exp_pos (1 / 2)
  have h2 : (1.64 : ℝ) < Real.exp (1 / 2) := lt_of_lt_of_le (by norm_num [elo, Finset.sum_range_succ, Nat.factorial]) a.1
  have hp : 0.60653064 < Real.exp (-(1 / 2)) ∧ Real.exp (-(1 / 2)) < 0.60653067 := by
    rw [Real.exp_neg, ← one_div, lt_div_iff₀ h0, div_lt_iff₀ h0]
    constructor
    · calc _ ≤ (0.60653064 : ℝ) * ehi (1 / 2) := by gcongr; exact a.2
        _ < 1 := by norm_num [ehi, elo, Finset.sum_range_succ, Nat.factorial]
    · calc (1 : ℝ) < 0.60653067 * elo (1 / 2) := by norm_num [elo, Finset.sum_range_succ, Nat.factorial]
        _ ≤ _ := by gcongr; exact a.1
  have e : ∀ (i : ℕ) (x : ℝ), x = i * (-(1 / 2)) → Real.exp x = Real.exp (-(1 / 2)) ^ i := fun i x h => by rw [h, Real.exp_nat_mul]
  rw [e 2 (-1) (by norm_num), e 3 (-1.5) (by norm_num), e 4 (-2) (by norm_num)]
  obtain ⟨pl, pu⟩ := hp
  have p0 := Real.exp_pos (-(1 / 2))
  generalize Real.exp (-(1 / 2)) = p at *
  refine ⟨pl, pu, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) two_ne_zero)
  · exact (pow_lt_pow_left₀ pu p0.le two_ne_zero).trans (by norm_num)
  · exact lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) three_ne_zero)
  · exact (pow_lt_pow_left₀ pu p0.le three_ne_zero).trans (by norm_num)
  · exact lt_trans (by norm_num) (pow_lt_pow_left₀ pl (by norm_num) four_ne_zero)
  · exact (pow_lt_pow_left₀ pu p0.le four_ne_zero).trans (by norm_num)

/-- pomozno -/
theorem gor_v : gor 0 = 0 ∧ gor 0.5 = 0.5 * Real.exp (-(1 / 2)) ∧ gor 1 = Real.exp (-1) ∧ gor 1.5 = 1.5 * Real.exp (-1.5) ∧ gor 2 = 2 * Real.exp (-2) :=
  ⟨by simp [gor], by rw [gor]; norm_num, by simp [gor], rfl, rfl⟩

/-- pomozno -/
theorem gor_T : T gor 0 2 4 = 0.5 * ((gor 0 + gor 2) / 2 + (gor 0.5 + gor 1 + gor 1.5)) ∧ Sn gor 0 2 4 = 0.5 / 3 * (gor 0 + 4 * gor 0.5 + 2 * gor 1 + 4 * gor 1.5 + gor 2) := by
  have h := (td ((2 - 0) / (4 : ℕ)) (fun i : ℕ => gor (0 + i * ((2 - 0) / (4 : ℕ))))).2.1
  have h' := (sd ((2 - 0) / (4 : ℕ)) (fun i : ℕ => gor (0 + i * ((2 - 0) / (4 : ℕ))))).2.1
  rw [T, Sn, h, h', show (0 : ℝ) + (0 : ℕ) * ((2 - 0) / (4 : ℕ)) = 0 by norm_num, show (0 : ℝ) + (1 : ℕ) * ((2 - 0) / (4 : ℕ)) = 0.5 by norm_num,
    show (0 : ℝ) + (2 : ℕ) * ((2 - 0) / (4 : ℕ)) = 1 by norm_num, show (0 : ℝ) + (3 : ℕ) * ((2 - 0) / (4 : ℕ)) = 1.5 by norm_num,
    show (0 : ℝ) + (4 : ℕ) * ((2 - 0) / (4 : ℕ)) = 2 by norm_num, show (2 - 0) / ((4 : ℕ) : ℝ) = 0.5 by norm_num]
  exact ⟨rfl, rfl⟩

/-- Naloga 1 (a), korak 1.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-vrednosti
besedilo: »so $0$; $0{,}303265$; $0{,}367879$; $0{,}334695$; $0{,}270671$.« -/
theorem n1_vrednosti : gor 0 = 0 ∧ |gor 0.5 - 0.303265| < 0.0000005 ∧ |gor 1 - 0.367879| < 0.0000005 ∧ |gor 1.5 - 0.334695| < 0.0000005 ∧ |gor 2 - 0.270671| < 0.0000005 := by
  obtain ⟨a1, a2, b1, b2, c1, c2, d1, d2⟩ := pol_e
  obtain ⟨e0, e1, e2, e3, e4⟩ := gor_v
  rw [e1, e2, e3, e4]
  simp only [abs_lt]
  refine ⟨e0, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-- Naloga 1 (a), korak 2: polovica robne vsote in notranje vrednosti.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-vsota
besedilo: »$$0{,}135336 + 1{,}005839 = 1{,}141175$$« -/
theorem n1_vsota : |((0 + 0.270671) / 2 : ℝ) - 0.135336| ≤ 0.0000005 ∧ (0.303265 + 0.367879 + 0.334695 : ℝ) = 1.005839 ∧ (0.135336 + 1.005839 : ℝ) = 1.141175 := by norm_num [abs_le]

/-- Naloga 1 (a): T₄ iz zaokroženih in iz točnih vrednosti.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-t4
besedilo: »$T_4 = 0{,}5 \cdot 1{,}141175 \approx 0{,}57059$.« -/
theorem n1_T4 : |(0.5 * 1.141175 : ℝ) - 0.57059| < 0.000005 ∧ |T gor 0 2 4 - 0.57059| < 0.000005 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  obtain ⟨a1, a2, b1, b2, c1, c2, d1, d2⟩ := pol_e
  obtain ⟨e0, e1, e2, e3, e4⟩ := gor_v
  rw [gor_T.1, e0, e1, e2, e3, e4, abs_lt]; constructor <;> linarith

/-- Naloga 1 (a), korak 3: delne vsote.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-delne-vsote
besedilo: »Lihi vrednosti z utežjo $4$ dasta $2{,}551840$. Sredinska vrednost da $2 \cdot 0{,}367879 = 0{,}735758$, robova pa $0{,}270671$. Skupaj je $3{,}558269$« -/
theorem n1_delne : (4 * (0.303265 + 0.334695) : ℝ) = 2.551840 ∧ (2 * 0.367879 : ℝ) = 0.735758 ∧ (0 + 0.270671 : ℝ) = 0.270671 ∧ (2.551840 + 0.735758 + 0.270671 : ℝ) = 3.558269 := by norm_num

/-- Naloga 1 (a): S₄ iz točnih vrednosti se zaokroži na 0,59305; zmnožek z zaokroženo vsoto 3,558269 je 0,5930448, od 0,59305 oddaljen manj kot 0,00001.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-s4
besedilo: »$$S_4 = \frac{0{,}5}{3} \cdot 3{,}558269 \approx 0{,}59305$$« -/
theorem n1_S4 : |(0.5 / 3 * 3.558269 : ℝ) - 0.59305| < 0.00001 ∧ |Sn gor 0 2 4 - 0.59305| < 0.000005 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  obtain ⟨a1, a2, b1, b2, c1, c2, d1, d2⟩ := pol_e
  obtain ⟨e0, e1, e2, e3, e4⟩ := gor_v
  rw [gor_T.2, e0, e1, e2, e3, e4, abs_lt]; constructor <;> linarith

/-- Naloga 1 (b), korak 4: prvi štirje odvodi.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-odvodi
besedilo: »$f'(t) = (1 - t)e^{-t}$, $f''(t) = (t - 2)e^{-t}$, $f'''(t) = (3 - t)e^{-t}$, $f^{(4)}(t) = (t - 4)e^{-t}$.« -/
theorem n1_odvodi (t : ℝ) : deriv gor t = (1 - t) * Real.exp (-t) ∧ iteratedDeriv 2 gor t = (t - 2) * Real.exp (-t) ∧
    iteratedDeriv 3 gor t = (3 - t) * Real.exp (-t) ∧ iteratedDeriv 4 gor t = (t - 4) * Real.exp (-t) := by
  rw [gor_e]
  simp only [iteratedDeriv_succ', iteratedDeriv_zero, gor_d]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Naloga 1 (b), korak 5: M₂ = 2 in M₄ = 4, doseženi pri t = 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-meji
besedilo: »zato je največji pri $t = 0$: $M_2 = 2$. Enako je $|f^{(4)}(t)| = (4 - t)e^{-t}$ in $M_4 = 4$.« -/
theorem n1_M : (∀ t ∈ Icc (0 : ℝ) 2, |iteratedDerivWithin 2 gor (Icc 0 2) t| = (2 - t) * Real.exp (-t) ∧ (2 - t) * Real.exp (-t) ≤ 2) ∧
    (∀ t ∈ Icc (0 : ℝ) 2, |iteratedDerivWithin 4 gor (Icc 0 2) t| = (4 - t) * Real.exp (-t) ∧ (4 - t) * Real.exp (-t) ≤ 4) ∧
    (2 - 0) * Real.exp (-0) = 2 ∧ (4 - 0) * Real.exp (-0) = 4 := by
  have hc : ∀ c t : ℝ, 0 ≤ t → t ≤ c → |(t - c) * Real.exp (-t)| = (c - t) * Real.exp (-t) ∧ (c - t) * Real.exp (-t) ≤ c := fun c t h0 h1 => by
    have he := Real.exp_pos (-t)
    have h2 : Real.exp (-t) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
    refine ⟨by rw [abs_mul, abs_of_nonpos (by linarith), abs_of_pos he]; ring, ?_⟩
    nlinarith [mul_le_mul_of_nonneg_left h2 (sub_nonneg.mpr h1)]
  refine ⟨fun t ht => ?_, fun t ht => ?_, by simp, by simp⟩
  · rw [gorW 2 t ht, (n1_odvodi t).2.1]; exact hc 2 t ht.1 ht.2
  · rw [gorW 4 t ht, (n1_odvodi t).2.2.2]; exact hc 4 t ht.1 (by linarith [ht.2])

example := n1_M.1 0 (by norm_num)
example := n1_M.2.1 0 (by norm_num)

/-- Naloga 1 (b), korak 6: oceni po izrekih.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-oceni
besedilo: »trapezna $\frac{2 \cdot 2}{12} \cdot 0{,}5^2 \approx 0{,}0833$, Simpsonova $\frac{2 \cdot 4}{180} \cdot 0{,}5^4 \approx 0{,}00278$.« -/
theorem n1_oceni : (|(∫ x in (0 : ℝ)..2, gor x) - T gor 0 2 4| ≤ 2 * 2 / 12 * 0.5 ^ 2 ∧ |(2 * 2 / 12 * 0.5 ^ 2 : ℝ) - 0.0833| < 0.00005) ∧
    |(∫ x in (0 : ℝ)..2, gor x) - Sn gor 0 2 4| ≤ 2 * 4 / 180 * 0.5 ^ 4 ∧ |(2 * 4 / 180 * 0.5 ^ 4 : ℝ) - 0.00278| < 0.000005 :=
  ⟨⟨(ocena_T 0 2 two_pos 4 four_pos gor (gor_gl 2).contDiffOn 2 fun t ht => (n1_M.1 t ht).1.le.trans (n1_M.1 t ht).2).trans (by norm_num), by norm_num [abs_lt]⟩,
    (ocena_S 0 2 two_pos 4 four_pos (by decide) gor (gor_gl 4).contDiffOn 4 fun t ht => (n1_M.2.1 t ht).1.le.trans (n1_M.2.1 t ht).2).trans (by norm_num), by norm_num [abs_lt]⟩

/-- Naloga 1 (c), korak 7: primitivna funkcija in točna vrednost.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-integral
besedilo: »primitivno funkcijo $-(t + 1)e^{-t}$, zato $I = 1 - 3e^{-2} \approx 0{,}593994$.« -/
theorem n1_I : (∀ t : ℝ, HasDerivAt (fun t => -(t + 1) * Real.exp (-t)) (gor t) t) ∧ (∫ x in (0 : ℝ)..2, gor x) = 1 - 3 * Real.exp (-2) ∧ |1 - 3 * Real.exp (-2) - 0.593994| < 0.0000005 := by
  have h : ∀ t : ℝ, HasDerivAt (fun t => -(t + 1) * Real.exp (-t)) (gor t) t := fun t => by
    have h1 : HasDerivAt (fun t : ℝ => -(t + 1)) (-1) t := ((hasDerivAt_id t).add_const 1).neg
    have h2 := h1.mul (hasDerivAt_neg t).exp
    convert h2 using 1
    rw [gor]; ring
  refine ⟨h, ?_, ?_⟩
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => h x) ((gor_gl 0).continuous.intervalIntegrable _ _)]; norm_num; ring
  · have := pol_e.2.2.2.2.2.2
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Naloga 1 (c), korak 8: dejanski napaki sta manjši od ocen.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-napaki
besedilo: »$I - T_4 \approx 0{,}0234$ in $I - S_4 \approx 0{,}00095$. Obe sta manjši od ocen.« -/
theorem n1_napaki : |(∫ x in (0 : ℝ)..2, gor x) - T gor 0 2 4 - 0.0234| < 0.00005 ∧ |(∫ x in (0 : ℝ)..2, gor x) - Sn gor 0 2 4 - 0.00095| < 0.000005 ∧ (0.0234 : ℝ) < 0.0833 ∧ (0.00095 : ℝ) < 0.00278 := by
  obtain ⟨a1, a2, b1, b2, c1, c2, d1, d2⟩ := pol_e
  obtain ⟨e0, e1, e2, e3, e4⟩ := gor_v
  rw [n1_I.2.1, gor_T.1, gor_T.2, e0, e1, e2, e3, e4]
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 1 (c), korak 9: MW·min v MJ in energija.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-energija
besedilo: »Ker je $1\,\mathrm{MW \cdot min} = 60\,\mathrm{MJ}$, je energija $60 \cdot 0{,}593994 \approx 35{,}6\,\mathrm{MJ}$.« -/
theorem n1_energija : (10 ^ 6 * 60 : ℝ) = 60 * 10 ^ 6 ∧ |(60 * 0.593994 : ℝ) - 35.6| < 0.05 := by norm_num [abs_lt]

/-- Naloga 1 (d): med sodimi n ocena zadošča natanko za n ≥ 30.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-1-stevilo-pasov
besedilo: »Ker je $29^4 = 707281$ premalo in mora biti $n$ sod, je $n = 30$.« -/
theorem n1_n : 29 ^ 4 = 707281 ∧ ∀ n : ℕ, 0 < n → Even n → ((8 / 180 * (16 / n ^ 4) : ℝ) ≤ 10⁻¹ ^ 6 ↔ (711111 + 1 / 9 : ℝ) ≤ n ^ 4) ∧
    ((2 * 4 / 180 * (2 / n) ^ 4 : ℝ) ≤ 10⁻¹ ^ 6 ↔ 30 ≤ n) := by
  refine ⟨by norm_num, fun n hn he => ?_⟩
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have e : ((8 / 180 * (16 / n ^ 4) : ℝ) ≤ 10⁻¹ ^ 6) ↔ (711111 + 1 / 9 : ℝ) ≤ n ^ 4 := by
    rw [← mul_div_assoc, div_le_iff₀ (by positivity)]; constructor <;> intro h <;> norm_num at * <;> linarith
  refine ⟨e, ?_⟩
  rw [show (2 * 4 / 180 * (2 / n) ^ 4 : ℝ) = 8 / 180 * (16 / n ^ 4) by rw [div_pow]; norm_num, e]
  constructor
  · intro h; by_contra hc
    have : (n : ℝ) ≤ 29 := by exact_mod_cast (by omega : n ≤ 29)
    have := pow_le_pow_left₀ hN.le this 4
    norm_num at this h; linarith
  · intro h
    have : (30 : ℝ) ≤ n := by exact_mod_cast h
    have := pow_le_pow_left₀ (by norm_num) this 4
    norm_num at this; linarith

example := n1_n.2 2 two_pos even_two

/-- Naloga 2, korak 3.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-2-integral
besedilo: »$$\int_0^h s(s - h)\,ds = \frac{h^3}{3} - \frac{h^3}{2} = -\frac{h^3}{6}$$« -/
theorem n2_integral (h : ℝ) : (∫ s in (0 : ℝ)..h, s * (s - h)) = h ^ 3 / 3 - h ^ 3 / 2 ∧ h ^ 3 / 3 - h ^ 3 / 2 = -(h ^ 3 / 6) := by
  refine ⟨?_, by ring⟩
  rw [show (fun s => s * (s - h)) = fun s => 0 + (-h) * s + 1 * s ^ 2 + 0 * s ^ 3 + 0 * s ^ 4 by ext s; ring, q5]; ring

/-- Naloga 2, korak 5.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-2-meji
besedilo: »$$-\frac{(b-a)h^2}{12}M \le E \le -\frac{(b-a)h^2}{12}m$$« -/
theorem n2_meji (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (m M : ℝ)
    (hM : ∀ x ∈ Icc a b, m ≤ iteratedDerivWithin 2 f (Icc a b) x ∧ iteratedDerivWithin 2 f (Icc a b) x ≤ M) :
    -((b - a) * ((b - a) / n) ^ 2 / 12 * M) ≤ (∫ x in a..b, f x) - T f a b n ∧ (∫ x in a..b, f x) - T f a b n ≤ -((b - a) * ((b - a) / n) ^ 2 / 12 * m) :=
  dokaz_skupaj a b hab n hn f hf m M hM

example := n2_meji 0 1 one_pos 1 one_pos (fun _ => 0) contDiffOn_const 0 0 (fun x _ => by simp)

/-- Naloga 2, odgovor: konveksna funkcija (tudi s f'' ≥ 0).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-2-konveksna
besedilo: »$\int_a^b f(x)\,dx \le T_n$; pri konveksni funkciji trapezno pravilo integrala nikoli ne podceni.« -/
theorem n2_konveksna (a b : ℝ) (hab : a < b) (n : ℕ) (hn : 0 < n) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 2 f (Icc a b)) (hc : ConvexOn ℝ (Icc a b) f) :
    (∀ x ∈ Icc a b, 0 ≤ iteratedDerivWithin 2 f (Icc a b) x) ∧ ∫ x in a..b, f x ≤ T f a b n := by
  have h2 : ∀ x ∈ Icc a b, 0 ≤ iteratedDerivWithin 2 f (Icc a b) x := fun x hx => by
    rw [iteratedDerivWithin_succ, iteratedDerivWithin_one]
    exact (hc.monotoneOn_derivWithin (hf.differentiableOn (by norm_num))).derivWithin_nonneg
  refine ⟨h2, ?_⟩
  obtain ⟨ξ, h1, e⟩ := napaka_T a b hab n hn f hf
  have h0 : 0 < b - a := sub_pos.mpr hab
  have : 0 ≤ (b - a) / 12 * ((b - a) / n) ^ 2 * iteratedDerivWithin 2 f (Icc a b) ξ := mul_nonneg (by positivity) (h2 ξ h1)
  linarith

example := n2_konveksna 0 1 one_pos 1 one_pos (fun _ => 0) contDiffOn_const (convexOn_const 0 (convex_Icc 0 1))

/-- pomozno -/
theorem kor : 0.70710678 < √(1 / 2) ∧ √(1 / 2) < 0.70710679 ∧ 0.86602540 < √(3 / 4) ∧ √(3 / 4) < 0.86602541 ∧ 0.35355339 < √(1 / 8) ∧ √(1 / 8) < 0.35355340 ∧
    0.61237243 < √(3 / 8) ∧ √(3 / 8) < 0.61237244 ∧ 0.79056941 < √(5 / 8) ∧ √(5 / 8) < 0.79056942 ∧ 0.93541434 < √(7 / 8) ∧ √(7 / 8) < 0.93541435 ∧ √(1 / 4) = 1 / 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals first
    | exact Real.lt_sqrt_of_sq_lt (by norm_num)
    | exact (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
    | (rw [show (1 / 4 : ℝ) = (1 / 2) ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num))

/-- pomozno -/
theorem kor_T : T Real.sqrt 0 1 2 = 0.5 * ((0 + 1) / 2 + √(1 / 2)) ∧ T Real.sqrt 0 1 4 = 0.25 * ((0 + 1) / 2 + (√(1 / 4) + √(1 / 2) + √(3 / 4))) ∧
    T Real.sqrt 0 1 8 = 0.125 * ((0 + 1) / 2 + (√(1 / 8) + √(1 / 4) + √(3 / 8) + √(1 / 2) + √(5 / 8) + √(3 / 4) + √(7 / 8))) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [T, (td _ _).1]; norm_num
  · rw [T, (td _ _).2.1]; norm_num
  · rw [T, (td _ _).2.2]; norm_num

/-- Naloga 3: približki programa in točna vrednost (vrednosti T iz besedila naloge).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-trapezi
besedilo: »Točna vrednost je $I = \frac{2}{3} \approx 0{,}66667$.« -/
theorem n3_T : ((∫ x in (0 : ℝ)..1, √x) = 2 / 3 ∧ |(2 / 3 : ℝ) - 0.66667| < 0.000005) ∧
    |T Real.sqrt 0 1 2 - 0.60355| < 0.000005 ∧ |T Real.sqrt 0 1 4 - 0.64328| < 0.000005 ∧ |T Real.sqrt 0 1 8 - 0.65813| < 0.000005 := by
  refine ⟨⟨?_, by norm_num [abs_lt]⟩, ?_⟩
  · have h := integral_rpow (a := 0) (b := 1) (r := 1 / 2) (Or.inl (by norm_num))
    rw [intervalIntegral.integral_congr (g := fun x : ℝ => x ^ (1 / 2 : ℝ)) fun x _ => Real.sqrt_eq_rpow x, h]
    norm_num
  · obtain ⟨a1, a2, b1, b2, c1, c2, d1, d2, e1, e2, f1, f2, g⟩ := kor
    rw [kor_T.1, kor_T.2.1, kor_T.2.2, g]
    refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 3 (a), korak 1: napake iz zaokroženih vrednosti (na 0,00001 enake pravim).
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-napake
besedilo: »Napake so $0{,}06312$; $0{,}02339$; $0{,}00854$.« -/
theorem n3_napake : ((0.66667 - 0.60355 : ℝ) = 0.06312 ∧ (0.66667 - 0.64328 : ℝ) = 0.02339 ∧ (0.66667 - 0.65813 : ℝ) = 0.00854) ∧
    |2 / 3 - T Real.sqrt 0 1 2 - 0.06312| < 0.00001 ∧ |2 / 3 - T Real.sqrt 0 1 4 - 0.02339| < 0.00001 ∧ |2 / 3 - T Real.sqrt 0 1 8 - 0.00854| < 0.00001 := by
  obtain ⟨-, a, b, c⟩ := n3_T
  rw [abs_lt] at a b c
  refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2]

/-- Naloga 3 (a), korak 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-faktorja
besedilo: »$\frac{0{,}06312}{0{,}02339} \approx 2{,}70$ in $\frac{0{,}02339}{0{,}00854} \approx 2{,}74$.« -/
theorem n3_faktorja : |(0.06312 / 0.02339 : ℝ) - 2.70| < 0.005 ∧ |(0.02339 / 0.00854 : ℝ) - 2.74| < 0.005 := by norm_num [abs_lt]

/-- pomozno – drugi odvod korena -/
theorem kor2 (x : ℝ) (hx : 0 < x) : iteratedDeriv 2 Real.sqrt x = -(1 / (4 * x * √x)) := by
  have hs : 0 < √x := Real.sqrt_pos.mpr hx
  have h1 : deriv Real.sqrt =ᶠ[𝓝 x] fun y => (2 * √y)⁻¹ := by
    filter_upwards [lt_mem_nhds hx] with y hy
    rw [(Real.hasDerivAt_sqrt hy.ne').deriv, one_div]
  rw [iteratedDeriv_succ, iteratedDeriv_one, h1.deriv_eq]
  have h2 := ((Real.hasDerivAt_sqrt hx.ne').const_mul 2).inv (by positivity)
  have h3 : deriv (fun y => (2 * √y)⁻¹) x = _ := h2.deriv
  rw [h3]
  have e := Real.sq_sqrt hx.le
  field_simp
  nlinarith

/-- Naloga 3 (b), korak 3: drugi odvod korena in njegova neomejenost pri 0.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-drugi-odvod
besedilo: »$f''(x) = -\frac{1}{4x\sqrt{x}}$. Ko gre $x$ proti $0$, gre $|f''(x)|$ čez vse meje.« -/
theorem n3_odvod : (∀ x : ℝ, 0 < x → iteratedDeriv 2 Real.sqrt x = -(1 / (4 * x * √x))) ∧ Tendsto (fun x => |iteratedDeriv 2 Real.sqrt x|) (𝓝[>] 0) atTop := by
  refine ⟨kor2, ?_⟩
  have h : Tendsto (fun x : ℝ => 4 * x * √x) (𝓝[>] 0) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · have : Continuous fun x : ℝ => 4 * x * √x := by fun_prop
      simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with x hx
      have hx : 0 < x := hx
      exact mul_pos (by positivity) (Real.sqrt_pos.mpr hx)
  refine h.inv_tendsto_nhdsGT_zero.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx : 0 < x := hx
  rw [kor2 x hx, abs_neg, abs_of_pos (by have := Real.sqrt_pos.mpr hx; positivity), Pi.inv_apply, one_div]

example := n3_odvod.1 1 one_pos

/-- Naloga 3 (b), korak 4: pogoj izreka ni izpolnjen.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-ni-gladka
besedilo: »Funkcija torej na $[0;\ 1]$ ni dvakrat zvezno odvedljiva in $M_2$ ne obstaja.« -/
theorem n3_ni : ¬ ContDiffOn ℝ 2 Real.sqrt (Icc 0 1) ∧ ¬ ∃ M : ℝ, ∀ x ∈ Ioo (0 : ℝ) 1, |iteratedDeriv 2 Real.sqrt x| ≤ M := by
  have h2 : ¬ ∃ M : ℝ, ∀ x ∈ Ioo (0 : ℝ) 1, |iteratedDeriv 2 Real.sqrt x| ≤ M := fun ⟨M, hM⟩ => by
    have h := (n3_odvod.2.eventually_gt_atTop M).and (Ioo_mem_nhdsGT (zero_lt_one (α := ℝ)))
    obtain ⟨x, h1, h3⟩ := h.exists
    exact absurd (hM x h3) (not_le.mpr h1)
  refine ⟨fun h => h2 ?_, h2⟩
  have hu := uniqueDiffOn_Icc (zero_lt_one (α := ℝ))
  obtain ⟨M, hM⟩ := isCompact_Icc.exists_bound_of_continuousOn (h.continuousOn_iteratedDerivWithin (m := 2) le_rfl hu)
  refine ⟨M, fun x hx => ?_⟩
  have := hM x ⟨hx.1.le, hx.2.le⟩
  rwa [iteratedDerivWithin_eq_iteratedDeriv hu (h.contDiffAt (Icc_mem_nhds hx.1 hx.2)) ⟨hx.1.le, hx.2.le⟩, Real.norm_eq_abs] at this

/-- Naloga 3 (b), korak 5: Rungejeva ocena napako podceni.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-runge
besedilo: »da $\frac{0{,}65813 - 0{,}64328}{3} \approx 0{,}005$, prava napaka pa je $0{,}0085$.« -/
theorem n3_runge : |((0.65813 - 0.64328) / 3 : ℝ) - 0.005| < 0.0005 ∧ |2 / 3 - T Real.sqrt 0 1 8 - 0.0085| < 0.00005 ∧ (0.005 : ℝ) < 0.0085 := by
  obtain ⟨-, a, b, c⟩ := n3_T
  rw [abs_lt] at c
  refine ⟨by norm_num [abs_lt], ?_, by norm_num⟩
  rw [abs_lt]; constructor <;> linarith [c.1, c.2]

/-- Naloga 3 (c), korak 6: zamenjava x = u².
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-zamenjava
besedilo: »$I = \int_0^1 u \cdot 2u\,du = \int_0^1 2u^2\,du$.« -/
theorem n3_zamenjava : (∫ x in (0 : ℝ)..1, √x) = ∫ u in (0 : ℝ)..1, u * (2 * u) ∧ (∫ u in (0 : ℝ)..1, u * (2 * u)) = ∫ u in (0 : ℝ)..1, 2 * u ^ 2 := by
  have h := intervalIntegral.integral_comp_mul_deriv (a := (0 : ℝ)) (b := 1) (f := fun u => u ^ 2) (f' := fun u => 2 * u) (g := Real.sqrt)
    (fun x _ => by simpa using hasDerivAt_pow 2 x) (by fun_prop) Real.continuous_sqrt
  refine ⟨?_, by congr 1; ext u; ring⟩
  norm_num at h
  rw [← h]
  refine intervalIntegral.integral_congr fun u hu => ?_
  rw [uIcc_of_le zero_le_one] at hu
  simp only [Real.sqrt_sq hu.1]

/-- Naloga 3 (c), korak 7.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#naloga-3-s2
besedilo: »$S_2 = \frac{0{,}5}{3}(0 + 4 \cdot 0{,}5 + 2) = \frac{2}{3}$, kar je natančno« -/
theorem n3_S2 : Sn (fun u => 2 * u ^ 2) 0 1 2 = 0.5 / 3 * (0 + 4 * 0.5 + 2) ∧ (0.5 / 3 * (0 + 4 * 0.5 + 2) : ℝ) = 2 / 3 ∧ Sn (fun u => 2 * u ^ 2) 0 1 2 = ∫ x in (0 : ℝ)..1, √x := by
  have h : Sn (fun u => 2 * u ^ 2) 0 1 2 = 0.5 / 3 * (0 + 4 * 0.5 + 2) := by rw [Sn, (sd _ _).1]; norm_num
  exact ⟨h, by norm_num, by rw [h, n3_T.1.1]; norm_num⟩

/-- Korak za korakom 2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-trapezna
besedilo: »Trapezna vsota: $0 + 6 + 10 + 12 + 6 = 34$. Krat $h$ je to $T_4 = 34$« -/
theorem d_T : ((4 - 0) / 4 : ℝ) = 1 ∧ (0 + 6 + 10 + 12 + 6 : ℝ) = 34 ∧ Td 1 zic 4 = 34 := ⟨by norm_num, by norm_num, popravek.1.trans popravek.2⟩

/-- Korak za korakom 3.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-simpsonova
besedilo: »Simpsonova vsota: $0 + 24 + 20 + 48 + 12 = 104$. Krat $\frac{h}{3}$ je to $S_4 \approx 34{,}67$« -/
theorem d_S : (0 + 24 + 20 + 48 + 12 : ℝ) = 104 ∧ Sd 1 zic 4 = 1 / 3 * 104 ∧ |(1 / 3 * 104 : ℝ) - 34.67| < 0.005 := by
  rw [(sd _ _).2.1]; norm_num [zic, abs_lt]

/-- Korak za korakom 4: pri konstantni funkciji da vsako pravilo dolžino intervala.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-utezi
besedilo: »Trapezne uteži: $\frac{1}{2} + 1 + 1 + 1 + \frac{1}{2} = 4$. Simpsonove: $\frac{1 + 4 + 2 + 4 + 1}{3} = 4$.« -/
theorem d_utezi : (1 / 2 + 1 + 1 + 1 + 1 / 2 : ℝ) = 4 ∧ ((1 + 4 + 2 + 4 + 1) / 3 : ℝ) = 4 ∧
    (∀ (a b : ℝ) (n : ℕ), a < b → 0 < n → T (fun _ => 1) a b n = b - a ∧ (Even n → Sn (fun _ => 1) a b n = b - a)) := by
  refine ⟨by norm_num, by norm_num, fun a b n hab hn => ⟨?_, fun he => ?_⟩⟩
  · simpa using tocnost_T.1 (C 1) (by simp) a b hab n hn
  · simpa using tocnost_S (C 1) (by simp) a b hab n hn he

example := d_utezi.2.2 0 1 2 one_pos two_pos

/-- Korak za korakom 5.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-runge
besedilo: »$T_2 = 2 \cdot \left(\frac{0 + 12}{2} + 10\right) = 32$, zato je Rungejeva ocena $\frac{34 - 32}{3} \approx 0{,}67$. Prišteta k $T_4$ da ravno Simpsonovo vrednost.« -/
theorem d_runge : Td 2 (fun i => zic (2 * i)) 2 = 2 * ((0 + 12) / 2 + 10) ∧ (2 * ((0 + 12) / 2 + 10) : ℝ) = 32 ∧ |((34 - 32) / 3 : ℝ) - 0.67| < 0.005 ∧ 34 + (34 - 32) / 3 = Sd 1 zic 4 := by
  rw [(td _ _).1, (sd _ _).2.1]; norm_num [zic, abs_lt]

/-- Korak za korakom, povprečna koncentracija.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#tabela-povprecna-koncentracija
besedilo: »$\frac{34{,}67}{4} \approx 8{,}67$ miligrama na kubični meter.« -/
theorem d_povprecje : |(34.67 / 4 : ℝ) - 8.67| < 0.005 := by norm_num [abs_lt]

/-- Bolj natančno: kubični člen se izniči pri integralu in pri Simpsonovi vsoti.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bolj-natancno-kubicni
besedilo: »Integral $\int_{-h}^{h} x^3\,dx$ je $0$, Simpsonova vsota $\frac{h}{3}(-h^3 + 0 + h^3)$ pa tudi.« -/
theorem b_kub (h : ℝ) : (∫ x in (-h)..h, x ^ 3) = 0 ∧ h / 3 * ((-h) ^ 3 + 4 * 0 ^ 3 + h ^ 3) = h / 3 * (-h ^ 3 + 0 + h ^ 3) ∧ h / 3 * (-h ^ 3 + 0 + h ^ 3) = 0 := by
  refine ⟨?_, by ring, by ring⟩
  rw [integral_pow]; norm_num

/-- Bolj natančno: napaka polinoma q z dvojno ničlo v sredini.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bolj-natancno-tocka
besedilo: »$$f(x) - q(x) = \frac{f^{(4)}(\xi_x)}{24}\,x^2 (x^2 - h^2)$$« -/
theorem b_tocka (h : ℝ) (hh : 0 < h) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc (-h) h)) (q : ℝ[X]) (hq : q.natDegree ≤ 3) (q1 : q.eval (-h) = f (-h))
    (q2 : q.eval 0 = f 0) (q3 : q.eval h = f h) (q4 : (derivative q).eval 0 = deriv f 0) (x : ℝ) (hx : x ∈ Icc (-h) h) :
    ∃ ξ ∈ Icc (-h) h, f x - q.eval x = iteratedDerivWithin 4 f (Icc (-h) h) ξ / 24 * x ^ 2 * (x ^ 2 - h ^ 2) := by
  have h' := kub_tocka (a := -h) (b := h) (c := 0) (h := h) (by linarith) hh (by rw [zero_sub, zero_add]) hf q hq (by rwa [zero_sub]) q2 (by rwa [zero_add])
    (by rw [q4, derivWithin_of_mem_nhds (Icc_mem_nhds (by linarith) hh)]) x (by rwa [zero_sub, zero_add])
  simpa only [zero_sub, zero_add, sub_zero] using h'

example := b_tocka 1 one_pos (fun _ => 0) contDiffOn_const 0 (by simp) (by simp) (by simp) (by simp) (by simp) 0 (by norm_num)

/-- Bolj natančno: predznak in integral zmnožka.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bolj-natancno-integral
besedilo: »njegov integral je $\frac{2h^5}{5} - \frac{2h^5}{3} = -\frac{4h^5}{15}$.« -/
theorem b_integral (h : ℝ) : (∀ x ∈ Icc (-h) h, x ^ 2 * (x ^ 2 - h ^ 2) ≤ 0) ∧ (∫ x in (-h)..h, x ^ 2 * (x ^ 2 - h ^ 2)) = 2 * h ^ 5 / 5 - 2 * h ^ 5 / 3 ∧
    2 * h ^ 5 / 5 - 2 * h ^ 5 / 3 = -(4 * h ^ 5 / 15) := by
  refine ⟨fun x hx => mul_nonpos_of_nonneg_of_nonpos (sq_nonneg x) (sub_nonpos.mpr (sq_le_sq' hx.1 hx.2)), ?_, by ring⟩
  rw [show (fun x => x ^ 2 * (x ^ 2 - h ^ 2)) = fun x => 0 + 0 * x + (-h ^ 2) * x ^ 2 + 0 * x ^ 3 + 1 * x ^ 4 by ext x; ring, q5]; ring

example := (b_integral 1).1 0 (by norm_num)

/-- Bolj natančno: napaka na enem paru pasov.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bolj-natancno-par
besedilo: »$$-\frac{1}{24} \cdot \frac{4h^5}{15} f^{(4)}(\xi) = -\frac{h^5}{90} f^{(4)}(\xi)$$« -/
theorem b_par (h : ℝ) (hh : 0 < h) (f : ℝ → ℝ) (hf : ContDiffOn ℝ 4 f (Icc (-h) h)) : -(1 / 24 * (4 * h ^ 5 / 15)) = -(h ^ 5 / 90) ∧
    ∃ ξ ∈ Icc (-h) h, (∫ x in (-h)..h, f x) - h / 3 * (f (-h) + 4 * f 0 + f h) = -(h ^ 5 / 90) * iteratedDerivWithin 4 f (Icc (-h) h) ξ := by
  refine ⟨by ring, ?_⟩
  have h' := en_par (a := -h) (b := h) (c := 0) (h := h) (by linarith) hh (by rw [zero_sub, zero_add]) hf
  simpa only [zero_sub, zero_add] using h'

example := b_par 1 one_pos (fun _ => 0) contDiffOn_const

/-- Bolj natančno: n/2 parov in nh = b − a.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#bolj-natancno-faktor
besedilo: »Parov je $\frac{n}{2}$. Seštejemo jih po istem premisleku kot pri trapeznem pravilu in iz $nh = b - a$ dobimo faktor $\frac{b-a}{180}h^4$.« -/
theorem b_faktor (a b n h : ℝ) (hn : n * h = b - a) : n / 2 * (h ^ 5 / 90) = (b - a) / 180 * h ^ 4 := by rw [← hn]; ring

example := b_faktor 0 1 1 1 (by norm_num)

/-- Kviz 1, razlaga: šest točk, pet presledkov; n = 6 da krajši korak.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-1
besedilo: »Med šestimi točkami je pet presledkov.« -/
theorem kviz_1 : 6 - 1 = 5 ∧ ∀ a b : ℝ, a < b → (b - a) / 6 < (b - a) / 5 :=
  ⟨rfl, fun a b h => div_lt_div_of_pos_left (sub_pos.mpr h) (by norm_num) (by norm_num)⟩

example := kviz_1.2 0 1 one_pos

/-- Kviz 2, razlaga: ocene in njihov vrstni red.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-2-ocene
besedilo: »Z $M_2 = 2$ in $M_4 = 24$ so ocene približno $0{,}042$; $0{,}010$; $0{,}0083$ in $0{,}0005$.« -/
theorem kviz_2_a : (|(1 * 2 / 12 * (1 / 2) ^ 2 : ℝ) - 0.042| < 0.0005 ∧ |(1 * 2 / 12 * (1 / 4) ^ 2 : ℝ) - 0.010| < 0.0005 ∧ |(1 * 24 / 180 * (1 / 2) ^ 4 : ℝ) - 0.0083| < 0.00005 ∧
    |(1 * 24 / 180 * (1 / 4) ^ 4 : ℝ) - 0.0005| < 0.00005) ∧ (1 * 24 / 180 * (1 / 4) ^ 4 : ℝ) < 1 * 24 / 180 * (1 / 2) ^ 4 ∧
    (1 * 24 / 180 * (1 / 2) ^ 4 : ℝ) < 1 * 2 / 12 * (1 / 4) ^ 2 ∧ (1 * 2 / 12 * (1 / 4) ^ 2 : ℝ) < 1 * 2 / 12 * (1 / 2) ^ 2 := by norm_num [abs_lt]

/-- Kviz 2, razlaga: dejanske napake in njihov vrstni red.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-2
besedilo: »Dejanske napake ($0{,}015$; $0{,}0039$; $0{,}0013$; $0{,}0001$) so v istem vrstnem redu.« -/
theorem kviz_2 : |(|(∫ u in (0 : ℝ)..1, pal u) - T pal 0 1 2| - 0.015)| < 0.0005 ∧ |(|(∫ u in (0 : ℝ)..1, pal u) - T pal 0 1 4| - 0.0039)| < 0.00005 ∧
    |(|(∫ u in (0 : ℝ)..1, pal u) - Sn pal 0 1 2| - 0.0013)| < 0.00005 ∧ |(|(∫ u in (0 : ℝ)..1, pal u) - Sn pal 0 1 4| - 0.0001)| < 0.00005 := by
  have a := Real.log_two_gt_d9
  have b := Real.log_two_lt_d9
  have t2 : T pal 0 1 2 = 17 / 24 := by rw [T, (td _ _).1]; norm_num [pal]
  have t4 : T pal 0 1 4 = 1171 / 1680 := by rw [T, (td _ _).2.1]; norm_num [pal]
  have s2 : Sn pal 0 1 2 = 25 / 36 := by rw [Sn, (sd _ _).1]; norm_num [pal]
  have s4 : Sn pal 0 1 4 = 1747 / 2520 := by rw [Sn, (sd _ _).2.1]; norm_num [pal]
  rw [pal_int, t2, t4, s2, s4]
  norm_num at a b
  refine ⟨?_, ?_, ?_, ?_⟩ <;> refine nes _ _ _ (by linarith) ?_ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Kviz 3: pri h² je faktor 9.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-3-trapez
besedilo: »To velja za trapezno pravilo, kjer je napaka sorazmerna s $h^2$.« -/
theorem kviz_3_a (K h : ℝ) : K * (h / 3) ^ 2 = K * h ^ 2 / 9 := by ring

/-- Kviz 3: faktor 16.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-3-razpolovitev
besedilo: »Faktor $16$ velja za razpolovitev koraka, $2^4$.« -/
theorem kviz_3_b (K h : ℝ) : K * (h / 2) ^ 4 = K * h ^ 4 / 16 ∧ (2 : ℝ) ^ 4 = 16 := ⟨by ring, by norm_num⟩

/-- Kviz 3, razlaga.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-3
besedilo: »Napaka je sorazmerna s $h^4$, zato je faktor $3^4 = 81$.« -/
theorem kviz_3 (K h : ℝ) : K * (h / 3) ^ 4 = K * h ^ 4 / 81 ∧ (3 : ℝ) ^ 4 = 81 := ⟨by ring, by norm_num⟩

/-- Hitrosti robota iz kviza 4. -/
def rob (i : ℕ) : ℝ := ([2, 5, 6, 4, 2] : List ℝ).getD i 0

/-- Kviz 4: polna utež robnih hitrosti da 19.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-4-polna-utez
besedilo: »Robnima hitrostma si dal polno utež.« -/
theorem kviz_4_a : (1 * (2 + 5 + 6 + 4 + 2) : ℝ) = 19 := by norm_num

/-- Kviz 4: povprečje krat 4 da 15,2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-4-povprecje
besedilo: »To je povprečje petih odčitkov, pomnoženo s $4$.« -/
theorem kviz_4_b : ((2 + 5 + 6 + 4 + 2) / 5 * 4 : ℝ) = 15.2 := by norm_num

/-- Kviz 4: Simpson da približno 17,33.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-4-simpson
besedilo: »To je Simpsonovo pravilo, naloga pa zahteva trapezno.« -/
theorem kviz_4_c : |Sd 1 rob 4 - 17.33| < 0.005 := by rw [(sd _ _).2.1]; norm_num [rob, abs_lt]

/-- Kviz 4, razlaga.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-4
besedilo: »$T_4 = 1 \cdot \left(\frac{2 + 2}{2} + 5 + 6 + 4\right) = 17$« -/
theorem kviz_4 : Td 1 rob 4 = 1 * ((2 + 2) / 2 + 5 + 6 + 4) ∧ (1 * ((2 + 2) / 2 + 5 + 6 + 4) : ℝ) = 17 := by rw [(td _ _).2.1]; norm_num [rob]

/-- Kviz 5: napačen predznak da 20,2.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-5-predznak
besedilo: »Razlika $T_{2n} - T_n$ je negativna, približki padajo.« -/
theorem kviz_5_a : (20.1 - 20.4 : ℝ) < 0 ∧ (20.1 + 0.1 : ℝ) = 20.2 := by norm_num

/-- Kviz 5: cela razlika da 19,8, povprečje pa 20,25.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-5-cela-razlika
besedilo: »Prištel si celo razliko $T_{2n} - T_n$. Preostala napaka je le njena tretjina.« -/
theorem kviz_5_b : (20.1 + (20.1 - 20.4) : ℝ) = 19.8 ∧ ((20.4 + 20.1) / 2 : ℝ) = 20.25 := by norm_num

/-- Kviz 5, razlaga.
trditev: UNI-ULFKKT-NUMVAR/numericno-integriranje#kviz-5
besedilo: »Popravek je $\frac{20{,}1 - 20{,}4}{3} = -0{,}1$, zato je izboljšana vrednost $20{,}1 - 0{,}1 = 20{,}0$.« -/
theorem kviz_5 : ((20.1 - 20.4) / 3 : ℝ) = -0.1 ∧ (20.1 - 0.1 : ℝ) = 20.0 := by norm_num

end Evklid.Lekcije.UNI_ULFKKT_NUMVAR.NumericnoIntegriranje
